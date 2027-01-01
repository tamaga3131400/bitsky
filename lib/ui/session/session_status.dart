import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/core/theme/app_theme.dart';
import 'package:bitsky/ui/session/sessions_view_model.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// Zustand eines Tabs in wenigen Worten, etwa „Verbunden seit 20:51“.
String describeStatus(BuildContext context, SessionTab tab) {
  final l10n = AppLocalizations.of(context);
  final locale = Localizations.localeOf(context).toString();
  final since = tab.since ?? DateTime.now();
  final format = DateUtils.isSameDay(since, DateTime.now())
      ? DateFormat.Hm(locale)
      : DateFormat.MMMd(locale).add_Hm();
  final time = format.format(since);
  return switch (tab.status) {
    TabReady() => l10n.statusReady,
    TabConnected() => l10n.statusConnected(time),
    TabClosed() => l10n.statusClosed(time),
    TabFailed() || TabHostKeyChanged() => l10n.statusFailed,
    TabConnecting() => l10n.statusConnecting,
    TabReconnecting() => l10n.statusReconnecting,
    TabAskHostKey() ||
    TabAskPassword() ||
    TabAskPassphrase() => l10n.statusWaiting,
  };
}

/// Grün verbunden, orange unterwegs, rot getrennt. Die Farbe steht nie allein,
/// daneben oder im Hinweis steht derselbe Zustand in Worten.
class StatusDot extends StatelessWidget {
  const new(this.activity, {super.key});

  final TabActivity activity;

  @override
  Widget build(BuildContext context) => Container(
    width: 9,
    height: 9,
    decoration: BoxDecoration(
      color: switch (activity) {
        TabActivity.connected => AppTheme.online,
        TabActivity.busy => AppTheme.busy,
        TabActivity.offline => AppTheme.offline,
      },
      shape: BoxShape.circle,
    ),
  );
}
