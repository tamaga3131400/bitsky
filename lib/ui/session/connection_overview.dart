import 'package:bitsky/data/repositories/vault_repository.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/domain/models/server_login.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/servers/server_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Womit sich die App verbindet, zum Prüfen vorher, währenddessen und nach
/// einem Fehler.
class ConnectionOverview extends ConsumerWidget {
  const new({
    required this.server,
    required this.actions,
    this.title,
    this.message,
    this.busy = false,
    this.failed = false,
    super.key,
  });

  final Server server;
  final List<Widget> actions;

  /// Ohne Angabe der Name des Servers.
  final String? title;
  final String? message;
  final bool busy;
  final bool failed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final vault = ref.watch(vaultRepositoryProvider).value;
    final route = vault?.routeTo(server) ?? [server];
    final rows = [
      (l10n.fieldHost, server.host),
      (l10n.fieldPort, '${server.port}'),
      (l10n.fieldUser, server.user),
      if (vault != null)
        (
          l10n.fieldLogin,
          switch (vault.logins[server.id]) {
            PasswordLogin() => l10n.loginPasswordSaved,
            KeyLogin() when vault.keyOf(server.id) != null =>
              l10n.loginKeyNamed(vault.keyOf(server.id)!.name),
            _ => l10n.loginAsked,
          },
        ),
      if (route.length > 1)
        (
          l10n.fieldJump,
          route.take(route.length - 1).map((hop) => hop.name).join(' → '),
        ),
    ];
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                failed ? Icons.link_off : server.icon.data,
                size: 36,
                color: failed ? colors.error : colors.primary,
              ),
              const SizedBox(height: 12),
              Text(
                title ?? server.name,
                style: theme.textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              if (message case final message?) ...[
                const SizedBox(height: 6),
                SelectableText(
                  message,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: 16),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.surfaceContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  child: Column(
                    children: [
                      for (final (label, value) in rows)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 5),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Text(
                                  label,
                                  style: TextStyle(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ),
                              Expanded(flex: 3, child: Text(value)),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              // Fester Platz, damit die Knöpfe beim Verbinden nicht springen.
              SizedBox(
                height: 24,
                child: busy
                    ? const Center(child: LinearProgressIndicator())
                    : null,
              ),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: actions,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
