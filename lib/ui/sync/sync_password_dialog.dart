import 'package:bitsky/domain/password_strength.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/core/secret_field.dart';
import 'package:bitsky/ui/sync/sync_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Legt das Hauptpasswort fest oder ändert es. Gibt `true` zurück, wenn es
/// gespeichert ist.
class SyncPasswordDialog extends ConsumerStatefulWidget {
  const new({required this.isChange, super.key});

  final bool isChange;

  @override
  ConsumerState<SyncPasswordDialog> createState() => _SyncPasswordDialogState();
}

class _SyncPasswordDialogState extends ConsumerState<SyncPasswordDialog> {
  final _old = TextEditingController();
  final _password = TextEditingController();
  final _repeat = TextEditingController();
  bool _busy = false;
  bool _oldIsWrong = false;

  /// Erst nach dem ersten Versuch stehen Fehler da.
  bool _tried = false;

  @override
  void dispose() {
    for (final field in [_old, _password, _repeat]) {
      field.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (_busy) return;
    setState(() {
      _tried = true;
      _oldIsWrong = false;
    });
    if (rate(_password.text) == PasswordStrength.weak ||
        _password.text != _repeat.text) {
      return;
    }
    setState(() => _busy = true);
    final viewModel = ref.read(syncViewModelProvider.notifier);
    if (widget.isChange && !await viewModel.isPassword(_old.text)) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _oldIsWrong = true;
      });
      return;
    }
    await viewModel.setPassword(_password.text);
    if (mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      scrollable: true,
      title: Text(
        widget.isChange ? l10n.syncChangePassword : l10n.syncSetPassword,
      ),
      content: SizedBox(
        width: 380,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            Text(l10n.syncPasswordAdvice),
            if (widget.isChange)
              SecretField(
                controller: _old,
                label: l10n.syncPasswordOld,
                error: _oldIsWrong ? l10n.wrongPassword : null,
                autofocus: true,
              ),
            SecretField(
              controller: _password,
              label: l10n.syncPassword,
              autofocus: !widget.isChange,
            ),
            ListenableBuilder(
              listenable: _password,
              builder: (context, _) => _Strength(_password.text),
            ),
            ListenableBuilder(
              listenable: Listenable.merge([_password, _repeat]),
              builder: (context, _) => SecretField(
                controller: _repeat,
                label: l10n.syncPasswordRepeat,
                error: _tried && _password.text != _repeat.text
                    ? l10n.syncPasswordDifferent
                    : null,
                onSubmitted: _submit,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _busy ? null : _submit, child: Text(l10n.save)),
      ],
    );
  }
}

class _Strength extends StatelessWidget {
  const new(this.password);

  final String password;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final (share, color, text) = switch (rate(password)) {
      _ when password.isEmpty => (0.0, theme.colorScheme.outline, ''),
      PasswordStrength.weak => (
        0.33,
        theme.colorScheme.error,
        l10n.syncPasswordWeak,
      ),
      PasswordStrength.good => (
        0.66,
        theme.colorScheme.primary,
        l10n.syncPasswordGood,
      ),
      PasswordStrength.strong => (
        1.0,
        theme.colorScheme.primary,
        l10n.syncPasswordStrong,
      ),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        LinearProgressIndicator(
          value: share,
          color: color,
          backgroundColor: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(4),
          minHeight: 5,
        ),
        Text(text, style: theme.textTheme.bodySmall?.copyWith(color: color)),
      ],
    );
  }
}
