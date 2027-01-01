import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/servers/servers_view_model.dart';
import 'package:bitsky/ui/session/session_status.dart';
import 'package:material_ui/material_ui.dart';

extension ServerIconData on ServerIcon {
  IconData get data => switch (this) {
    ServerIcon.web => Icons.language_outlined,
    ServerIcon.mail => Icons.mail_outline,
    ServerIcon.database => Icons.storage_outlined,
    ServerIcon.backup => Icons.inventory_2_outlined,
    ServerIcon.media => Icons.play_circle_outline,
    ServerIcon.code => Icons.code,
    ServerIcon.cloud => Icons.cloud_outlined,
    ServerIcon.server => Icons.dns_outlined,
  };
}

class ServerCard extends StatelessWidget {
  const new({
    required this.data,
    required this.onTap,
    required this.onEdit,
    this.selected = false,
    super.key,
  });

  final ServerCardData data;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final ServerCardData(:server, :tabs, :main) = data;
    return Card(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: selected ? colors.primary : Colors.transparent),
      ),
      child: InkWell(
        onTap: onTap,
        onLongPress: onEdit,
        onSecondaryTap: onEdit,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 6, 6, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(server.icon.data, color: colors.primary),
                  const Spacer(),
                  if (main != null) StatusDot(main.activity!),
                  IconButton(
                    tooltip: AppLocalizations.of(context).edit,
                    visualDensity: VisualDensity.compact,
                    iconSize: 18,
                    color: colors.onSurfaceVariant,
                    icon: const Icon(Icons.more_horiz),
                    onPressed: onEdit,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    server.name,
                    style: theme.textTheme.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    main == null
                        ? server.address
                        : [
                            describeStatus(context, main),
                            if (tabs.length > 1)
                              AppLocalizations.of(context)
                                  .openTabs(tabs.length),
                          ].join(' · '),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
