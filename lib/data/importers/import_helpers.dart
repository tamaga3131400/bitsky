import 'dart:convert';

import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/services/ssh_keys.dart';
import 'package:bitsky/domain/models/host_key.dart';
import 'package:bitsky/domain/models/port_rule.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/domain/models/ssh_key.dart';
import 'package:bitsky/domain/new_id.dart';
import 'package:crypto/crypto.dart' show sha256;
import 'package:dartssh2/dartssh2.dart';

/// Letzter Teil eines Pfads, auch bei Windows-Pfaden.
String baseName(String path) => path.split(RegExp(r'[/\\]')).last;

/// Findet die Datei zu [reference], notfalls nur über ihren Namen: In der
/// Auswahl fehlt der Teil des Pfads oberhalb des gewählten Ordners.
MapEntry<String, String>? findFile(ImportFiles files, String reference) {
  final path = reference.replaceFirst(RegExp('^file://'), '');
  MapEntry<String, String>? byName;
  for (final entry in files.entries) {
    if (path == entry.key || path.endsWith('/${entry.key}')) return entry;
    if (baseName(path) == baseName(entry.key)) byName ??= entry;
  }
  return byName;
}

/// Sammelt Schlüssel, damit mehrere Server denselben Eintrag benutzen.
class KeyCollector {
  final _byPem = <String, SshKey>{};

  /// `null`, wenn [pem] kein brauchbarer privater Schlüssel ist.
  SshKey? add(String pem, {required String name, String? passphrase}) {
    if (inspectPem(pem) == PemState.unusable) return null;
    return _byPem[pem] ??= SshKey(
      id: newId(),
      name: name,
      pem: pem,
      passphrase: passphrase,
    );
  }
}

/// Fingerabdrücke aus `known_hosts` für die gefundenen [servers].
List<HostKey> readHostKeys(ImportFiles files, List<ImportedServer> servers) {
  final hostKeys = <HostKey>{};
  for (final name in ['known_hosts', 'known_hosts2']) {
    final text = files[name];
    if (text == null) continue;
    final SSHKnownHosts known;
    try {
      known = SSHKnownHosts.parse(text);
    } on Object {
      continue;
    }
    for (final entry in known.entries) {
      // Zertifizierungsstellen und gesperrte Schlüssel kennt die App nicht.
      if (entry.marker != null) continue;
      for (final ImportedServer(:server) in servers) {
        if (!entry.matches(server.host, port: server.port)) continue;
        final digest = base64Encode(sha256.convert(entry.hostKey).bytes);
        hostKeys.add(
          HostKey(
            host: server.host,
            port: server.port,
            type: entry.keyType,
            fingerprint: 'SHA256:${digest.replaceAll('=', '')}',
          ),
        );
      }
    }
  }
  return hostKeys.toList();
}

/// Macht aus einer fremden Weiterleitung eine Regel. `null`, wenn Angaben
/// fehlen oder keinen Sinn ergeben.
PortRule? portRule({
  required Object? localPort,
  required Object? host,
  required Object? port,
  Object? name,
}) {
  int? parse(Object? value) {
    final number = int.tryParse('${value ?? ''}');
    return number == null || number < 1 || number > 65535 ? null : number;
  }

  final here = parse(localPort);
  final there = parse(port);
  if (here == null || there == null) return null;
  final target = '${host ?? ''}'.trim();
  return PortRule(
    id: newId(),
    localPort: here,
    port: there,
    host: target.isEmpty ? 'localhost' : target,
    name: '${name ?? ''}'.trim(),
  );
}

/// Wählt ein Symbol, das zu Name oder Adresse passt.
ServerIcon guessIcon(String text) {
  final words = text.toLowerCase();
  bool has(String pattern) => RegExp(pattern).hasMatch(words);
  if (has('mail|smtp|imap|envelope')) return ServerIcon.mail;
  if (has(r'\bdb|database|datenbank|sql|mongo|redis')) {
    return ServerIcon.database;
  }
  if (has(r'backup|\bnas\b|archiv')) return ServerIcon.backup;
  if (has('media|plex|jellyfin|video|music')) return ServerIcon.media;
  if (has(r'\bgit|\bdev\b|\bcode')) return ServerIcon.code;
  if (has('cloud')) return ServerIcon.cloud;
  if (has(r'\bweb|www|globe|\bhttp')) return ServerIcon.web;
  return ServerIcon.server;
}
