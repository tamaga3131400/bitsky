import 'package:bitsky/data/services/command_catalog.dart';
import 'package:bitsky/domain/command_template.dart';
import 'package:bitsky/domain/models/command.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/core/confirm_dialog.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Der verbundene Server, an den ein Befehl geht.
typedef CommandTarget = ({
  String serverName,
  void Function(String command, {required bool run}) send,
});

const _mono = TextStyle(
  fontFamily: 'Menlo',
  fontFamilyFallback: ['monospace'],
  fontSize: 12,
);

/// Eine Zeile, die sich zum Ausfüllen und Ausführen aufklappt.
class CommandRow extends StatelessWidget {
  const new({
    required this.command,
    required this.catalog,
    required this.expanded,
    required this.target,
    required this.onTap,
    required this.onEdit,
    super.key,
  });

  final Command command;
  final CommandCatalog catalog;
  final bool expanded;
  final CommandTarget? target;
  final VoidCallback onTap;

  /// Nur bei eigenen Befehlen.
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 6),
      child: Material(
        // Durchscheinend, damit es auf jedem Untergrund gleich absetzt.
        color: colors.onSurface.withValues(alpha: 0.06),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: expanded ? BorderSide(color: colors.primary) : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              expanded: expanded,
              child: InkWell(
                onTap: onTap,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  child: Row(
                    spacing: 8,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(command.title),
                            if (!expanded)
                              Text(
                                catalog.readable(command.text),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: _mono.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (command.changes)
                        Tooltip(
                          message: l10n.commandChanges,
                          child: Icon(
                            Icons.warning_amber,
                            size: 18,
                            color: colors.error,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            if (expanded)
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                child: _CommandForm(
                  command: command,
                  catalog: catalog,
                  target: target,
                  onEdit: onEdit,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CommandForm extends StatefulWidget {
  const new({
    required this.command,
    required this.catalog,
    required this.target,
    required this.onEdit,
  });

  final Command command;
  final CommandCatalog catalog;
  final CommandTarget? target;
  final VoidCallback? onEdit;

  @override
  State<_CommandForm> createState() => _CommandFormState();
}

class _CommandFormState extends State<_CommandForm> {
  final _fields = <String, TextEditingController>{};
  bool _checked = false;

  @override
  void dispose() {
    for (final field in _fields.values) {
      field.dispose();
    }
    super.dispose();
  }

  /// Der Befehl mit allem, was schon ausgefüllt ist.
  String _filled(List<String> names) => fillIn(widget.command.text, {
    for (final name in names)
      if (_fields[name]!.text.trim().isNotEmpty)
        name: _fields[name]!.text.trim(),
  });

  bool _complete(List<String> names) {
    setState(() => _checked = true);
    return names.every((name) => _fields[name]!.text.trim().isNotEmpty);
  }

  Future<void> _copy(List<String> names) async {
    if (!_complete(names)) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: _filled(names)));
    messenger.showSnackBar(SnackBar(content: Text(l10n.copied)));
  }

  Future<void> _send(
    CommandTarget target,
    List<String> names, {
    required bool run,
  }) async {
    if (!_complete(names)) return;
    final l10n = AppLocalizations.of(context);
    final line = _filled(names);
    if (run && widget.command.changes) {
      final confirmed = await confirmDialog(
        context,
        title: l10n.commandConfirm(target.serverName),
        body: line,
        action: l10n.commandRun,
      );
      if (!confirmed) return;
    }
    target.send(line, run: run);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final catalog = widget.catalog;
    final Command(:hint, :text, :forMac) = widget.command;
    final names = placeholdersOf(text);
    for (final name in names) {
      _fields.putIfAbsent(
        name,
        () => TextEditingController(text: catalog.placeholder(name).value),
      );
    }
    final target = forMac ? null : widget.target;
    final notes = [
      if (hint.isNotEmpty) hint,
      if (forMac) l10n.commandForMac,
      if (!forMac && target == null) l10n.commandNotConnected,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        for (final note in notes)
          Text(note, style: TextStyle(color: colors.onSurfaceVariant)),
        for (final name in names)
          TextField(
            controller: _fields[name],
            autocorrect: false,
            enableSuggestions: false,
            smartDashesType: SmartDashesType.disabled,
            smartQuotesType: SmartQuotesType.disabled,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              labelText: catalog.placeholder(name).label,
              fillColor: colors.surface,
              errorText: _checked && _fields[name]!.text.trim().isEmpty
                  ? l10n.fieldRequired
                  : null,
            ),
            onChanged: (_) => setState(() {}),
          ),
        // Zeigt genau, was gleich im Terminal steht.
        SelectableText(catalog.readable(_filled(names)), style: _mono),
        Wrap(
          spacing: 4,
          runSpacing: 4,
          alignment: WrapAlignment.end,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            if (widget.onEdit case final onEdit?)
              IconButton(
                tooltip: l10n.edit,
                icon: const Icon(Icons.edit_outlined, size: 20),
                onPressed: onEdit,
              ),
            if (target == null)
              FilledButton(
                onPressed: () => _copy(names),
                child: Text(l10n.copy),
              )
            else ...[
              IconButton(
                tooltip: l10n.copy,
                icon: const Icon(Icons.copy, size: 20),
                onPressed: () => _copy(names),
              ),
              TextButton(
                onPressed: () => _send(target, names, run: false),
                child: Text(l10n.commandInsert),
              ),
              FilledButton(
                onPressed: () => _send(target, names, run: true),
                child: Text(l10n.commandRun),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
