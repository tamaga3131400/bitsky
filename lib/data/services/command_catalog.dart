import 'dart:convert';

import 'package:bitsky/domain/command_template.dart';
import 'package:bitsky/domain/models/command.dart';
import 'package:flutter/services.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'command_catalog.g.dart';

typedef PlaceholderInfo = ({String label, String value});

/// Die mitgelieferten Befehle aus `assets/commands.json` in einer Sprache.
class CommandCatalog {
  const new _(this.packs, this._placeholders);

  factory parse(String source, String language) {
    final json = jsonDecode(source) as Map<String, dynamic>;
    String localized(Object? texts) =>
        (texts as Map<String, dynamic>?)?[language] as String? ??
        texts?['en'] as String? ??
        '';
    final packs = [
      for (final pack in (json['packs'] as List).cast<Map<String, dynamic>>())
        CommandPack(
          id: pack['id'] as String,
          title: localized(pack['title']),
          commands: [
            for (final (index, command)
                in (pack['commands'] as List)
                    .cast<Map<String, dynamic>>()
                    .indexed)
              Command(
                id: '${pack['id']}/$index',
                title: localized(command['title']),
                text: command['text'] as String,
                hint: localized(command['hint']),
                changes: command['changes'] == true,
                forMac: command['mac'] == true,
              ),
          ],
        ),
    ];
    return CommandCatalog._(packs, {
      for (final MapEntry(:key, :value)
          in (json['placeholders'] as Map<String, dynamic>).entries)
        key: (
          label: localized(value),
          value: (value as Map<String, dynamic>)['value'] as String? ?? '',
        ),
    });
  }

  /// Dieses Paket ist immer eingeschaltet.
  static const systemPack = 'system';

  final List<CommandPack> packs;
  final Map<String, PlaceholderInfo> _placeholders;

  /// Beschriftung und Vorgabe zu einem Platzhalter. In eigenen Befehlen steht
  /// dort der Name, den der Mensch gewählt hat.
  PlaceholderInfo placeholder(String name) =>
      _placeholders[name] ?? (label: name, value: '');

  /// [command] zum Lesen, etwa `cd ‹Ordner›` statt `cd {{folder}}`.
  String readable(String command) =>
      withLabels(command, (name) => placeholder(name).label);
}

@Riverpod(keepAlive: true)
Future<CommandCatalog> commandCatalog(Ref ref, String language) async =>
    CommandCatalog.parse(
      // Der Provider merkt sich das Ergebnis schon.
      await rootBundle.loadString('assets/commands.json', cache: false),
      language,
    );
