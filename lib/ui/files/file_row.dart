import 'package:bitsky/l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

/// `2 KB`, `48 MB`, `1,2 GB`.
String formatSize(int bytes, String locale) {
  const units = ['B', 'KB', 'MB', 'GB', 'TB'];
  var value = bytes.toDouble();
  var unit = 0;
  while (value >= 1000 && unit < units.length - 1) {
    value /= 1000;
    unit++;
  }
  final digits = unit > 0 && value < 10 ? 1 : 0;
  final number = NumberFormat.decimalPatternDigits(
    locale: locale,
    decimalDigits: digits,
  );
  return '${number.format(value)} ${units[unit]}';
}

/// Eine Zeile in einer der beiden Spalten.
class FileRow extends StatelessWidget {
  const new({
    required this.name,
    required this.isFolder,
    required this.size,
    required this.modified,
    required this.onTap,
    required this.trailing,
    this.isLink = false,
    this.leading,
    super.key,
  });

  final String name;
  final bool isFolder;
  final bool isLink;
  final int size;
  final DateTime? modified;
  final VoidCallback? onTap;
  final Widget? leading;
  final Widget trailing;

  static IconData _iconFor(String name) =>
      switch (name.toLowerCase().split('.').last) {
        'zip' ||
        'gz' ||
        'tar' ||
        'tgz' ||
        'xz' ||
        'bz2' ||
        '7z' ||
        'rar' => Icons.folder_zip_outlined,
        'png' ||
        'jpg' ||
        'jpeg' ||
        'gif' ||
        'webp' ||
        'svg' ||
        'ico' => Icons.image_outlined,
        'mp4' || 'mov' || 'mkv' || 'webm' => Icons.movie_outlined,
        'mp3' || 'wav' || 'm4a' || 'ogg' => Icons.audio_file_outlined,
        _ => Icons.description_outlined,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final colors = Theme.of(context).colorScheme;
    final details = [
      if (!isFolder) formatSize(size, locale),
      if (modified case final modified?)
        if (DateUtils.isSameDay(modified, DateTime.now()))
          l10n.today(DateFormat.Hm(locale).format(modified))
        else
          DateFormat.yMMMd(locale).format(modified),
    ].join(' · ');
    return ListTile(
      dense: true,
      contentPadding: const EdgeInsets.only(left: 12, right: 4),
      horizontalTitleGap: 8,
      leading: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ?leading,
          Icon(
            isLink
                ? Icons.link
                : isFolder
                ? Icons.folder_outlined
                : _iconFor(name),
            color: colors.primary,
          ),
        ],
      ),
      title: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(details, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: trailing,
      onTap: onTap,
    );
  }
}
