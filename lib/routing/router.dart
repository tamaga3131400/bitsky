import 'package:bitsky/ui/commands/commands_view.dart';
import 'package:bitsky/ui/core/app_shell.dart';
import 'package:bitsky/ui/import/import_view.dart';
import 'package:bitsky/ui/keys/keys_view.dart';
import 'package:bitsky/ui/servers/server_form_view.dart';
import 'package:bitsky/ui/servers/servers_view.dart';
import 'package:bitsky/ui/session/session_view.dart';
import 'package:bitsky/ui/settings/settings_view.dart';
import 'package:bitsky/ui/sync/sync_view.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'router.g.dart';

@Riverpod(keepAlive: true)
GoRouter router(Ref ref) {
  final router = GoRouter(
    routes: $appRoutes,
    initialLocation: const ServersRoute().location,
  );
  ref.onDispose(router.dispose);
  return router;
}

@TypedStatefulShellRoute<AppShellRoute>(
  branches: [
    TypedStatefulShellBranch<ServersBranch>(
      routes: [
        TypedGoRoute<ServersRoute>(
          path: '/servers',
          routes: [
            TypedGoRoute<NewServerRoute>(path: 'new'),
            TypedGoRoute<EditServerRoute>(path: 'edit/:id'),
            TypedGoRoute<ImportRoute>(path: 'import'),
          ],
        ),
      ],
    ),
    TypedStatefulShellBranch<SessionBranch>(
      routes: [
        TypedGoRoute<SessionRoute>(
          path: '/session',
          routes: [TypedGoRoute<EditSessionServerRoute>(path: 'edit/:id')],
        ),
      ],
    ),
    TypedStatefulShellBranch<CommandsBranch>(
      routes: [TypedGoRoute<CommandsRoute>(path: '/commands')],
    ),
    TypedStatefulShellBranch<SettingsBranch>(
      routes: [
        TypedGoRoute<SettingsRoute>(
          path: '/settings',
          routes: [
            TypedGoRoute<KeysRoute>(path: 'keys'),
            TypedGoRoute<SyncRoute>(path: 'sync'),
          ],
        ),
      ],
    ),
  ],
)
class AppShellRoute extends StatefulShellRouteData {
  const new();

  @override
  Widget builder(
    BuildContext context,
    GoRouterState state,
    StatefulNavigationShell navigationShell,
  ) => AppShell(navigationShell: navigationShell);
}

class ServersBranch extends StatefulShellBranchData {
  const new();
}

class SessionBranch extends StatefulShellBranchData {
  const new();
}

class CommandsBranch extends StatefulShellBranchData {
  const new();
}

class SettingsBranch extends StatefulShellBranchData {
  const new();
}

class ServersRoute extends GoRouteData with $ServersRoute {
  const new();

  // Mit Seitenleiste sind die Server immer sichtbar, rechts steht das Terminal.
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      isWideLayout(context) ? const SessionView() : const ServersView();
}

class NewServerRoute extends GoRouteData with $NewServerRoute {
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const ServerFormView();
}

class EditServerRoute extends GoRouteData with $EditServerRoute {
  const new({required this.id});

  final String id;

  // Eigener Schlüssel je Server, sonst blieben am Mac beim Wechsel von einem
  // Server zum anderen die alten Eingaben stehen.
  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ServerFormView(key: ValueKey(id), serverId: id);
}

class ImportRoute extends GoRouteData with $ImportRoute {
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => const ImportView();
}

class SessionRoute extends GoRouteData with $SessionRoute {
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SessionView();
}

/// Bearbeiten aus der Verbindung heraus. Danach geht es dorthin zurück, und
/// die Serverliste bleibt, wie sie war.
class EditSessionServerRoute extends GoRouteData with $EditSessionServerRoute {
  const new({required this.id});

  final String id;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ServerFormView(key: ValueKey(id), serverId: id, fromSession: true);
}

class CommandsRoute extends GoRouteData with $CommandsRoute {
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const CommandsView();
}

class SettingsRoute extends GoRouteData with $SettingsRoute {
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const SettingsView();
}

class KeysRoute extends GoRouteData with $KeysRoute {
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => const KeysView();
}

class SyncRoute extends GoRouteData with $SyncRoute {
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => const SyncView();
}
