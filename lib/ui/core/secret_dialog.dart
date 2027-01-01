import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/core/secret_field.dart';
import 'package:material_ui/material_ui.dart';

/// Fragt nach einem Passwort und bleibt offen, bis es stimmt.
class SecretDialog extends StatefulWidget {
  const new({
    required this.title,
    required this.label,
    required this.wrongText,
    required this.action,
    required this.onSubmit,
    this.hint,
    super.key,
  });

  final String title;

  /// Erklärung unter dem Feld.
  final String? hint;
  final String label;
  final String wrongText;
  final String action;

  /// Gibt `false` zurück, wenn das Passwort falsch ist.
  final Future<bool> Function(String secret) onSubmit;

  @override
  State<SecretDialog> createState() => _SecretDialogState();
}

class _SecretDialogState extends State<SecretDialog> {
  final _secret = TextEditingController();
  bool _busy = false;
  bool _wrong = false;

  @override
  void dispose() {
    _secret.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy || _secret.text.isEmpty) return;
    setState(() => _busy = true);
    final ok = await widget.onSubmit(_secret.text);
    if (!mounted) return;
    if (ok) return Navigator.of(context).pop();
    setState(() {
      _busy = false;
      _wrong = true;
    });
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.title),
    content: SizedBox(
      width: 360,
      child: SecretField(
        controller: _secret,
        label: widget.label,
        hint: widget.hint,
        error: _wrong ? widget.wrongText : null,
        autofocus: true,
        onSubmitted: _submit,
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(AppLocalizations.of(context).cancel),
      ),
      FilledButton(
        onPressed: _busy ? null : _submit,
        child: Text(widget.action),
      ),
    ],
  );
}
