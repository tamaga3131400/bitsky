import 'dart:async';

import 'package:bitsky/data/services/device_lock.dart';
import 'package:bitsky/domain/models/app_settings.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/lock/app_lock_view_model.dart';
import 'package:bitsky/ui/settings/settings_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// macOS setzt den Text in einen eigenen Satz ein: „Bitsky“ versucht, …
String lockReason(AppLocalizations l10n) =>
    defaultTargetPlatform == TargetPlatform.macOS
    ? l10n.lockReasonMac
    : l10n.lockReason;

/// Liegt über der ganzen App, auch über Dialogen, und verdeckt sie, solange
/// sie gesperrt ist.
class AppLockGate extends ConsumerStatefulWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<AppLockGate> createState() => _AppLockGateState();
}

class _AppLockGateState extends ConsumerState<AppLockGate>
    with WidgetsBindingObserver {
  late final AppLifecycleListener _lifecycle;
  bool _active = true;

  /// Wo die Tastatur vor dem Sperren war.
  FocusNode? _focus;

  @override
  void initState() {
    super.initState();
    // Vor dem Navigator angemeldet, deshalb kommt „Zurück“ zuerst hier an.
    WidgetsBinding.instance.addObserver(this);
    final viewModel = ref.read(appLockViewModelProvider.notifier);
    _lifecycle = AppLifecycleListener(
      onHide: viewModel.onHide,
      onShow: viewModel.onShow,
      onStateChange: (state) {
        setState(() => _active = state == AppLifecycleState.resumed);
        _askByItself();
      },
    );
    ref
      ..listenManual(isLockedProvider, fireImmediately: true, (_, locked) {
        if (locked) {
          _focus = FocusManager.instance.primaryFocus;
          WidgetsBinding.instance.addPostFrameCallback((_) => _askByItself());
        } else {
          WidgetsBinding.instance.addPostFrameCallback((_) => _restoreFocus());
        }
      })
      ..listenManual(
        settingsViewModelProvider.select((s) => s.lock != AppLock.off),
        fireImmediately: true,
        (before, on) {
          if (!on && !(before ?? false)) return;
          unawaited(ref.read(deviceLockProvider).hidePreview(hide: on));
        },
      );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _lifecycle.dispose();
    super.dispose();
  }

  /// Hinter der Sperre soll „Zurück“ nichts schließen.
  @override
  Future<bool> didPopRoute() => Future.value(ref.read(isLockedProvider));

  void _askByItself() {
    if (!mounted || !_active || !ref.read(isLockedProvider)) return;
    unawaited(_unlock(byItself: true));
  }

  Future<void> _unlock({bool byItself = false}) => ref
      .read(appLockViewModelProvider.notifier)
      .unlock(lockReason(AppLocalizations.of(context)), byItself: byItself);

  void _restoreFocus() {
    if (_focus?.context?.mounted ?? false) _focus!.requestFocus();
    _focus = null;
  }

  @override
  Widget build(BuildContext context) {
    final locked = ref.watch(isLockedProvider);
    // iOS macht beim Verlassen ein Bild für die App-Übersicht. Am Mac bleibt
    // das Fenster neben anderen sichtbar, das soll so sein.
    final covered =
        !_active &&
        defaultTargetPlatform == TargetPlatform.iOS &&
        ref.watch(settingsViewModelProvider.select((s) => s.lock)) !=
            AppLock.off;
    return Stack(
      fit: StackFit.expand,
      children: [
        ExcludeFocus(
          excluding: locked,
          child: ExcludeSemantics(
            excluding: locked,
            child: AbsorbPointer(absorbing: locked, child: widget.child),
          ),
        ),
        if (locked)
          _LockScreen(onUnlock: _unlock)
        else if (covered)
          ColoredBox(color: Theme.of(context).colorScheme.surface),
      ],
    );
  }
}

class _LockScreen extends StatelessWidget {
  const new({required this.onUnlock});

  final VoidCallback onUnlock;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surface,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.lock_outline,
              size: 40,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(l10n.lockScreenTitle, style: theme.textTheme.titleMedium),
            const SizedBox(height: 20),
            FilledButton(
              autofocus: true,
              onPressed: onUnlock,
              child: Text(l10n.unlock),
            ),
          ],
        ),
      ),
    );
  }
}
