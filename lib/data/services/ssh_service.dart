import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:bitsky/data/services/remote_files.dart';
import 'package:bitsky/data/services/ssh_keys.dart';
import 'package:bitsky/domain/models/credential.dart';
import 'package:bitsky/domain/models/host_key.dart';
import 'package:bitsky/domain/models/port_rule.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:collection/collection.dart';
import 'package:dartssh2/dartssh2.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'ssh_service.g.dart';

enum SshFailure {
  unreachable,

  /// Der Server hat die Verbindung während der Anmeldung getrennt.
  interrupted,

  /// Der Sprungserver darf keine Verbindungen weiterleiten.
  forwardingDenied,
  hostKeyRejected,
  authFailed,
  passphraseNeeded,
  wrongPassphrase,

  /// Der private Schlüssel ist beschädigt oder hat ein fremdes Format.
  badKey,
  other,
}

enum ShellEnd {
  /// Die Shell wurde beendet, zum Beispiel mit `exit`.
  exited,

  /// Die Verbindung ist abgerissen.
  lost,
}

class SshException implements Exception {
  const new(this.failure, [this.detail = '', this.server]);

  final SshFailure failure;
  final String detail;

  /// Der Server auf dem Weg, an dem es gescheitert ist.
  final Server? server;

  @override
  String toString() => 'SshException(${failure.name}: $detail)';
}

enum PortFailure {
  /// Ein anderes Programm benutzt den Port auf diesem Gerät schon.
  inUse,

  /// Der Port ist auf diesem Gerät dem System vorbehalten.
  notAllowed,

  /// Der Server darf nicht weiterleiten.
  denied,

  /// Der Dienst hinter dem Server antwortet nicht.
  noAnswer,
  other,
}

class PortException implements Exception {
  const new(this.failure);

  final PortFailure failure;

  @override
  String toString() => 'PortException(${failure.name})';
}

/// Ein offener Port auf diesem Gerät, der zu einem Dienst des Servers führt.
abstract interface class PortTunnel {
  Future<void> close();
}

/// Ein Server auf dem Weg zum Ziel und die Anmeldung dort.
class SshHop {
  const new(this.server, this.credential, {this.knownKeyTypes = const {}});

  final Server server;
  final Credential credential;

  /// Diese Schlüsselarten werden bevorzugt, sonst wirkt ein Server mit
  /// mehreren Schlüsseln wie ein fremder.
  final Set<String> knownKeyTypes;
}

/// Eine offene Verbindung mit einer Shell.
abstract interface class SshConnection {
  Stream<String> get output;

  /// Endet, wenn die Shell oder die Verbindung zu Ende ist.
  Future<ShellEnd> get done;

  void write(String data);
  void resize(int columns, int rows);

  /// Fragt den Server, ob er noch da ist. Kommt in [timeout] keine Antwort,
  /// gilt die Verbindung als abgerissen.
  Future<void> checkAlive(Duration timeout);

  /// Öffnet den Port aus [rule] auf diesem Gerät. Wirft [PortException], wenn
  /// das nicht geht. [onFailure] meldet spätere Verbindungen, die scheitern.
  Future<PortTunnel> openTunnel(
    PortRule rule, {
    required void Function(PortFailure failure) onFailure,
  });

  /// Öffnet die Dateien des Servers über dieselbe Verbindung. Wirft
  /// [FileException], wenn der Server das nicht anbietet.
  Future<RemoteFiles> openFiles();

  Future<void> close();
}

abstract interface class SshService {
  /// Meldet sich der Reihe nach an allen Servern auf dem Weg an, jeweils durch
  /// den vorigen. Die Shell öffnet sich auf dem letzten.
  ///
  /// [verifyHostKey] entscheidet bei jedem, ob ihm vertraut wird.
  ///
  /// Mit [tmuxSession] läuft die Sitzung in `tmux`, wenn der Server es hat.
  Future<SshConnection> connect(
    List<SshHop> route, {
    required bool Function(HostKey key) verifyHostKey,
    String? tmuxSession,
    int columns,
    int rows,
  });

  /// Wie [connect], aber nur für die Dateien und ohne Shell. Speicherplatz wie
  /// eine Storage Box bietet keine an.
  Future<RemoteFiles> openFiles(
    List<SshHop> route, {
    required bool Function(HostKey key) verifyHostKey,
  });
}

class DartSshService implements SshService {
  const new({
    this.timeout = const Duration(seconds: 15),
    this.aliveInterval = const Duration(seconds: 15),
  });

  final Duration timeout;

  /// So oft wird geprüft, ob der Server noch antwortet.
  final Duration aliveInterval;

  @override
  Future<SshConnection> connect(
    List<SshHop> route, {
    required bool Function(HostKey key) verifyHostKey,
    String? tmuxSession,
    int columns = 80,
    int rows = 24,
  }) => _open(route, verifyHostKey, (clients) async {
    final pty = SSHPtyConfig(width: columns, height: rows);
    const environment = {'LANG': 'C.UTF-8'};
    final session = tmuxSession == null
        ? await clients.last.shell(pty: pty, environment: environment)
        : await clients.last.execute(
            tmuxCommand(tmuxSession),
            pty: pty,
            environment: environment,
          );
    return _DartSshConnection(clients, session, aliveInterval);
  });

  @override
  Future<RemoteFiles> openFiles(
    List<SshHop> route, {
    required bool Function(HostKey key) verifyHostKey,
  }) => _open(
    route,
    verifyHostKey,
    (clients) => _openSftp(
      clients.last,
      onClose: () => _closeAll(clients),
    ).timeout(timeout),
  );

  /// Meldet sich überall an und schließt alles wieder, wenn etwas scheitert.
  Future<T> _open<T>(
    List<SshHop> route,
    bool Function(HostKey key) verifyHostKey,
    Future<T> Function(List<SSHClient> clients) use,
  ) async {
    final clients = <SSHClient>[];
    try {
      for (final hop in route) {
        clients.add(await _logIn(hop, verifyHostKey, via: clients.lastOrNull));
      }
      return await use(clients);
    } on FileException {
      await _closeAll(clients);
      rethrow;
    } on Object catch (e) {
      await _closeAll(clients);
      throw switch (e) {
        SshException(:final failure, :final detail, server: null) =>
          SshException(failure, detail, route[clients.length].server),
        SshException() => e,
        _ => SshException(_failureOf(e), '$e', route.last.server),
      };
    }
  }

  /// Meldet sich an einem Server an, mit [via] durch dessen Verbindung.
  Future<SSHClient> _logIn(
    SshHop hop,
    bool Function(HostKey key) verifyHostKey, {
    SSHClient? via,
  }) async {
    final SshHop(:server, :credential, :knownKeyTypes) = hop;
    final identities = switch (credential) {
      KeyCredential(:final pem, :final passphrase) => await openPem(
        pem,
        passphrase,
      ),
      PasswordCredential() => null,
    };

    final SSHSocket socket;
    try {
      socket = via == null
          ? await SSHSocket.connect(server.host, server.port, timeout: timeout)
          : await via.forwardLocal(server.host, server.port).timeout(timeout);
    } on Object catch (e) {
      final denied =
          e is SSHChannelOpenError && e.code == _administrativelyProhibited;
      throw SshException(
        denied ? SshFailure.forwardingDenied : SshFailure.unreachable,
        '$e',
      );
    }

    var rejected = false;
    SSHClient? client;
    try {
      client = SSHClient(
        socket,
        username: server.user,
        algorithms: SSHAlgorithms(hostkey: _hostKeyOrder(knownKeyTypes)),
        identities: identities,
        // Das Paket fragt zwar nach, wertet eine fehlende Antwort aber nicht
        // aus. Das übernimmt _DartSshConnection.
        keepAliveInterval: null,
        // Wie ssh selbst: Lehnt ein Server die Spracheinstellung ab, geht es
        // ohne sie weiter. Sonst bräche die Verbindung ab.
        pipelineChannelRequests: true,
        handshakeTimeout: timeout,
        authTimeout: timeout,
        onPasswordRequest: switch (credential) {
          PasswordCredential(:final password) => () => password,
          KeyCredential() => null,
        },
        // Manche Server fragen das Passwort nur auf diesem Weg ab. Sichtbare
        // Eingaben sind keine Passwortfragen und bleiben leer.
        onUserInfoRequest: switch (credential) {
          PasswordCredential(:final password) => (request) => [
            for (final prompt in request.prompts)
              if (prompt.echo) '' else password,
          ],
          KeyCredential() => null,
        },
        onVerifyHostKey: (type, fingerprint) {
          final trusted = verifyHostKey(
            HostKey(
              host: server.host,
              port: server.port,
              type: HostKey.normalizeType(type),
              fingerprint: utf8.decode(fingerprint),
            ),
          );
          rejected = !trusted;
          return trusted;
        },
      );
      await client.authenticated;
      return client;
    } on Object catch (e) {
      await client?.close();
      if (client == null) socket.destroy();
      throw SshException(
        rejected ? SshFailure.hostKeyRejected : _failureOf(e),
        '$e',
      );
    }
  }

  /// Aus RFC 4254, Abschnitt 5.1.
  static const _administrativelyProhibited = 1;

  static SshFailure _failureOf(Object error) => switch (error) {
    SSHAuthAbortError(reason: SSHHandshakeError() || SSHHostkeyError()) =>
      SshFailure.other,
    // „Too many authentication failures“ kommt als Trennung an.
    SSHAuthAbortError(reason: SSHDisconnectError(:final message))
        when message.toLowerCase().contains('authentication') =>
      SshFailure.authFailed,
    SSHAuthAbortError() ||
    SSHStateError() ||
    SSHSocketError() => SshFailure.interrupted,
    SSHAuthError() => SshFailure.authFailed,
    _ => SshFailure.other,
  };

  static List<SSHHostkeyType> _hostKeyOrder(Set<String> knownTypes) {
    bool isKnown(SSHHostkeyType type) =>
        knownTypes.contains(HostKey.normalizeType(type.name));
    final all = const SSHAlgorithms().hostkey;
    return [...all.where(isKnown), ...all.whereNot(isKnown)];
  }

  /// Öffnet die Sitzung [name] oder legt sie an. Ohne `tmux` auf dem Server
  /// startet die normale Shell. `sh -c`, damit es auch mit fish klappt.
  @visibleForTesting
  static String tmuxCommand(String name) =>
      "exec sh -c 'command -v tmux >/dev/null 2>&1 "
      '&& exec tmux -u new-session -A -s $name; '
      r'''exec "${SHELL:-sh}" -l' ''';
}

class _DartSshConnection implements SshConnection {
  new(this._clients, this._session, Duration aliveInterval) {
    _aliveTimer = Timer.periodic(
      aliveInterval,
      (_) => checkAlive(aliveInterval),
    );
  }

  /// Der letzte ist das Ziel, davor stehen die Sprungserver.
  final List<SSHClient> _clients;
  SSHClient get _client => _clients.last;

  final SSHSession _session;
  late final Timer _aliveTimer;

  // Der Decoder merkt sich Zeichen, die über zwei Pakete verteilt ankommen.
  @override
  late final Stream<String> output = _session.stdout
      .cast<List<int>>()
      .transform(const Utf8Decoder(allowMalformed: true));

  @override
  late final Future<ShellEnd> done = _waitForEnd();

  Future<ShellEnd> _waitForEnd() async {
    try {
      await _session.done;
    } on Object {
      // Der Grund steht unten: Ohne Exit-Code ist die Verbindung abgerissen.
    }
    _aliveTimer.cancel();
    return _session.exitCode != null || _session.exitSignal != null
        ? ShellEnd.exited
        : ShellEnd.lost;
  }

  @override
  Future<void> checkAlive(Duration timeout) async {
    try {
      await _client.ping().timeout(timeout);
    } on Object {
      await close();
    }
  }

  @override
  Future<PortTunnel> openTunnel(
    PortRule rule, {
    required void Function(PortFailure failure) onFailure,
  }) async {
    try {
      return _DartSshTunnel(
        await _client.forwardLocalPort(
          rule.host,
          rule.port,
          bindPort: rule.localPort,
          onConnectionError: (error, _) => onFailure(switch (error) {
            SSHChannelOpenError(
              code: DartSshService._administrativelyProhibited,
            ) =>
              PortFailure.denied,
            SSHChannelOpenError() => PortFailure.noAnswer,
            _ => PortFailure.other,
          }),
        ),
      );
    } on SocketException catch (e) {
      throw PortException(switch (e.osError?.errorCode) {
        // macOS und iOS, dann Android. Mit -1 meldet Dart, dass diese App den
        // Port schon selbst benutzt.
        48 || 98 || -1 => PortFailure.inUse,
        13 => PortFailure.notAllowed,
        _ => PortFailure.other,
      });
    } on SSHError {
      throw const PortException(PortFailure.other);
    }
  }

  @override
  Future<RemoteFiles> openFiles() => _openSftp(_client);

  @override
  void write(String data) =>
      _session.write(Uint8List.fromList(utf8.encode(data)));

  @override
  void resize(int columns, int rows) => _session.resizeTerminal(columns, rows);

  @override
  Future<void> close() async {
    _aliveTimer.cancel();
    _session.close();
    await _closeAll(_clients);
  }
}

class _DartSshTunnel implements PortTunnel {
  const new(this._forward);

  final SSHPortForward _forward;

  @override
  Future<void> close() => _forward.close();
}

Future<RemoteFiles> _openSftp(
  SSHClient client, {
  Future<void> Function()? onClose,
}) async {
  final SftpClient sftp;
  try {
    sftp = await client.sftp();
    await sftp.handshake;
  } on SSHStateError catch (e) {
    throw FileException(FileFailure.lost, '$e');
  } on Object catch (e) {
    throw FileException(FileFailure.unsupported, '$e');
  }
  return SftpRemoteFiles(sftp, onClose: onClose);
}

/// Gleichzeitig: Ohne Netz kann das Schließen beliebig lange dauern.
Future<void> _closeAll(List<SSHClient> clients) =>
    Future.wait([for (final client in clients) client.close()]);

@Riverpod(keepAlive: true)
SshService sshService(Ref ref) => const DartSshService();
