import 'dart:ui';

import 'package:bitsky/data/services/command_catalog.dart';
import 'package:bitsky/domain/models/command.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/commands/command_dialog.dart';
import 'package:bitsky/ui/commands/command_form.dart';
import 'package:bitsky/ui/commands/commands_view_model.dart';
import 'package:bitsky/ui/commands/packs_dialog.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Suche, Leiste mit den Paketen und darunter die Befehle in Gruppen.
class CommandPanel extends ConsumerStatefulWidget {
  const new({this.target, this.searchFocus, this.onClose, super.key});

  /// Wohin die Befehle gehen. `null` heißt: Es ist nichts verbunden, sie
  /// lassen sich nur kopieren.
  final CommandTarget? target;
  final FocusNode? searchFocus;
  final VoidCallback? onClose;

  @override
  ConsumerState<CommandPanel> createState() => _CommandPanelState();
}

class _CommandPanelState extends ConsumerState<CommandPanel> {
  final _search = TextEditingController();

  /// Das in der Leiste gewählte Paket, `null` für alle.
  String? _pack;
  final Set<String> _open = {ownPackId, CommandCatalog.systemPack};
  String? _expanded;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final language = Localizations.localeOf(context).languageCode;
    final catalog = ref.watch(commandCatalogProvider(language)).value;
    // Nur einen Augenblick beim ersten Öffnen.
    if (catalog == null) return const SizedBox.shrink();
    final own = ref.watch(ownCommandsProvider);
    final packs = [
      CommandPack(id: ownPackId, title: l10n.ownCommands, commands: own),
      ...?ref.watch(activePacksProvider(language)).value,
    ];
    // Ein inzwischen ausgeschaltetes Paket zeigt wieder alle.
    final chosen = packs.any((pack) => pack.id == _pack) ? _pack : null;
    final query = _search.text.trim();

    final rows = <Widget>[];
    var found = false;
    for (final pack in packs) {
      if (chosen != null && pack.id != chosen) continue;
      final commands = query.isEmpty
          ? pack.commands
          : pack.commands.where((c) => matchesQuery(c, query)).toList();
      if (query.isNotEmpty && commands.isEmpty) continue;
      found = true;
      // Beim Suchen und bei einem einzelnen Paket ist alles aufgeklappt.
      final fixed = query.isNotEmpty || chosen != null;
      final open = fixed || _open.contains(pack.id);
      rows.add(
        _GroupHeader(
          title: pack.title,
          count: commands.length,
          open: open,
          onTap: fixed
              ? null
              : () => setState(
                  () => open ? _open.remove(pack.id) : _open.add(pack.id),
                ),
        ),
      );
      if (!open) continue;
      for (final command in commands) {
        final expanded = _expanded == command.id;
        rows.add(
          CommandRow(
            key: ValueKey(command.id),
            command: command,
            catalog: catalog,
            expanded: expanded,
            target: widget.target,
            onTap: () =>
                setState(() => _expanded = expanded ? null : command.id),
            onEdit: pack.id == ownPackId
                ? () => showCommandDialog(context, command: command)
                : null,
          ),
        );
      }
      if (pack.id == ownPackId && query.isEmpty) {
        rows.add(
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: TextButton.icon(
                icon: const Icon(Icons.add, size: 18),
                label: Text(l10n.commandAdd),
                onPressed: () => showCommandDialog(context),
              ),
            ),
          ),
        );
      }
    }

    return Material(
      type: MaterialType.transparency,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              12,
              12,
              widget.onClose == null ? 12 : 4,
              4,
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _search,
                    focusNode: widget.searchFocus,
                    autocorrect: false,
                    enableSuggestions: false,
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      hintText: l10n.commandSearch,
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: query.isEmpty
                          ? null
                          : IconButton(
                              tooltip: l10n.clearSearch,
                              icon: const Icon(Icons.close, size: 18),
                              onPressed: () => setState(_search.clear),
                            ),
                      // Ohne Beschriftung, sonst säße der Hinweis zu hoch.
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                if (widget.onClose case final onClose?)
                  IconButton(
                    tooltip: l10n.close,
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: onClose,
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: ScrollConfiguration(
                    // Auch mit der Maus ziehen, ein Mausrad scrollt nicht
                    // seitlich.
                    behavior: ScrollConfiguration.of(
                      context,
                    ).copyWith(dragDevices: PointerDeviceKind.values.toSet()),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        spacing: 6,
                        children: [
                          for (final (id, title) in [
                            (null, l10n.allCommands),
                            for (final pack in packs) (pack.id, pack.title),
                          ])
                            ChoiceChip(
                              label: Text(title),
                              selected: id == chosen,
                              showCheckmark: false,
                              side: BorderSide.none,
                              backgroundColor: colors.surfaceContainer,
                              selectedColor: colors.secondaryContainer,
                              visualDensity: VisualDensity.compact,
                              onSelected: (_) => setState(() => _pack = id),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Steht fest, damit man ihn auch in der Spalte sieht.
                TextButton.icon(
                  icon: const Icon(Icons.tune, size: 18),
                  label: Text(l10n.packs),
                  onPressed: () => showPacksDialog(context),
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: found
                ? ListView(
                    padding: const EdgeInsets.only(bottom: 10),
                    children: rows,
                  )
                : Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      l10n.commandNoMatches,
                      textAlign: TextAlign.center,
                      style: TextStyle(color: colors.onSurfaceVariant),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _GroupHeader extends StatelessWidget {
  const new({
    required this.title,
    required this.count,
    required this.open,
    required this.onTap,
  });

  final String title;
  final int count;
  final bool open;

  /// `null`, wenn sich die Gruppe gerade nicht zuklappen lässt.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final color = colors.onPrimaryContainer;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
      child: Material(
        color: colors.primary.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: Semantics(
          button: onTap != null,
          expanded: onTap == null ? null : open,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Row(
                spacing: 6,
                children: [
                  if (onTap != null)
                    Icon(
                      open ? Icons.expand_more : Icons.chevron_right,
                      size: 20,
                      color: color,
                    ),
                  Expanded(
                    child: Text(
                      title,
                      style: theme.textTheme.labelLarge?.copyWith(color: color),
                    ),
                  ),
                  Text(
                    '$count',
                    style: theme.textTheme.bodySmall?.copyWith(color: color),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
