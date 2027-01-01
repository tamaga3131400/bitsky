import 'package:bitsky/domain/models/port_rule.dart';
import 'package:bitsky/domain/new_id.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/ports/ports_view_model.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Legt eine Weiterleitung an oder ändert [rule].
Future<void> showPortDialog(
  BuildContext context, {
  required String serverId,
  PortRule? rule,
}) => showDialog<void>(
  context: context,
  builder: (_) => _PortDialog(serverId: serverId, rule: rule),
);

class _PortDialog extends ConsumerStatefulWidget {
  const new({required this.serverId, required this.rule});

  final String serverId;
  final PortRule? rule;

  @override
  ConsumerState<_PortDialog> createState() => _PortDialogState();
}

class _PortDialogState extends ConsumerState<_PortDialog> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.rule?.name);
  late final _port = TextEditingController(text: _text(widget.rule?.port));
  late final _host = TextEditingController(
    text: widget.rule?.host ?? 'localhost',
  );
  late final _localPort = TextEditingController(
    text: _text(widget.rule?.localPort),
  );

  static String _text(int? port) => port == null ? '' : '$port';

  int? get _suggestion => switch (int.tryParse(_port.text)) {
    final port? => PortRule.suggestLocalPort(port),
    null => null,
  };

  @override
  void dispose() {
    for (final controller in [_name, _port, _host, _localPort]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final navigator = Navigator.of(context);
    final host = _host.text.trim();
    await ref
        .read(portsViewModelProvider.notifier)
        .save(
          widget.serverId,
          PortRule(
            id: widget.rule?.id ?? newId(),
            name: _name.text.trim(),
            port: int.parse(_port.text),
            host: host.isEmpty ? 'localhost' : host,
            localPort: int.tryParse(_localPort.text) ?? _suggestion!,
            enabled: widget.rule?.enabled ?? true,
          ),
        );
    navigator.pop();
  }

  Future<void> _delete() async {
    final navigator = Navigator.of(context);
    await ref
        .read(portsViewModelProvider.notifier)
        .delete(widget.serverId, widget.rule!.id);
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    String? validatePort(String? value, {required bool optional}) {
      if (value == null || value.isEmpty) {
        return optional ? null : l10n.fieldRequired;
      }
      final port = int.tryParse(value) ?? 0;
      return port < 1 || port > 65535 ? l10n.fieldPortInvalid : null;
    }

    Widget portField(
      TextEditingController controller,
      String label, {
      bool optional = false,
      String? hint,
    }) => TextFormField(
      controller: controller,
      autofocus: !optional && widget.rule == null,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        floatingLabelBehavior: hint == null
            ? null
            : FloatingLabelBehavior.always,
      ),
      validator: (value) => validatePort(value, optional: optional),
      onChanged: (_) => setState(() {}),
      onFieldSubmitted: (_) => _save(),
    );

    const gap = SizedBox(height: 12);
    return AlertDialog(
      title: Text(widget.rule == null ? l10n.portAdd : l10n.portEdit),
      content: SizedBox(
        width: 360,
        child: Form(
          key: _form,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(l10n.portDialogHint),
                const SizedBox(height: 16),
                portField(_port, l10n.portRemote),
                gap,
                portField(
                  _localPort,
                  l10n.portLocal,
                  optional: true,
                  hint: _suggestion?.toString(),
                ),
                gap,
                TextFormField(
                  controller: _host,
                  autocorrect: false,
                  enableSuggestions: false,
                  keyboardType: TextInputType.url,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: l10n.portHost,
                    helperText: l10n.portHostHint,
                    helperMaxLines: 3,
                  ),
                ),
                gap,
                TextFormField(
                  controller: _name,
                  decoration: InputDecoration(labelText: l10n.portName),
                  onFieldSubmitted: (_) => _save(),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        if (widget.rule != null)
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
