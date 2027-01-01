import 'package:bitsky/data/repositories/vault_repository.dart';
import 'package:bitsky/domain/models/command.dart';
import 'package:bitsky/domain/new_id.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Legt einen eigenen Befehl an oder ändert [command].
Future<void> showCommandDialog(BuildContext context, {Command? command}) =>
    showDialog<void>(
      context: context,
      builder: (_) => _CommandDialog(command: command),
    );

class _CommandDialog extends ConsumerStatefulWidget {
  const new({required this.command});

  final Command? command;

  @override
  ConsumerState<_CommandDialog> createState() => _CommandDialogState();
}

class _CommandDialogState extends ConsumerState<_CommandDialog> {
  final _form = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.command?.title);
  late final _text = TextEditingController(text: widget.command?.text);
  late final _hint = TextEditingController(text: widget.command?.hint);
  late bool _changes = widget.command?.changes ?? false;

  VaultRepository get _vault => ref.read(vaultRepositoryProvider.notifier);

  @override
  void dispose() {
    for (final controller in [_title, _text, _hint]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final navigator = Navigator.of(context);
    await _vault.saveCommand(
      Command(
        id: widget.command?.id ?? newId(),
        title: _title.text.trim(),
        text: _text.text.trim(),
        hint: _hint.text.trim(),
        changes: _changes,
      ),
    );
    navigator.pop();
  }

  Future<void> _delete() async {
    final navigator = Navigator.of(context);
    await _vault.deleteCommand(widget.command!.id);
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    const gap = SizedBox(height: 12);
    String? required(String? value) =>
        value == null || value.trim().isEmpty ? l10n.fieldRequired : null;
    return AlertDialog(
      title: Text(widget.command == null ? l10n.commandAdd : l10n.commandEdit),
      content: SizedBox(
        width: 440,
        child: Form(
          key: _form,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _title,
                  autofocus: widget.command == null,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(labelText: l10n.fieldName),
                  validator: required,
                ),
                gap,
                TextFormField(
                  controller: _text,
                  minLines: 2,
                  maxLines: 6,
                  // Umbrechen ja, aber keine zweite Zeile: Sie würde beim
                  // Einfügen sofort laufen.
                  keyboardType: TextInputType.text,
                  inputFormatters: [
                    FilteringTextInputFormatter.deny(
                      RegExp(r'\s*[\r\n]+\s*'),
                      replacementString: ' ',
                    ),
                  ],
                  autocorrect: false,
                  enableSuggestions: false,
                  smartDashesType: SmartDashesType.disabled,
                  smartQuotesType: SmartQuotesType.disabled,
                  style: const TextStyle(
                    fontFamily: 'Menlo',
                    fontFamilyFallback: ['monospace'],
                    fontSize: 13,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.commandText,
                    helperText: l10n.commandTextHint('{{name}}'),
                    helperMaxLines: 4,
                  ),
                  validator: required,
                ),
                gap,
                TextFormField(
                  controller: _hint,
                  maxLines: null,
                  decoration: InputDecoration(labelText: l10n.commandHint),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.commandAsk),
                  subtitle: Text(l10n.commandAskHint),
                  value: _changes,
                  onChanged: (value) => setState(() => _changes = value),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        if (widget.command != null)
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: _delete,
            child: Text(l10n.delete),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _save, child: Text(l10n.save)),
      ],
    );
  }
}
