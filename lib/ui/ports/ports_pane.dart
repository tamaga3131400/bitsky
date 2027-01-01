import 'package:bitsky/data/services/ssh_service.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/core/empty_hint.dart';
import 'package:bitsky/ui/core/page_body.dart';
import 'package:bitsky/ui/core/theme/app_theme.dart';
import 'package:bitsky/ui/ports/port_dialog.dart';
import 'package:bitsky/ui/ports/ports_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Dienste des Servers, die auf diesem Gerät erreichbar sind.
class PortsPane extends ConsumerWidget {
  const new({required this.serverId, required this.connected, super.key});

  final String serverId;
  final bool connected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final entries = ref.watch(portEntriesProvider(serverId));
    final add = FilledButton.icon(
      icon: const Icon(Icons.add),
      label: Text(l10n.portAdd),
      onPressed: () => showPortDialog(context, serverId: serverId),
    );
    if (entries.isEmpty) {
      return EmptyHint(
        icon: Icons.swap_horiz,
        title: l10n.portsEmpty,
        body: l10n.portsEmptyHint,
        action: add,
      );
    }
    return PageBody(
      children: [
        for (final entry in entries)
          _PortCard(serverId: serverId, entry: entry, connected: connected),
        const SizedBox(height: 6),
        Align(alignment: Alignment.centerLeft, child: add),
        // Am Mac läuft die App auch im Hintergrund weiter.
        if (defaultTargetPlatform != TargetPlatform.macOS) ...[
          const SizedBox(height: 16),
          Text(
            l10n.portsBackgroundHint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}

class _PortCard extends ConsumerWidget {
  const new({
    required this.serverId,
    required this.entry,
    required this.connected,
  });

  final String serverId;
  final PortEntry entry;
  final bool connected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final PortEntry(:rule, :status) = entry;
    String describe(PortFailure failure) => switch (failure) {
      PortFailure.inUse => l10n.portInUse(rule.localPort),
      PortFailure.notAllowed => l10n.portNotAllowed(rule.localPort),
      PortFailure.denied => l10n.portDenied,
      PortFailure.noAnswer => l10n.portNoAnswer(rule.target),
      PortFailure.other => l10n.portOther,
    };
    final (text, color) = switch (status) {
      PortFailed(:final failure) => (describe(failure), colors.error),
      PortOpen(lastFailure: final failure?) => (
        describe(failure),
        colors.error,
      ),
      PortOpen() => (l10n.portOpen(rule.localAddress), AppTheme.online),
      PortIdle() => (
        rule.enabled && !connected ? l10n.portWaiting : l10n.portOff,
        colors.onSurfaceVariant,
      ),
    };
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.only(left: 16, right: 8),
        title: Text(rule.name.isEmpty ? rule.target : rule.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (rule.name.isNotEmpty) Text(rule.target),
            Text(text, style: TextStyle(color: color)),
          ],
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (status is PortOpen)
              IconButton(
                tooltip: l10n.portCopy,
                icon: const Icon(Icons.copy_outlined, size: 20),
                onPressed: () async {
                  final messenger = ScaffoldMessenger.of(context);
                  await Clipboard.setData(
                    ClipboardData(text: rule.localAddress),
                  );
                  messenger.showSnackBar(
                    SnackBar(content: Text(l10n.portCopied(rule.localAddress))),
                  );
                },
              ),
            Switch(
              value: rule.enabled,
              onChanged: (enabled) => ref
                  .read(portsViewModelProvider.notifier)
                  .save(serverId, rule.copyWith(enabled: enabled)),
            ),
          ],
        ),
        onTap: () => showPortDialog(context, serverId: serverId, rule: rule),
      ),
    );
  }
}
