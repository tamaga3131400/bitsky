import 'package:bitsky/domain/models/ssh_key.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/keys/keys_view_model.dart';
import 'package:bitsky/ui/keys/public_key_box.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Erstellt einen Schlüssel und zeigt danach, was auf den Server muss. Gibt
/// ihn zurück oder `null` beim Abbrechen.
Future<SshKey?> showCreateKeyDialog(BuildContext context) async {
  final created = await showDialog<({SshKey key, String publicKey})>(
    context: context,
    builder: (_) => const _CreateKeyDialog(),
  );
  if (created == null) return null;
  if (context.mounted) {
    await showPublicKeyDialog(
      context,
      title: AppLocalizations.of(context).keyCreated,
      publicKey: created.publicKey,
    );
  }
  return created.key;
}

class _CreateKeyDialog extends ConsumerStatefulWidget {
  const new();

  @override
  ConsumerState<_CreateKeyDialog> createState() => _CreateKeyDialogState();
}

class _CreateKeyDialogState extends ConsumerState<_CreateKeyDialog> {
  final _name = TextEditingController(text: 'Bitsky');
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    if (_busy || _name.text.trim().isEmpty) return;
    setState(() => _busy = true);
    final created = await ref
        .read(keysViewModelProvider.notifier)
        .create(_name.text);
    if (mounted) Navigator.of(context).pop(created);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    // Hält den Provider am Leben, solange der Dialog offen ist.
    ref.watch(keysViewModelProvider);
    return AlertDialog(
      title: Text(l10n.keyCreate),
      scrollable: true,
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 12,
          children: [
            for (final (icon, title, body) in [
              (Icons.lock_outline, l10n.keyPem, l10n.keyCreatePrivate),
              (Icons.dns_outlined, l10n.publicKey, l10n.keyCreatePublic),
            ])
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(icon, color: colors.primary),
                title: Text(title),
                subtitle: Text(body),
              ),
            TextField(
              controller: _name,
              textInputAction: TextInputAction.done,
              onChanged: (_) => setState(() {}),
              onSubmitted: (_) => _create(),
              decoration: InputDecoration(labelText: l10n.fieldName),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _busy || _name.text.trim().isEmpty ? null : _create,
          child: Text(l10n.create),
        ),
      ],
    );
  }
}
