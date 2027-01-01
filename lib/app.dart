import 'package:bitsky/domain/models/app_settings.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/routing/router.dart';
import 'package:bitsky/ui/core/theme/app_theme.dart';
import 'package:bitsky/ui/lock/app_lock_gate.dart';
import 'package:bitsky/ui/ports/ports_view_model.dart';
import 'package:bitsky/ui/session/sessions_view_model.dart';
import 'package:bitsky/ui/settings/settings_view_model.dart';
import 'package:bitsky/ui/sync/sync_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class BitskyApp extends ConsumerStatefulWidget {
  const new({super.key});

  @override
  ConsumerState<BitskyApp> createState() => _BitskyAppState();
}

class _BitskyAppState extends ConsumerState<BitskyApp> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: () {
        ref.read(sessionsViewModelProvider.notifier).onResume();
        ref.read(syncViewModelProvider.notifier).onResume();
      },
      onHide: () => ref.read(syncViewModelProvider.notifier).flush(),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Hält die Ports offen, auch wenn ihre Seite nicht zu sehen ist.
    ref
      ..listen(portsViewModelProvider, (_, _) {})
      // Gleicht auch ab, wenn die Einstellungen nie offen waren.
      ..listen(syncViewModelProvider, (_, _) {});
    return MaterialApp.router(
      title: 'Bitsky',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: switch (ref.watch(
        settingsViewModelProvider.select((s) => s.themeMode),
      )) {
        AppThemeMode.system => ThemeMode.system,
        AppThemeMode.light => ThemeMode.light,
        AppThemeMode.dark => ThemeMode.dark,
      },
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => AppLockGate(child: child!),
      routerConfig: ref.watch(routerProvider),
    );
  }
}
