import 'package:bitsky/data/importers/import_helpers.dart';
import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/importers/tabby_vault.dart';
import 'package:bitsky/domain/models/host_key.dart';
import 'package:bitsky/domain/models/port_rule.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/domain/new_id.dart';
import 'package:yaml/yaml.dart';

/// Liest `config.yaml` aus Tabby. Weitere [files] dürfen Schlüssel sein.
///
/// Mit [vaultPassword] werden auch Passwörter und Schlüssel aus dem Tresor
/// übernommen.
ImportResult importTabby(ImportFiles files, {String? vaultPassword}) {
  var config = _findConfig(files);
  final storedVault = config['vault'];
  TabbyVault? vault;
  if (storedVault is Map && vaultPassword != null) {
    vault = TabbyVault.open(storedVault, vaultPassword);
    if (config['encrypted'] == true) config = vault.config;
  }
  return _TabbyReader(
    files,
    config,
    vault,
  ).read().copyWith(vaultLocked: storedVault is Map && vault == null);
}

Map<dynamic, dynamic> _findConfig(ImportFiles files) {
  for (final content in files.values) {
    try {
      final yaml = loadYaml(content);
      if (yaml is Map && (yaml['profiles'] is List || yaml['vault'] is Map)) {
        return yaml;
      }
    } on YamlException {
      // Eine andere Datei aus der Auswahl, zum Beispiel ein Schlüssel.
    }
  }
  throw const ImportException();
}

class _TabbyReader {
  new(this._files, this._config, this._vault);

  final ImportFiles _files;
  final Map<dynamic, dynamic> _config;
  final TabbyVault? _vault;

  final _keys = KeyCollector();
  final _servers = <ImportedServer>[];
  final _notes = <ImportNote>[];

  /// Server-ID je Profil-ID, denn ein Sprungserver steht als Profil-ID da.
  final _serverIds = <String, String>{};
  final _jumps = <String, String>{};

  void _note(ImportNoteKind kind, String subject) =>
      _notes.add(ImportNote(kind, subject));

  ImportResult read() {
    for (final profile in _list(_config['profiles'])) {
      if (profile is Map) _readProfile(profile);
    }
    for (final (index, item) in _servers.indexed) {
      final profileId = _jumps[item.server.id];
      if (profileId == null) continue;
      final jumpId = _serverIds[profileId];
      if (jumpId == null) {
        _note(ImportNoteKind.jumpHost, item.server.name);
      } else {
        _servers[index] = item.copyWith.server(jumpId: jumpId);
      }
    }
    return ImportResult(
      servers: _servers,
      notes: _notes,
      hostKeys: _readHostKeys(),
    );
  }

  void _readProfile(Map<dynamic, dynamic> profile) {
    if (profile['isTemplate'] == true || profile['isBuiltin'] == true) return;
    final name = '${profile['name'] ?? ''}'.trim();
    final type = '${profile['type'] ?? ''}';
    if (type != 'ssh' && !type.startsWith('ssh:')) {
      _note(ImportNoteKind.notSsh, name.isEmpty ? type : name);
      return;
    }

    final group = _groupOf(profile);
    // Vorgaben wie in Tabby: allgemein, dann Gruppe, dann das Profil selbst.
    final options = <dynamic, dynamic>{
      ..._map(_map(_map(_config['profileDefaults'])['ssh'])['options']),
      ..._map(_map(_map(group?['defaults'])['ssh'])['options']),
      ..._map(profile['options']),
    };

    final host = '${options['host'] ?? ''}'.trim();
    if (host.isEmpty) {
      _note(ImportNoteKind.noHost, name);
      return;
    }
    final port = int.tryParse('${options['port'] ?? ''}') ?? 22;
    final user = '${options['user'] ?? 'root'}'.trim();
    final title = name.isEmpty ? host : name;
    final ports = <PortRule>[];
    for (final entry in _list(options['forwardedPorts'])) {
      final forward = _map(entry);
      final rule = forward['type'] == 'Local'
          ? portRule(
              localPort: forward['port'],
              host: forward['targetAddress'],
              port: forward['targetPort'],
              name: forward['description'],
            )
          : null;
      if (rule == null) {
        _note(ImportNoteKind.portForwarding, title);
      } else {
        ports.add(rule);
      }
    }
    final server = Server(
      id: newId(),
      name: title,
      host: host,
      port: port,
      user: user,
      group: '${group?['name'] ?? _plainGroupName(profile['group'])}',
      icon: guessIcon('${profile['icon'] ?? ''} $title $host'),
      ports: ports,
    );
    _serverIds['${profile['id']}'] = server.id;

    final jump = '${options['jumpHost'] ?? ''}';
    if (jump.isNotEmpty) _jumps[server.id] = jump;
    if ([
      'proxyCommand',
      'socksProxyHost',
      'httpProxyHost',
    ].any((name) => '${options[name] ?? ''}'.isNotEmpty)) {
      _note(ImportNoteKind.proxy, title);
    }

    final auth = options['auth'];
    final keyPaths = _list(options['privateKeys']);
    final usesKey =
        keyPaths.isNotEmpty && (auth == null || auth == 'publicKey');
    if (usesKey) {
      _servers.add(_withKey(server, '${keyPaths.first}'));
    } else {
      _servers.add(
        ImportedServer(
          server: server,
          password:
              options['password'] as String? ??
              _vault?.passwordFor(host, port, user),
        ),
      );
    }
  }

  ImportedServer _withKey(Server server, String reference) {
    String? pem;
    var name = baseName(reference);
    if (reference.startsWith('vault://')) {
      final vault = _vault;
      // Solange der Tresor zu ist, steht der Schlüssel noch aus.
      if (vault == null) return ImportedServer(server: server);
      final file = vault.fileFor(reference.substring('vault://'.length));
      pem = file?.content;
      name = file == null ? name : baseName(file.name);
    } else {
      final file = findFile(_files, reference);
      if (file == null) {
        return ImportedServer(server: server, missingKeyFile: name);
      }
      pem = file.value;
    }
    final key = pem == null
        ? null
        : _keys.add(pem, name: name, passphrase: _vault?.passphraseFor(pem));
    if (key == null) _note(ImportNoteKind.keyUnusable, name);
    return ImportedServer(server: server, key: key);
  }

  Map<dynamic, dynamic>? _groupOf(Map<dynamic, dynamic> profile) =>
      _list(_config['groups'])
          .whereType<Map<dynamic, dynamic>>()
          .where((g) => g['id'] == profile['group'])
          .firstOrNull;

  // Ältere Tabby-Versionen schreiben den Namen direkt ins Profil.
  String _plainGroupName(dynamic group) {
    final text = '${group ?? ''}';
    return RegExp(r'^[0-9a-f]{8}-[0-9a-f-]{27}$').hasMatch(text) ? '' : text;
  }

  List<HostKey> _readHostKeys() {
    final hostKeys = <HostKey>[];
    for (final entry in _list(_map(_config['ssh'])['knownHosts'])) {
      if (entry case {
        'host': final String host,
        'port': final int port,
        'type': final String type,
        'digest': final String digest,
      }) {
        // Nur für Server aus diesem Import, sonst sammelt sich Fremdes an.
        final wanted = _servers.any(
          (s) => s.server.host == host && s.server.port == port,
        );
        if (!wanted) continue;
        hostKeys.add(
          HostKey(
            host: host,
            port: port,
            type: HostKey.normalizeType(type),
            fingerprint: 'SHA256:${digest.replaceAll('=', '')}',
          ),
        );
      }
    }
    return hostKeys;
  }

  static Map<dynamic, dynamic> _map(dynamic value) =>
      value is Map ? value : const {};

  static List<dynamic> _list(dynamic value) => value is List ? value : const [];
}
