import 'package:bitsky/data/services/command_catalog.dart';
import 'package:bitsky/domain/models/command.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/settings/settings_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Schaltet mitgelieferte Pakete ein und aus.
Future<void> showPacksDialog(BuildContext context) =>
    showDialog<void>(context: context, builder: (_) => const _PacksDialog());

class _PacksDialog extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final language = Localizations.localeOf(context).languageCode;
    final catalog = ref.watch(commandCatalogProvider(language)).value;
    final enabled = ref.watch(settingsViewModelProvider.select((s) => s.packs));
    return AlertDialog(
      title: Text(l10n.packs),
      contentPadding: const EdgeInsets.symmetric(vertical: 12),
      content: SizedBox(
        width: 380,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final pack in catalog?.packs ?? const <CommandPack>[])
                if (pack.id == CommandCatalog.systemPack)
                  SwitchListTile(
                    title: Text(pack.title),
                    subtitle: Text(l10n.packAlwaysOn),
                    value: true,
                    onChanged: null,
                  )
                else
                  SwitchListTile(
                    title: Text(pack.title),
                    subtitle: Text(l10n.packCount(pack.commands.length)),
                    value: enabled.contains(pack.id),
                    onChanged: (value) => ref
                        .read(settingsViewModelProvider.notifier)
                        .setPack(pack.id, enabled: value),
                  ),
            ],
          ),
        ),
      ),
      actions: [
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.done),
        ),
      ],
    );
  }
}
