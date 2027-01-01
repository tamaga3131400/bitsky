import 'package:bitsky/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Fragt nach einem Namen für eine Datei oder einen Ordner. `null`, wenn
/// abgebrochen oder nichts geändert wurde.
Future<String?> showNameDialog(
  BuildContext context, {
  required String title,
  required String action,
  String name = '',
}) => showDialog<String>(
  context: context,
  builder: (_) => _NameDialog(title: title, action: action, name: name),
);

class _NameDialog extends StatefulWidget {
  const new({required this.title, required this.action, required this.name});

  final String title;
  final String action;
  final String name;

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  late final _name = TextEditingController(text: widget.name);
  String? _error;

  @override
  void initState() {
    super.initState();
    // Meistens soll die Endung bleiben.
    final dot = widget.name.lastIndexOf('.');
    _name.selection = TextSelection(
      baseOffset: 0,
      extentOffset: dot > 0 ? dot : widget.name.length,
    );
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = AppLocalizations.of(context);
    final name = _name.text;
    if (name.trim().isEmpty) {
      return setState(() => _error = l10n.fieldRequired);
    }
    if (name.contains('/') || name == '.' || name == '..') {
      return setState(() => _error = l10n.nameInvalid);
    }
    Navigator.of(context).pop(name == widget.name ? null : name);
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.title),
    content: SizedBox(
      width: 360,
      child: TextField(
        controller: _name,
        autofocus: true,
        autocorrect: false,
        enableSuggestions: false,
        decoration: InputDecoration(
          labelText: AppLocalizations.of(context).fieldName,
          errorText: _error,
        ),
        onSubmitted: (_) => _submit(),
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Text(AppLocalizations.of(context).cancel),
      ),
      FilledButton(onPressed: _submit, child: Text(widget.action)),
    ],
  );
}
