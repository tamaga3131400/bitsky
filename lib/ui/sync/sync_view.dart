import 'dart:async';

import 'package:bitsky/data/repositories/vault_repository.dart';
import 'package:bitsky/domain/models/host_key.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/domain/models/vault_data.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/routing/router.dart';
import 'package:bitsky/ui/core/confirm_dialog.dart';
import 'package:bitsky/ui/core/page_body.dart';
import 'package:bitsky/ui/core/secret_dialog.dart';
import 'package:bitsky/ui/core/theme/app_theme.dart';
import 'package:bitsky/ui/servers/server_card.dart';
import 'package:bitsky/ui/sync/open_backup.dart';
import 'package:bitsky/ui/sync/sync_password_dialog.dart';
import 'package:bitsky/ui/sync/sync_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Hauptpasswort, Speicherorte und Sicherungsdatei.
class SyncView extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final vault = ref.watch(vaultRepositoryProvider).value;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.syncTitle)),
      body: switch (vault) {
        null => const SizedBox.shrink(),
        VaultData(syncKeys: []) => const _Start(),
        _ => _Overview(vault: vault),
      },
    );
  }
}

class _Start extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return PageBody(
      children: [
        Text(l10n.syncIntro),
        const SizedBox(height: 20),
        FilledButton(
          onPressed: () => showDialog<bool>(
            context: context,
            builder: (context) => const SyncPasswordDialog(isChange: false),
          ),
          child: Text(l10n.syncSetPassword),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () => openBackup(context, ref),
          child: Text(l10n.backupOpen),
        ),
      ],
    );
  }
}

class _Overview extends ConsumerWidget {
  const new({required this.vault});

  final VaultData vault;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final statuses = ref.watch(syncViewModelProvider);
    final viewModel = ref.read(syncViewModelProvider.notifier);
    final places = [for (final id in vault.syncPlaces) ?vault.serverById(id)];
    Widget action(
      IconData icon,
      String title,
      String hint,
      Future<void> Function() onTap,
    ) => Card(
      margin: const EdgeInsets.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        leading: Icon(icon, color: theme.colorScheme.primary),
        title: Text(title),
        subtitle: Text(hint),
        onTap: onTap,
      ),
    );

    return PageBody(
      children: [
        _Summary(statuses: [for (final p in places) statuses[p.id]]),
        const SizedBox(height: 10),
        for (var row = 0; row < places.length; row += 2)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 10,
                children: [
                  for (final place in places.skip(row).take(2))
                    Expanded(
                      child: _PlaceCard(
                        server: place,
                        status: statuses[place.id],
                      ),
                    ),
                  // Eine einzelne Karte bleibt so breit wie die anderen.
                  if (places.length == row + 1) const Spacer(),
                ],
              ),
            ),
          ),
        OutlinedButton.icon(
          onPressed: () async {
            final id = await showDialog<String>(
              context: context,
              builder: (context) => _AddPlaceDialog(vault: vault),
            );
            if (id != null) await viewModel.addPlace(id);
          },
          icon: const Icon(Icons.add),
          label: Text(l10n.syncAddPlace),
        ),
        const SizedBox(height: 24),
        Text(l10n.backupSection, style: theme.textTheme.titleSmall),
        const SizedBox(height: 8),
        action(
          Icons.save_alt,
          l10n.backupSave,
          switch (vault.lastBackup) {
            final time? => l10n.backupLast(
              DateFormat.yMd(l10n.localeName)
                  .format(DateTime.fromMillisecondsSinceEpoch(time)),
            ),
            null => l10n.backupNever,
          },
          () async {
            final messenger = ScaffoldMessenger.of(context);
            if (await viewModel.saveBackup()) {
              messenger.showSnackBar(SnackBar(content: Text(l10n.backupSaved)));
            }
          },
        ),
        action(
          Icons.folder_open,
          l10n.backupOpen,
          l10n.backupOpenHint,
          () => openBackup(context, ref),
        ),
        const SizedBox(height: 6),
        TextButton.icon(
          onPressed: () async {
            final messenger = ScaffoldMessenger.of(context);
            final changed = await showDialog<bool>(
              context: context,
              builder: (context) => const SyncPasswordDialog(isChange: true),
            );
            if (changed ?? false) {
              messenger.showSnackBar(
                SnackBar(content: Text(l10n.syncPasswordChanged)),
              );
            }
          },
          icon: const Icon(Icons.key_outlined),
          label: Text(l10n.syncChangePassword),
        ),
      ],
    );
  }
}

/// Auf einen Blick: Ist alles aktuell?
class _Summary extends ConsumerWidget {
  const new({required this.statuses});

  final List<PlaceStatus?> statuses;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final running = statuses.any((s) => s is PlaceRunning);
    final failed = statuses.any((s) => s is PlaceFailed);
    final last = [
      for (final status in statuses)
        if (status case PlaceDone(:final at)) at,
    ].fold<DateTime?>(null, (a, b) => a == null || b.isAfter(a) ? b : a);
    final (icon, title) = switch (null) {
      _ when statuses.isEmpty => (Icons.cloud_off_outlined, l10n.syncNoPlaces),
      _ when running => (Icons.sync, l10n.syncRunning),
      _ when failed => (Icons.error_outline, l10n.syncNeedsYou),
      _ when statuses.every((s) => s is PlaceDone) => (
        Icons.check_circle_outline,
        l10n.syncAllDone,
      ),
      _ => (Icons.schedule, l10n.syncWaiting),
    };
    final (background, foreground) = switch (null) {
      _ when statuses.isEmpty => (colors.surfaceContainer, colors.onSurface),
      _ when failed && !running => (
        colors.errorContainer,
        colors.onErrorContainer,
      ),
      _ => AppTheme.success(Theme.of(context).brightness),
    };
    return Card(
      color: background,
      child: ListTile(
        contentPadding: const EdgeInsets.fromLTRB(16, 6, 8, 6),
        iconColor: foreground,
        textColor: foreground,
        leading: Icon(icon, size: 28),
        title: Text(title),
        subtitle: statuses.isEmpty
            ? Text(l10n.syncNoPlacesHint)
            : last == null
            ? null
            : Text(l10n.syncLastAt(DateFormat.Hm().format(last))),
        trailing: statuses.isEmpty
            ? null
            : IconButton(
                tooltip: l10n.syncNow,
                color: foreground,
                icon: const Icon(Icons.refresh),
                onPressed: running
                    ? null
                    : () => ref
                          .read(syncViewModelProvider.notifier)
                          .sync(manual: true),
              ),
      ),
    );
  }
}

class _PlaceCard extends ConsumerWidget {
  const new({required this.server, required this.status});

  final Server server;
  final PlaceStatus? status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final failed = status is PlaceFailed;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: switch (status) {
          final PlaceFailed status => () => _solve(context, ref, status),
          _ => null,
        },
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 6, 6, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(server.icon.data, color: colors.primary),
                  const Spacer(),
                  IconButton(
                    tooltip: l10n.syncRemovePlace,
                    visualDensity: VisualDensity.compact,
                    iconSize: 18,
                    color: colors.onSurfaceVariant,
                    icon: const Icon(Icons.close),
                    onPressed: () async {
                      final viewModel = ref.read(
                        syncViewModelProvider.notifier,
                      );
                      if (await confirmDialog(
                        context,
                        title: l10n.syncRemovePlace,
                        body: l10n.syncRemovePlaceHint,
                        action: l10n.syncRemovePlace,
                      )) {
                        await viewModel.removePlace(server.id);
                      }
                    },
                  ),
                ],
              ),
              Text(
                server.name,
                style: theme.textTheme.titleSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                switch (status) {
                  PlaceDone() => l10n.syncAllDone,
                  PlaceRunning() => l10n.syncRunning,
                  PlaceFailed(:final problem) => _describe(l10n, problem),
                  PlaceWaiting() || null => l10n.syncWaiting,
                },
                style: theme.textTheme.bodySmall?.copyWith(
                  color: failed ? colors.error : colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String _describe(AppLocalizations l10n, SyncProblem problem) =>
      switch (problem) {
        SyncProblem.unreachable => l10n.syncUnreachable,
        SyncProblem.authFailed => l10n.syncAuthFailed,
        SyncProblem.noLogin => l10n.syncNoLogin,
        SyncProblem.hostKeyUnknown => l10n.syncHostKeyUnknown,
        SyncProblem.hostKeyChanged => l10n.syncHostKeyChanged,
        SyncProblem.noFiles => l10n.syncNoFiles,
        SyncProblem.passwordNeeded => l10n.syncPasswordNeeded,
        SyncProblem.newerApp => l10n.syncNewerApp,
        SyncProblem.damaged => l10n.syncDamaged,
        SyncProblem.other => l10n.syncFailed,
      };

  /// Führt zu dem, was bei diesem Problem hilft.
  Future<void> _solve(
    BuildContext context,
    WidgetRef ref,
    PlaceFailed status,
  ) async {
    final l10n = AppLocalizations.of(context);
    final viewModel = ref.read(syncViewModelProvider.notifier);
    switch (status.problem) {
      case SyncProblem.hostKeyUnknown:
        final key = status.hostKey!;
        final trusted = await showDialog<bool>(
          context: context,
          builder: (context) => _TrustDialog(hostKey: key),
        );
        if (trusted ?? false) await viewModel.trust(key);
      case SyncProblem.passwordNeeded:
        await showDialog<void>(
          context: context,
          builder: (context) => SecretDialog(
            title: l10n.syncPasswordNeeded,
            hint: l10n.syncPasswordNeededHint,
            label: l10n.syncPassword,
            wrongText: l10n.wrongPassword,
            action: l10n.open,
            onSubmit: (password) => viewModel.unlock(server.id, password),
          ),
        );
      case SyncProblem.authFailed || SyncProblem.noLogin:
        EditServerRoute(id: server.id).go(context);
      case SyncProblem.unreachable || SyncProblem.newerApp:
        await viewModel.sync(manual: true);
      case SyncProblem.hostKeyChanged ||
          SyncProblem.damaged ||
          SyncProblem.noFiles ||
          SyncProblem.other:
        final retry = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(_describe(l10n, status.problem)),
            content: SelectableText(switch (status.problem) {
              SyncProblem.hostKeyChanged => l10n.syncHostKeyChangedHint,
              SyncProblem.damaged => l10n.syncDamagedHint,
              _ => status.detail,
            }),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(l10n.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(l10n.syncNow),
              ),
            ],
          ),
        );
        if (retry ?? false) await viewModel.sync(manual: true);
    }
  }
}

class _TrustDialog extends StatelessWidget {
  const new({required this.hostKey});

  final HostKey hostKey;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.hostKeyUnknownTitle),
      content: SelectableText(
        '${l10n.hostKeyUnknownBody(hostKey.host)}\n\n${hostKey.fingerprint}',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(l10n.trust),
        ),
      ],
    );
  }
}

/// Wählt einen Server als Speicherort und gibt seine ID zurück.
class _AddPlaceDialog extends StatelessWidget {
  const new({required this.vault});

  final VaultData vault;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    return AlertDialog(
      title: Text(l10n.syncAddPlace),
      contentPadding: const EdgeInsets.fromLTRB(0, 12, 0, 0),
      content: SizedBox(
        width: 380,
        child: ListView(
          shrinkWrap: true,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
              child: Text(l10n.syncAddPlaceHint),
            ),
            for (final server in vault.servers)
              if (!vault.syncPlaces.contains(server.id))
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 24),
                  leading: Icon(server.icon.data, color: colors.primary),
                  title: Text(server.name),
                  subtitle: Text(server.address),
                  onTap: () => Navigator.pop(context, server.id),
                ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 24),
              leading: Icon(Icons.add, color: colors.primary),
              title: Text(l10n.syncNewPlace),
              subtitle: Text(l10n.syncNewPlaceHint),
              onTap: () {
                Navigator.pop(context);
                const NewServerRoute().go(context);
              },
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
      ],
    );
  }
}
