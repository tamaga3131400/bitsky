import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/core/split_view.dart';
import 'package:bitsky/ui/servers/servers_view.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Breit genug für eine Seitenleiste. Ein Handy im Querformat ist es nicht.
bool isWideLayout(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  return size.width >= 720 && size.height >= 480;
}

/// Sagt den Seiten, ob die Bildschirmtastatur offen ist. In `MediaQuery` steht
/// das dort nicht mehr, weil der [Scaffold] des Rahmens die Höhe verbraucht.
class KeyboardVisibility extends InheritedWidget {
  const new({required this.visible, required super.child, super.key});

  final bool visible;

  static bool of(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<KeyboardVisibility>()
          ?.visible ??
      false;

  @override
  bool updateShouldNotify(KeyboardVisibility oldWidget) =>
      visible != oldWidget.visible;
}

/// Rahmen der App: Leiste unten auf dem Handy, Seitenleiste auf dem Mac.
class AppShell extends StatelessWidget {
  const new({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  void _go(int index) => navigationShell.goBranch(
    index,
    initialLocation: index == navigationShell.currentIndex,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final items = [
      (Icons.dns_outlined, Icons.dns, l10n.navServers),
      (Icons.terminal_outlined, Icons.terminal, l10n.navTerminal),
      (Icons.bolt_outlined, Icons.bolt, l10n.navCommands),
      (Icons.settings_outlined, Icons.settings, l10n.navSettings),
    ];

    final keyboardVisible = MediaQuery.viewInsetsOf(context).bottom > 0;
    final page = KeyboardVisibility(
      visible: keyboardVisible,
      child: navigationShell,
    );

    if (!isWideLayout(context)) {
      return Scaffold(
        body: page,
        // Mit offener Tastatur zählt jede Zeile im Terminal.
        bottomNavigationBar: keyboardVisible
            ? null
            : NavigationBar(
                selectedIndex: navigationShell.currentIndex,
                onDestinationSelected: _go,
                destinations: [
                  for (final (icon, selectedIcon, label) in items)
                    NavigationDestination(
                      icon: Icon(icon),
                      selectedIcon: Icon(selectedIcon),
                      label: label,
                    ),
                ],
              ),
      );
    }

    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      body: SplitView(
        split: PaneSplit.sidebar,
        first: ColoredBox(
          color: colors.surfaceContainerLow,
          child: SafeArea(
            child: Column(
              children: [
                const Expanded(child: ServersView(sidebar: true)),
                const Divider(),
                Padding(
                  padding: const EdgeInsets.all(6),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Die Server stehen hier schon in der Seitenleiste.
                      for (final (index, item) in items.indexed.skip(1))
                        IconButton(
                          tooltip: item.$3,
                          isSelected: navigationShell.currentIndex == index,
                          icon: Icon(item.$1),
                          selectedIcon: Icon(item.$2),
                          onPressed: () => _go(index),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        second: page,
      ),
    );
  }
}
