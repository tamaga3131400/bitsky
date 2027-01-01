import 'package:bitsky/data/repositories/vault_repository.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/routing/router.dart';
import 'package:bitsky/ui/core/confirm_dialog.dart';
import 'package:bitsky/ui/core/empty_hint.dart';
import 'package:bitsky/ui/servers/server_card.dart';
import 'package:bitsky/ui/servers/servers_view_model.dart';
import 'package:bitsky/ui/session/sessions_view_model.dart';
import 'package:bitsky/ui/sync/open_backup.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Startseite auf dem Handy und Seitenleiste auf dem Mac.
class ServersView extends ConsumerWidget {
  const new({this.sidebar = false, super.key});

  final bool sidebar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final sections = ref.watch(serverSectionsProvider);
    final searching = ref.watch(serverSearchProvider).trim().isNotEmpty;
    final activeServer = ref.watch(
      sessionsViewModelProvider.select((s) => s.active?.server.id),
    );
    final inset = sidebar ? 12.0 : 16.0;

    return Scaffold(
      backgroundColor: sidebar
          ? Theme.of(context).colorScheme.surfaceContainerLow
          : null,
      appBar: sidebar
          ? null
          : AppBar(
              title: Text(l10n.navServers),
              actions: const [_AddButton(), SizedBox(width: 8)],
            ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(inset, sidebar ? 12 : 0, inset, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: ref.read(serverSearchProvider.notifier).update,
                    decoration: InputDecoration(
                      hintText: l10n.search,
                      prefixIcon: const Icon(Icons.search),
                      // Ohne Beschriftung, sonst säße der Hinweis zu hoch.
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                if (sidebar) const _AddButton(),
              ],
            ),
          ),
          Expanded(
            child: switch (sections) {
              AsyncError() => const _VaultBroken(),
              AsyncValue(value: final sections?) when sections.isEmpty =>
                searching
                    ? EmptyHint(icon: Icons.search_off, title: l10n.noMatches)
                    : EmptyHint(
                        icon: Icons.dns_outlined,
                        title: l10n.noServers,
                        action: Column(
                          spacing: 8,
                          children: [
                            FilledButton(
                              onPressed: () =>
                                  const NewServerRoute().go(context),
                              child: Text(l10n.addServer),
                            ),
                            TextButton(
                              onPressed: () => const ImportRoute().go(context),
                              child: Text(l10n.importTitle),
                            ),
                            TextButton(
                              onPressed: () => openBackup(context, ref),
                              child: Text(l10n.backupOpen),
                            ),
                          ],
                        ),
                      ),
              AsyncValue(value: final sections?) => CustomScrollView(
                slivers: [
                  for (final section in sections)
                    SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: inset),
                      sliver: SliverMainAxisGroup(
                        slivers: [
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(2, 12, 2, 8),
                              child: Text(
                                section.group ?? l10n.openSection,
                                style: Theme.of(context).textTheme.labelLarge
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSurfaceVariant,
                                    ),
                              ),
                            ),
                          ),
                          SliverGrid.builder(
                            gridDelegate:
                                SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: sidebar ? 400 : 220,
                                  mainAxisExtent: MediaQuery.textScalerOf(
                                    context,
                                  ).scale(108),
                                  mainAxisSpacing: 10,
                                  crossAxisSpacing: 10,
                                ),
                            itemCount: section.cards.length,
                            itemBuilder: (context, index) {
                              final card = section.cards[index];
                              return ServerCard(
                                data: card,
                                selected:
                                    sidebar && card.server.id == activeServer,
                                onEdit: () =>
                                    EditServerRoute(id: card.server.id)
                                        .go(context),
                                onTap: () {
                                  ref
                                      .read(sessionsViewModelProvider.notifier)
                                      .openOrShow(card.server);
                                  const SessionRoute().go(context);
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  const SliverPadding(padding: EdgeInsets.only(bottom: 16)),
                ],
              ),
              _ => const SizedBox.shrink(),
            },
          ),
        ],
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return MenuAnchor(
      menuChildren: [
        MenuItemButton(
          leadingIcon: const Icon(Icons.dns_outlined),
          onPressed: () => const NewServerRoute().go(context),
          child: Text(l10n.newServer),
        ),
        MenuItemButton(
          leadingIcon: const Icon(Icons.download_outlined),
          onPressed: () => const ImportRoute().go(context),
          child: Text(l10n.importTitle),
        ),
      ],
      builder: (context, menu, _) => IconButton(
        tooltip: l10n.addServer,
        icon: const Icon(Icons.add),
        onPressed: () => menu.isOpen ? menu.close() : menu.open(),
      ),
    );
  }
}

/// Der Tresor ist da, lässt sich aber nicht öffnen.
class _VaultBroken extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return EmptyHint(
      icon: Icons.lock_outline,
      title: l10n.vaultBrokenTitle,
      body: l10n.vaultBrokenBody,
      action: Column(
        spacing: 8,
        children: [
          FilledButton(
            onPressed: () => ref.invalidate(vaultRepositoryProvider),
            child: Text(l10n.retry),
          ),
          TextButton(
            onPressed: () async {
              final confirmed = await confirmDialog(
                context,
                title: l10n.startOver,
                body: l10n.startOverBody,
                action: l10n.startOver,
              );
              if (confirmed) {
                await ref.read(vaultRepositoryProvider.notifier).startOver();
              }
            },
            child: Text(l10n.startOver),
          ),
        ],
      ),
    );
  }
}
