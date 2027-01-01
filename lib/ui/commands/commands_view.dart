import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/routing/router.dart';
import 'package:bitsky/ui/commands/command_panel.dart';
import 'package:bitsky/ui/session/sessions_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Alle Befehle auf einer eigenen Seite. Ist ein Server verbunden, gehen sie
/// in dessen Terminal.
class CommandsView extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final tab = ref.watch(sessionsViewModelProvider.select((s) => s.active));
    final connected = tab != null && tab.status is TabConnected;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navCommands)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              if (connected)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      l10n.commandTarget(tab.server.name),
                      style: TextStyle(color: colors.onSurfaceVariant),
                    ),
                  ),
                ),
              Expanded(
                child: CommandPanel(
                  target: connected
                      ? (
                          serverName: tab.server.name,
                          send: (command, {required run}) {
                            ref.read(sessionsViewModelProvider.notifier)
                              ..show(tab.id, SessionPane.terminal)
                              ..emulatorOf(tab.id).send(command, run: run);
                            const SessionRoute().go(context);
                          },
                        )
                      : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
