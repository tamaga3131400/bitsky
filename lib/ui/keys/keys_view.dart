import 'package:bitsky/data/services/ssh_keys.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/core/confirm_dialog.dart';
import 'package:bitsky/ui/core/empty_hint.dart';
import 'package:bitsky/ui/core/page_body.dart';
import 'package:bitsky/ui/keys/add_key_dialog.dart';
import 'package:bitsky/ui/keys/create_key_dialog.dart';
import 'package:bitsky/ui/keys/keys_view_model.dart';
import 'package:bitsky/ui/keys/public_key_box.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class KeysView extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final entries = ref.watch(keysViewModelProvider).value ?? const [];

    Future<void> delete(KeyEntry entry) async {
      final confirmed = await confirmDialog(
        context,
        title: l10n.deleteKeyTitle(entry.key.name),
        body: l10n.deleteKeyBody(entry.usedBy),
        action: l10n.delete,
      );
      if (confirmed) {
        await ref.read(keysViewModelProvider.notifier).delete(entry.key.id);
      }
    }

    Future<void> showPublic(KeyEntry entry) async {
      final line = await publicKeyLine(entry.key);
      if (!context.mounted) return;
      await showPublicKeyDialog(
        context,
        title: entry.key.name,
        publicKey: line,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.keysTitle),
        actions: [
          MenuAnchor(
            menuChildren: [
              MenuItemButton(
                leadingIcon: const Icon(Icons.auto_awesome_outlined),
                onPressed: () => showCreateKeyDialog(context),
                child: Text(l10n.keyCreate),
              ),
              MenuItemButton(
                leadingIcon: const Icon(Icons.key_outlined),
                onPressed: () => showAddKeyDialog(context),
                child: Text(l10n.keyAdd),
              ),
            ],
            builder: (context, menu, _) => IconButton(
              tooltip: l10n.add,
              icon: const Icon(Icons.add),
              onPressed: () => menu.isOpen ? menu.close() : menu.open(),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: entries.isEmpty
          ? EmptyHint(icon: Icons.key_outlined, title: l10n.keyNone)
          : PageBody(
              children: [
                for (final entry in entries)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.key_outlined, color: colors.primary),
                    title: Text(entry.key.name),
                    subtitle: Text(
                      [
                        l10n.keyUsedBy(entry.usedBy),
                        if (entry.locked) l10n.keyLocked,
                      ].join(' · '),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Ohne Passphrase ist der Schlüssel nicht lesbar.
                        if (!entry.locked || entry.key.passphrase != null)
                          IconButton(
                            tooltip: l10n.publicKey,
                            icon: const Icon(Icons.upload_outlined),
                            onPressed: () => showPublic(entry),
                          ),
                        IconButton(
                          tooltip: l10n.delete,
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => delete(entry),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
    );
  }
}
