import 'package:bitsky/data/repositories/vault_repository.dart';
import 'package:bitsky/data/services/command_catalog.dart';
import 'package:bitsky/domain/models/command.dart';
import 'package:bitsky/ui/settings/settings_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'commands_view_model.g.dart';

/// Kennung der Gruppe mit den selbst angelegten Befehlen.
const ownPackId = 'own';

/// Selbst angelegte Befehle, nach Namen.
@riverpod
List<Command> ownCommands(Ref ref) {
  final commands = ref.watch(
    vaultRepositoryProvider.select((vault) => vault.value?.commands),
  );
  return [...?commands]
    ..sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
}

/// Die eingeschalteten Pakete.
@riverpod
Future<List<CommandPack>> activePacks(Ref ref, String language) async {
  final enabled = ref.watch(settingsViewModelProvider.select((s) => s.packs));
  final catalog = await ref.watch(commandCatalogProvider(language).future);
  return [
    for (final pack in catalog.packs)
      if (pack.id == CommandCatalog.systemPack || enabled.contains(pack.id))
        pack,
  ];
}

/// Ob die Spalte mit den Befehlen neben dem Terminal offen ist.
@Riverpod(keepAlive: true)
class CommandColumn extends _$CommandColumn {
  @override
  bool build() => false;

  // Methode statt Setter, damit alle ViewModels gleich bedient werden.
  // ignore: use_setters_to_change_properties
  void show({required bool open}) => state = open;
}

/// Ob jedes Wort aus [query] im Befehl vorkommt.
bool matchesQuery(Command command, String query) {
  final text = '${command.title} ${command.text} ${command.hint}'.toLowerCase();
  return query.toLowerCase().split(RegExp(r'\s+')).every(text.contains);
}
