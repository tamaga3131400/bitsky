import 'dart:convert';

import 'package:bitsky/data/importers/import_helpers.dart';
import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/importers/server_collector.dart';
import 'package:bitsky/domain/models/port_rule.dart';

typedef _Json = Map<String, dynamic>;

bool isITerm(String text) =>
    _read(text)?['Profiles'] is List || (_read(text)?['Guid'] is String);

bool isWindowsTerminal(String text) {
  final profiles = _read(text)?['profiles'];
  return profiles is List || profiles is Map && profiles['list'] is List;
}

/// Profile aus iTerm2, die `ssh` starten.
ImportResult importITerm(ImportFiles files, {String? defaultUser}) {
  final collector = ServerCollector(files, defaultUser);
  final texts = files.values.where(isITerm);
  if (texts.isEmpty) throw const ImportException();
  for (final text in texts) {
    final json = _read(text)!;
    for (final profile in _list(json['Profiles'] ?? [json])) {
      final command = '${profile['Command'] ?? ''}'.trim();
      final kind = '${profile['Custom Command'] ?? ''}';
      if (kind != 'Yes' && kind != 'SSH') continue;
      final tags = profile['Tags'];
      _addCommand(
        collector,
        name: '${profile['Name'] ?? ''}',
        // Bei der eingebauten SSH-Verbindung fehlt das Wort `ssh`.
        command: kind == 'SSH' ? 'ssh $command' : command,
        group: tags is List && tags.isNotEmpty ? '${tags.first}' : '',
      );
    }
  }
  return collector.result();
}

/// Profile aus Windows Terminal (`settings.json`), die `ssh` starten.
ImportResult importWindowsTerminal(ImportFiles files, {String? defaultUser}) {
  final collector = ServerCollector(files, defaultUser);
  final texts = files.values.where(isWindowsTerminal);
  if (texts.isEmpty) throw const ImportException();
  for (final text in texts) {
    final profiles = _read(text)!['profiles'];
    for (final profile in _list(
      profiles is Map ? profiles['list'] : profiles,
    )) {
      _addCommand(
        collector,
        name: '${profile['name'] ?? ''}',
        command: '${profile['commandline'] ?? ''}',
        group: '',
      );
    }
  }
  return collector.result();
}

/// Übernimmt `ssh -p 2222 -i ~/.ssh/schluessel admin@web.example.org`. Profile
/// für die Shell oder andere Programme bleiben still weg.
void _addCommand(
  ServerCollector collector, {
  required String name,
  required String command,
  required String group,
}) {
  final words = [
    for (final match in RegExp(
      r'''"([^"]*)"|'([^']*)'|(\S+)''',
    ).allMatches(command))
      match[1] ?? match[2] ?? match[3]!,
  ];
  final start = words.indexWhere(
    (word) => ['ssh', 'ssh.exe'].contains(baseName(word).toLowerCase()),
  );
  if (start < 0) return;
  String? target;
  final options = <String, String>{};
  final ports = <PortRule?>[];
  void option(String letter, String value) {
    switch (letter) {
      case 'L':
        final match = RegExp(r'^(?:.*:)?(\d+):(?:\[([^\]]+)\]|([^:]+)):(\d+)$')
            .firstMatch(value);
        ports.add(
          portRule(
            localPort: match?[1],
            host: match?[2] ?? match?[3],
            port: match?[4],
          ),
        );
      case 'R' || 'D':
        ports.add(null);
      case 'o':
        final split = value.split(RegExp(r'\s*[=\s]\s*'));
        final letter = const {
          'port': 'p',
          'user': 'l',
          'identityfile': 'i',
          'proxyjump': 'J',
        }[split.first.toLowerCase()];
        if (letter != null && split.length > 1) options[letter] = split[1];
      default:
        options.putIfAbsent(letter, () => value);
    }
  }

  // Diese Schalter von `ssh` haben einen Wert hinter sich.
  const withValue = 'BbcDEeFIiJLlmOoPpQRSWw';
  for (var i = start + 1; i < words.length && target == null; i++) {
    final word = words[i];
    if (!word.startsWith('-') || word.length < 2) {
      target = word;
      continue;
    }
    for (var j = 1; j < word.length; j++) {
      if (!withValue.contains(word[j])) continue;
      final attached = word.substring(j + 1);
      if (attached.isNotEmpty) {
        option(word[j], attached);
      } else if (i + 1 < words.length) {
        option(word[j], words[++i]);
      }
      break;
    }
  }
  final (:user, :host, :port) = _parseTarget(target ?? '');
  final jump = options['J'];
  if (jump != null && jump.contains(',')) {
    collector.note(ImportNoteKind.jumpHost, name);
  }
  final hop = jump == null || jump.contains(',') ? null : _parseTarget(jump);
  collector.add(
    name: name,
    host: host,
    port: port ?? options['p'],
    user: user.isEmpty ? options['l'] ?? '' : user,
    group: group,
    keyFile: options['i'] ?? '',
    jump: hop == null ? null : (host: hop.host, port: hop.port, user: hop.user),
    ports: ports,
  );
}

/// `user@host`, auch als `ssh://user@host:port`.
({String user, String host, String? port}) _parseTarget(String text) {
  final match = RegExp(
    r'^(?:ssh://)?(?:(.+)@)?(?:\[([^\]]+)\]|([^:/@]+))(?::(\d+))?/?$',
  ).firstMatch(text);
  return (
    user: match?[1] ?? '',
    host: match?[2] ?? match?[3] ?? '',
    port: match?[4],
  );
}

/// Windows Terminal erlaubt Kommentare und Kommas am Ende.
_Json? _read(String text) {
  final plain = text
      .replaceAllMapped(
        RegExp(r'("(?:[^"\\]|\\.)*")|//[^\n]*|/\*[\s\S]*?\*/'),
        (match) => match[1] ?? '',
      )
      .replaceAllMapped(
        RegExp(r'("(?:[^"\\]|\\.)*")|,(\s*[}\]])'),
        (match) => match[1] ?? match[2]!,
      );
  try {
    final json = jsonDecode(plain);
    return json is _Json ? json : null;
  } on FormatException {
    return null;
  }
}

List<_Json> _list(Object? value) =>
    value is List ? value.whereType<_Json>().toList() : const [];
