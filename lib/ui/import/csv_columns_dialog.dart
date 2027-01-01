import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Fragt, was in welcher Spalte steht. Gibt die Zuordnung zurück oder `null`.
class CsvColumnsDialog extends StatefulWidget {
  const new({required this.table, super.key});

  final CsvTable table;

  @override
  State<CsvColumnsDialog> createState() => _CsvColumnsDialogState();
}

class _CsvColumnsDialogState extends State<CsvColumnsDialog> {
  late final Map<CsvField, int> _columns = {...widget.table.columns};

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      scrollable: true,
      title: Text(l10n.csvColumns),
      content: SizedBox(
        width: 360,
        child: Column(
          spacing: 14,
          children: [
            const SizedBox.shrink(),
            for (final field in CsvField.values)
              DropdownButtonFormField<int?>(
                isExpanded: true,
                initialValue: _columns[field],
                decoration: InputDecoration(
                  labelText: switch (field) {
                    CsvField.host => l10n.csvHost,
                    CsvField.name => l10n.csvName,
                    CsvField.port => l10n.csvPort,
                    CsvField.user => l10n.csvUser,
                    CsvField.password => l10n.csvPassword,
                    CsvField.group => l10n.csvGroup,
                  },
                ),
                items: [
                  DropdownMenuItem(child: Text(l10n.csvNoColumn)),
                  for (final (index, title) in widget.table.titles.indexed)
                    DropdownMenuItem(
                      value: index,
                      child: Text(
                        title.isEmpty ? l10n.csvColumn(index + 1) : title,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: (column) => setState(() {
                  if (column == null) {
                    _columns.remove(field);
                  } else {
                    _columns[field] = column;
                  }
                }),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _columns.containsKey(CsvField.host)
              ? () => Navigator.pop(context, _columns)
              : null,
          child: Text(l10n.done),
        ),
      ],
    );
  }
}
