import 'package:bitsky/data/services/device_lock.dart';
import 'package:bitsky/domain/models/app_settings.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/routing/router.dart';
import 'package:bitsky/ui/lock/app_lock_gate.dart';
import 'package:bitsky/ui/lock/app_lock_view_model.dart';
import 'package:bitsky/ui/settings/about_section.dart';
import 'package:bitsky/ui/settings/settings_view_model.dart';
import 'package:bitsky/ui/sync/sync_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class SettingsView extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final settings = ref.watch(settingsViewModelProvider);
    final viewModel = ref.read(settingsViewModelProvider.notifier);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navSettings)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.appearance, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          SegmentedButton<AppThemeMode>(
            segments: [
              ButtonSegment(
                value: AppThemeMode.system,
                label: Text(l10n.themeSystem),
              ),
              ButtonSegment(
                value: AppThemeMode.light,
                label: Text(l10n.themeLight),
              ),
              ButtonSegment(
                value: AppThemeMode.dark,
                label: Text(l10n.themeDark),
              ),
            ],
            selected: {settings.themeMode},
            onSelectionChanged: (value) => viewModel.setThemeMode(value.single),
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.terminalAlwaysDark),
            value: settings.terminalAlwaysDark,
            onChanged: (value) => viewModel.setTerminalAlwaysDark(value: value),
          ),
          const SizedBox(height: 16),
          Text(l10n.lockSection, style: Theme.of(context).textTheme.titleSmall),
          const _LockSettings(),
          const SizedBox(height: 16),
          Text(l10n.dataSection, style: Theme.of(context).textTheme.titleSmall),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.key_outlined),
            title: Text(l10n.keysTitle),
            subtitle: Text(l10n.keysHint),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => const KeysRoute().go(context),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.download_outlined),
            title: Text(l10n.importTitle),
            subtitle: Text(l10n.importHint),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => const ImportRoute().go(context),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.sync),
            title: Text(l10n.syncTitle),
            subtitle: Text(
              ref
                      .watch(syncViewModelProvider)
                      .values
                      .any((status) => status is PlaceFailed)
                  ? l10n.syncNeedsYou
                  : l10n.syncHint,
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => const SyncRoute().go(context),
          ),
          const SizedBox(height: 16),
          const AboutSection(),
        ],
      ),
    );
  }
}

class _LockSettings extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final lock = ref.watch(settingsViewModelProvider.select((s) => s.lock));
    Future<void> change(AppLock lock) async {
      final messenger = ScaffoldMessenger.of(context);
      final result = await ref
          .read(appLockViewModelProvider.notifier)
          .change(lock, lockReason(l10n));
      if (result == DeviceCheck.unavailable) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.lockNoDeviceCode)));
      }
    }

    return Column(
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.lockTitle),
          subtitle: Text(l10n.lockHint),
          value: lock != AppLock.off,
          onChanged: (on) => change(on ? AppLock.minute : AppLock.off),
        ),
        if (lock != AppLock.off)
          DropdownButtonFormField<AppLock>(
            initialValue: lock,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.lockWhen),
            items: [
              for (final (value, label) in [
                (AppLock.immediately, l10n.lockImmediately),
                (AppLock.minute, l10n.lockMinute),
                (AppLock.fiveMinutes, l10n.lockFiveMinutes),
                (AppLock.start, l10n.lockStart),
              ])
                DropdownMenuItem(value: value, child: Text(label)),
            ],
            onChanged: (value) => change(value!),
          ),
      ],
    );
  }
}
