import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/routing/router.dart';
import 'package:bitsky/ui/core/page_body.dart';
import 'package:bitsky/ui/core/secret_dialog.dart';
import 'package:bitsky/ui/import/csv_columns_dialog.dart';
import 'package:bitsky/ui/import/import_view_model.dart';
import 'package:bitsky/ui/import/termius_help.dart';
import 'package:bitsky/ui/servers/server_card.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Programm wählen, Vorschau mit Häkchen, übernehmen.
class ImportView extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(importViewModelProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.importTitle),
        leading: state is ImportPreview
            ? BackButton(
                onPressed: ref.read(importViewModelProvider.notifier).back,
              )
            : null,
      ),
      body: switch (state) {
        ImportChoosing(:final failed) => _SourceList(failed: failed),
        ImportReading() => const Center(child: CircularProgressIndicator()),
        ImportPreview() => _Preview(state: state),
      },
    );
  }
}

class _SourceList extends ConsumerWidget {
  const new({required this.failed});

  final bool failed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final viewModel = ref.read(importViewModelProvider.notifier);
    final touch =
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.android;
    return PageBody(
      children: [
        if (failed)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              l10n.importFailed,
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
        for (final (source, icon, title, hint) in [
          (
            ImportSource.termius,
            Icons.dns_outlined,
            'Termius',
            touch ? l10n.importTermiusFilesHint : l10n.importTermiusHint,
          ),
          (
            ImportSource.tabby,
            Icons.tab_outlined,
            'Tabby',
            l10n.importTabbyHint,
          ),
          (
            ImportSource.openSsh,
            Icons.terminal,
            'OpenSSH',
            touch ? l10n.importSshFilesHint : l10n.importSshFolderHint,
          ),
          (
            ImportSource.csv,
            Icons.table_chart_outlined,
            l10n.importCsv,
            l10n.importCsvHint,
          ),
          (
            null,
            Icons.description_outlined,
            l10n.importOther,
            l10n.importOtherHint,
          ),
        ])
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              leading: Icon(icon, color: theme.colorScheme.primary),
              title: Text(title),
              subtitle: Text(hint),
              trailing: const Icon(Icons.chevron_right),
              onTap: () async {
                // Den Export gibt es nur am Computer.
                if (source == ImportSource.termius &&
                    !touch &&
                    !await showTermiusHelp(context)) {
                  return;
                }
                await viewModel.choose(source);
              },
            ),
          ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(l10n.importMore, style: theme.textTheme.titleSmall),
            DecoratedBox(
              decoration: BoxDecoration(
                color: theme.colorScheme.secondaryContainer,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                child: Text(
                  l10n.importExperimental,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSecondaryContainer,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          l10n.importMoreHint,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 10),
        Card(
          margin: EdgeInsets.zero,
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: ListTile.divideTiles(
              context: context,
              tiles: [
                for (final (source, title, hint) in [
                  (ImportSource.electerm, 'electerm', l10n.importElectermHint),
                  (
                    ImportSource.fileZilla,
                    'FileZilla',
                    l10n.importFileZillaHint,
                  ),
                  (ImportSource.iTerm, 'iTerm2', l10n.importITermHint),
                  (ImportSource.mobaXterm, 'MobaXterm', l10n.importMobaHint),
                  (ImportSource.mRemoteNg, 'mRemoteNG', l10n.importMRemoteHint),
                  (ImportSource.putty, 'PuTTY, KiTTY', l10n.importPuttyHint),
                  (ImportSource.remmina, 'Remmina', l10n.importRemminaHint),
                  (ImportSource.secureCrt, 'SecureCRT', l10n.importCrtHint),
                  (
                    ImportSource.windowsTerminal,
                    'Windows Terminal',
                    l10n.importWindowsTerminalHint,
                  ),
                  (ImportSource.winScp, 'WinSCP', l10n.importWinScpHint),
                  (ImportSource.xshell, 'Xshell', l10n.importXshellHint),
                ])
                  ListTile(
                    title: Text(title),
                    subtitle: Text(hint),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => viewModel.choose(source),
                  ),
              ],
            ).toList(),
          ),
        ),
      ],
    );
  }
}

class _Preview extends ConsumerWidget {
  const new({required this.state});

  final ImportPreview state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final viewModel = ref.read(importViewModelProvider.notifier);
    final result = state.result;
    final missingKeys = {
      for (final server in result.servers) ?server.missingKeyFile,
    };
    final looseKeys = state.withLooseKeys ? result.looseKeys.length : 0;
    return Column(
      children: [
        Expanded(
          child: PageBody(
            children: [
              if (result.vaultLocked)
                _ActionCard(
                  icon: Icons.lock_outline,
                  title: l10n.importOpenVault,
                  body: l10n.importOpenVaultHint,
                  onTap: () => showDialog<void>(
                    context: context,
                    builder: (context) => SecretDialog(
                      title: l10n.importOpenVault,
                      label: l10n.importVaultPassword,
                      wrongText: l10n.wrongPassword,
                      action: l10n.open,
                      onSubmit: viewModel.openVault,
                    ),
                  ),
                ),
              if (result.table case final table?)
                _ActionCard(
                  icon: Icons.table_chart_outlined,
                  title: l10n.csvColumns,
                  body: table.columns.containsKey(CsvField.host)
                      ? l10n.csvColumnsHint
                      : l10n.csvHostMissing,
                  onTap: () async {
                    final columns = await showDialog<Map<CsvField, int>>(
                      context: context,
                      builder: (context) => CsvColumnsDialog(table: table),
                    );
                    if (columns != null) await viewModel.setColumns(columns);
                  },
                ),
              if (missingKeys.isNotEmpty)
                _ActionCard(
                  icon: Icons.key_outlined,
                  title: l10n.importAddKeys,
                  body: l10n.importAddKeysHint(missingKeys.join(', ')),
                  onTap: viewModel.addKeyFiles,
                ),
              if (result.servers.isEmpty && result.looseKeys.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    result.vaultLocked
                        ? l10n.importAllLocked
                        : l10n.importNothing,
                    textAlign: TextAlign.center,
                  ),
                ),
              for (final (index, item) in result.servers.indexed)
                _ServerRow(
                  item: item,
                  selected: state.selected.contains(index),
                  exists: state.existing.contains(index),
                  replaces: state.replacing.contains(index),
                  jump: result.servers
                      .where((s) => s.server.id == item.server.jumpId)
                      .firstOrNull
                      ?.server
                      .name,
                  onToggle: () => viewModel.toggle(index),
                ),
              if (result.looseKeys.isNotEmpty)
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  value: state.withLooseKeys,
                  onChanged: (_) => viewModel.toggleLooseKeys(),
                  secondary: Icon(
                    Icons.key_outlined,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  title: Text(l10n.importLooseKeys(result.looseKeys.length)),
                  subtitle: Text(
                    result.looseKeys.map((key) => key.name).join(', '),
                  ),
                ),
              if (result.notes.isNotEmpty) _Notes(notes: result.notes),
            ],
          ),
        ),
        const Divider(),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: state.selected.isEmpty && looseKeys == 0
                    ? null
                    : () async {
                        final messenger = ScaffoldMessenger.of(context);
                        final count = await viewModel.confirm();
                        messenger.showSnackBar(
                          SnackBar(
                            content: Text(
                              count == 0
                                  ? l10n.importDoneKeys(looseKeys)
                                  : l10n.importDone(count),
                            ),
                          ),
                        );
                        if (context.mounted) const ServersRoute().go(context);
                      },
                child: Text(
                  state.selected.isEmpty && looseKeys > 0
                      ? l10n.importConfirmKeys(looseKeys)
                      : l10n.importConfirm(state.selected.length),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ActionCard extends StatelessWidget {
  const new({
    required this.icon,
    required this.title,
    required this.body,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String body;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: colors.primaryContainer,
      margin: const EdgeInsets.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        iconColor: colors.onPrimaryContainer,
        textColor: colors.onPrimaryContainer,
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(body),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class _ServerRow extends StatelessWidget {
  const new({
    required this.item,
    required this.selected,
    required this.exists,
    required this.replaces,
    required this.jump,
    required this.onToggle,
  });

  final ImportedServer item;
  final bool selected;
  final bool exists;
  final bool replaces;

  /// Name des Sprungservers.
  final String? jump;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final ImportedServer(:server, :password, :key, :missingKeyFile) = item;
    final details = [
      if (exists && selected && replaces) l10n.importLoginReplaced,
      if (exists && selected && !replaces) l10n.importLoginAdded,
      server.address,
      if (server.group.isNotEmpty) server.group,
      if (jump case final jump?) l10n.importWithJump(jump),
      if (server.ports.isNotEmpty) l10n.importWithPorts(server.ports.length),
      if (key != null) l10n.importWithKey(key.name),
      if (password != null) l10n.importWithPassword,
      if (missingKeyFile != null) l10n.importKeyMissing(missingKeyFile),
    ].join(' · ');
    return CheckboxListTile(
      contentPadding: EdgeInsets.zero,
      controlAffinity: ListTileControlAffinity.leading,
      value: selected,
      // Ein vorhandener Server wird nie doppelt angelegt. Bringt der Import
      // nichts mit, gibt es deshalb nichts zu übernehmen.
      onChanged:
          exists &&
              !item.hasLogin &&
              server.jumpId == null &&
              server.ports.isEmpty
          ? null
          : (_) => onToggle(),
      secondary: Icon(server.icon.data, color: colors.primary),
      title: Text(
        exists ? '${server.name} (${l10n.importExists})' : server.name,
      ),
      subtitle: Text(details),
    );
  }
}

class _Notes extends StatelessWidget {
  const new({required this.notes});

  final List<ImportNote> notes;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    String describe(ImportNoteKind kind) => switch (kind) {
      ImportNoteKind.jumpHost => l10n.noteJumpHost,
      ImportNoteKind.portForwarding => l10n.notePortForwarding,
      ImportNoteKind.proxy => l10n.noteProxy,
      ImportNoteKind.noHost => l10n.noteNoHost,
      ImportNoteKind.notSsh => l10n.noteNotSsh,
      ImportNoteKind.includeOutside => l10n.noteInclude,
      ImportNoteKind.matchBlock => l10n.noteMatch,
      ImportNoteKind.keyUnusable => l10n.noteKeyUnusable,
      ImportNoteKind.userGuessed => l10n.noteUserGuessed,
      ImportNoteKind.passwordLocked => l10n.notePasswordLocked,
      ImportNoteKind.fileEncrypted => l10n.noteFileEncrypted,
    };
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      shape: const Border(),
      title: Text(l10n.importNotes(notes.length)),
      children: [
        for (final kind in ImportNoteKind.values)
          if (notes.any((n) => n.kind == kind))
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(describe(kind)),
              subtitle: Text(
                [
                  for (final note in notes)
                    if (note.kind == kind) note.subject,
                ].join(', '),
              ),
            ),
      ],
    );
  }
}
