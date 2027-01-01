import 'package:bitsky/data/services/ssh_keys.dart';
import 'package:bitsky/domain/models/ssh_key.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/core/secret_field.dart';
import 'package:bitsky/ui/keys/keys_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Gibt den gespeicherten Schlüssel zurück oder `null` beim Abbrechen.
Future<SshKey?> showAddKeyDialog(BuildContext context) =>
    showDialog<SshKey>(context: context, builder: (_) => const _AddKeyDialog());

class _AddKeyDialog extends ConsumerStatefulWidget {
  const new();

  @override
  ConsumerState<_AddKeyDialog> createState() => _AddKeyDialogState();
}

class _AddKeyDialogState extends ConsumerState<_AddKeyDialog> {
  final _path = TextEditingController();
  final _name = TextEditingController();
  final _pem = TextEditingController();
  final _passphrase = TextEditingController();
  AddKeyProblem? _problem;
  bool _busy = false;

  bool get _locked => inspectPem(_pem.text.trim()) == PemState.locked;

  @override
  void dispose() {
    _path.dispose();
    _name.dispose();
    _pem.dispose();
    _passphrase.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final file = await ref.read(keysViewModelProvider.notifier).pickFile();
    if (file == null || !mounted) return;
    setState(() => _show(file));
  }

  Future<void> _loadPath() async {
    final path = _path.text.trim();
    if (path.isEmpty) return;
    final (file, problem) = await ref
        .read(keysViewModelProvider.notifier)
        .loadPath(path);
    if (!mounted) return;
    setState(() {
      _problem = problem;
      if (file != null) _show(file);
    });
  }

  void _show(KeyFile file) {
    _problem = inspectPem(file.pem) == PemState.unusable
        ? AddKeyProblem.unusable
        : null;
    _pem.text = file.pem;
    _name.text = file.name;
  }

  Future<void> _save() async {
    if (_busy) return;
    setState(() => _busy = true);
    final (key, problem) = await ref
        .read(keysViewModelProvider.notifier)
        .add(name: _name.text, pem: _pem.text, passphrase: _passphrase.text);
    if (!mounted) return;
    if (key != null) return Navigator.of(context).pop(key);
    setState(() {
      _busy = false;
      _problem = problem;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Hält den Provider am Leben, solange der Dialog offen ist.
    ref.watch(keysViewModelProvider);
    return AlertDialog(
      title: Text(l10n.keyAdd),
      scrollable: true,
      content: SizedBox(
        width: 420,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 12,
          children: [
            OutlinedButton.icon(
              icon: const Icon(Icons.folder_open_outlined),
              label: Text(l10n.keyFromFile),
              onPressed: _pickFile,
            ),
            // Auf dem Handy gibt es keine Pfade, die man kennen könnte.
            if (defaultTargetPlatform == TargetPlatform.macOS)
              TextField(
                controller: _path,
                autocorrect: false,
                enableSuggestions: false,
                textInputAction: TextInputAction.go,
                onSubmitted: (_) => _loadPath(),
                onChanged: (_) => setState(() => _problem = null),
                decoration: InputDecoration(
                  labelText: l10n.keyPath,
                  hintText: '~/.ssh/id_ed25519',
                  errorText: _problem == AddKeyProblem.notFound
                      ? l10n.keyPathNotFound
                      : null,
                  suffixIcon: IconButton(
                    tooltip: l10n.keyPathLoad,
                    icon: const Icon(Icons.arrow_forward),
                    onPressed: _loadPath,
                  ),
                ),
              ),
            TextField(
              controller: _pem,
              minLines: 3,
              maxLines: 5,
              autocorrect: false,
              enableSuggestions: false,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
              onChanged: (_) => setState(() => _problem = null),
              decoration: InputDecoration(
                labelText: l10n.keyPem,
                hintText: l10n.keyPemHint,
                errorText: _problem == AddKeyProblem.unusable
                    ? l10n.keyInvalid
                    : null,
                errorMaxLines: 2,
              ),
            ),
            TextField(
              controller: _name,
              decoration: InputDecoration(labelText: l10n.fieldName),
            ),
            if (_locked)
              SecretField(
                controller: _passphrase,
                label: l10n.passphrase,
                hint: l10n.keyPassphraseHint,
                error: _problem == AddKeyProblem.wrongPassphrase
                    ? l10n.wrongPassphrase
                    : null,
                onSubmitted: _save,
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
          onPressed: _busy || _pem.text.trim().isEmpty ? null : _save,
          child: Text(l10n.add),
        ),
      ],
    );
  }
}
