import 'package:material_ui/material_ui.dart';

/// Der Weg zum gezeigten Ordner. Jeder Teil lässt sich antippen.
class PathBar extends StatelessWidget {
  const new({
    required this.root,
    required this.rootLabel,
    required this.path,
    required this.onOpen,
    required this.actions,
    this.icon,
    this.title,
    super.key,
  });

  /// Weiter nach oben geht es nicht.
  final String root;
  final String rootLabel;
  final String path;
  final ValueChanged<String> onOpen;
  final List<Widget> actions;
  final IconData? icon;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final base = root == '/' ? '' : root;
    final parts = path
        .substring(base.length)
        .split('/')
        .where((part) => part.isNotEmpty)
        .toList();
    Widget segment(String label, String target, {required bool isLast}) =>
        TextButton(
          style: TextButton.styleFrom(
            minimumSize: const Size(28, 32),
            padding: const EdgeInsets.symmetric(horizontal: 6),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            foregroundColor: isLast
                ? theme.colorScheme.onSurface
                : theme.colorScheme.onSurfaceVariant,
          ),
          onPressed: () => onOpen(target),
          child: Text(label),
        );

    return Padding(
      padding: const EdgeInsets.only(left: 8, right: 4),
      child: Row(
        children: [
          if (icon != null) ...[
            const SizedBox(width: 4),
            Icon(icon, size: 18, color: theme.colorScheme.primary),
            const SizedBox(width: 6),
          ],
          if (title case final title?)
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 160),
              child: Text(
                title,
                style: theme.textTheme.titleSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                // Bei einem langen Weg zählt das Ende.
                reverse: true,
                child: Row(
                  children: [
                    segment(rootLabel, root, isLast: parts.isEmpty),
                    for (final (index, part) in parts.indexed) ...[
                      Icon(
                        Icons.chevron_right,
                        size: 16,
                        color: theme.colorScheme.outline,
                      ),
                      segment(
                        part,
                        '$base/${parts.take(index + 1).join('/')}',
                        isLast: index == parts.length - 1,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          ...actions,
        ],
      ),
    );
  }
}
