import 'package:bitsky/domain/models/app_settings.dart';
import 'package:bitsky/domain/models/command.dart';
import 'package:bitsky/domain/models/credential.dart';
import 'package:bitsky/domain/models/host_key.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/domain/models/server_login.dart';
import 'package:bitsky/domain/models/ssh_key.dart';
import 'package:bitsky/domain/models/sync_key.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'vault_data.freezed.dart';
part 'vault_data.g.dart';

/// Alles, was die App dauerhaft speichert.
@freezed
abstract class VaultData with _$VaultData {
  const factory({
    @Default(VaultData.currentVersion) int version,
    @Default([]) List<Server> servers,
    @Default([]) List<SshKey> keys,

    /// Anmeldung je Server-ID. Fehlt sie, fragt die App beim Verbinden.
    @Default({}) Map<String, ServerLogin> logins,
    @Default([]) List<HostKey> hostKeys,
    @Default(AppSettings()) AppSettings settings,

    /// Selbst angelegte Befehle.
    @Default([]) List<Command> commands,

    /// IDs der Server, auf denen die Datei für den Abgleich liegt.
    @Default([]) List<String> syncPlaces,

    /// Wann sich ein Eintrag zuletzt geändert hat. Steht hier etwas, das es
    /// nicht mehr gibt, wurde es gelöscht.
    @Default({}) Map<String, int> changes,

    /// Zuerst der gültige Schlüssel, dahinter die früheren. Ein Speicherort,
    /// der beim Wechsel des Hauptpassworts aus war, braucht noch den alten.
    @Default([]) List<SyncKey> syncKeys,

    /// Wann die letzte Sicherungsdatei entstanden ist, in Millisekunden.
    int? lastBackup,
  }) = _VaultData;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$VaultDataFromJson(json);

  static const currentVersion = 1;

  Server? serverById(String id) => servers.where((s) => s.id == id).firstOrNull;

  /// Der Weg zu [server]: zuerst die Sprungserver, zuletzt er selbst.
  List<Server> routeTo(Server server) {
    final route = [server];
    while (route.first.jumpId != null) {
      final jump = serverById(route.first.jumpId!);
      // Ein Kreis darf nicht endlos laufen.
      if (jump == null || route.any((s) => s.id == jump.id)) break;
      route.insert(0, jump);
    }
    return route;
  }

  /// Server, deren Weg über [serverId] führt.
  Iterable<Server> reachedThrough(String serverId) => servers.where(
    (s) => s.id != serverId && routeTo(s).any((hop) => hop.id == serverId),
  );

  SshKey? keyById(String id) => keys.where((k) => k.id == id).firstOrNull;

  /// Der Schlüssel, mit dem sich die App an diesem Server anmeldet.
  SshKey? keyOf(String serverId) => switch (logins[serverId]) {
    KeyLogin(:final keyId) => keyById(keyId),
    _ => null,
  };

  Credential? credentialFor(String serverId) => switch (logins[serverId]) {
    PasswordLogin(:final password) => Credential.password(password),
    KeyLogin(:final keyId) => switch (keyById(keyId)) {
      final key? => Credential.key(key.pem, passphrase: key.passphrase),
      null => null,
    },
    null => null,
  };

  Iterable<HostKey> hostKeysOf(String host, int port) =>
      hostKeys.where((k) => k.isFor(host, port));

  HostKeyStatus check(HostKey key) {
    final known = hostKeysOf(key.host, key.port);
    if (known.isEmpty) return HostKeyStatus.unknown;
    return known.any((k) => k.fingerprint == key.fingerprint)
        ? HostKeyStatus.known
        : HostKeyStatus.changed;
  }

  @override
  String toString() => 'VaultData(${servers.length} Server, ***)';
}
