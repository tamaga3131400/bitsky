import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/core/secret_field.dart';
import 'package:material_ui/material_ui.dart';

/// Fragt beim Verbinden nach Passwort oder Passphrase.
class SecretPrompt extends StatefulWidget {
  const new({
    required this.title,
    required this.label,
    required this.hint,
    required this.onSubmit,
    required this.onEdit,
    this.error,
    super.key,
  });

  final String title;
  final String label;

  /// Erklärt, was gefragt ist und was man sonst tun kann.
  final String hint;
  final String? error;
  final void Function(String secret, {required bool remember}) onSubmit;

  /// Öffnet die Angaben zum Server, etwa um einen Schlüssel einzutragen.
  final VoidCallback onEdit;

  @override
  State<SecretPrompt> createState() => _SecretPromptState();
}

class _SecretPromptState extends State<SecretPrompt> {
  final _secret = TextEditingController();
  bool _remember = true;
  bool _missing = false;

  @override
  void dispose() {
    _secret.dispose();
    super.dispose();
  }

  void _submit() {
    if (_secret.text.isEmpty) {
      setState(() => _missing = true);
      return;
    }
    widget.onSubmit(_secret.text, remember: _remember);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    // Eigenes Material, sonst sieht man das Antippen vor dem Terminal nicht.
    return Material(
      type: MaterialType.transparency,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.title,
                  style: theme.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  widget.hint,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                SecretField(
                  controller: _secret,
                  label: widget.label,
                  error: _missing ? l10n.fieldRequired : widget.error,
                  autofocus: true,
                  onSubmitted: _submit,
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(l10n.rememberSecret),
                  value: _remember,
                  onChanged: (value) => setState(() => _remember = value!),
                ),
                const SizedBox(height: 8),
                FilledButton(onPressed: _submit, child: Text(l10n.connect)),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: widget.onEdit,
                  child: Text(l10n.editServer),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
