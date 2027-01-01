import 'dart:async';

import 'package:bitsky/ui/settings/settings_view_model.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Die verstellbaren Grenzen der App. Der Name steht so in den Einstellungen.
enum PaneSplit {
  sidebar(share: 0.19, minFirst: 200, minSecond: 460),
  commands(share: 0.7, minFirst: 320, minSecond: 300),
  files(share: 0.5, minFirst: 260, minSecond: 260);

  new({required this.share, required this.minFirst, required this.minSecond});

  /// Anteil der linken Seite, solange niemand die Grenze verschoben hat.
  final double share;
  final double minFirst;
  final double minSecond;

  double get minWidth => minFirst + minSecond;
}

/// Zwei Bereiche nebeneinander mit einer Grenze zum Ziehen. Gemerkt wird der
/// Anteil, deshalb wachsen beide Seiten mit dem Fenster. Ein Doppelklick auf
/// die Grenze stellt den Anfang wieder her.
class SplitView extends ConsumerStatefulWidget {
  const new({
    required this.split,
    required this.first,
    required this.second,
    super.key,
  });

  final PaneSplit split;
  final Widget first;

  /// Mit `null` hat [first] den ganzen Platz und behält seinen Zustand.
  final Widget? second;

  @override
  ConsumerState<SplitView> createState() => _SplitViewState();
}

class _SplitViewState extends ConsumerState<SplitView> {
  /// Der Anteil beim Ziehen, gespeichert wird erst beim Loslassen.
  double? _dragged;
  bool _hovered = false;

  Future<void> _save(double? share) async {
    await ref
        .read(settingsViewModelProvider.notifier)
        .setSplit(widget.split.name, share);
    if (mounted) setState(() => _dragged = null);
  }

  @override
  Widget build(BuildContext context) {
    final PaneSplit(:name, :minFirst, :minSecond, share: initial) =
        widget.split;
    final saved = ref.watch(
      settingsViewModelProvider.select((settings) => settings.splits[name]),
    );
    final colors = Theme.of(context).colorScheme;
    // Ein Finger braucht mehr Platz als ein Mauszeiger.
    final grip = defaultTargetPlatform == TargetPlatform.macOS ? 9.0 : 24.0;
    return LayoutBuilder(
      builder: (context, constraints) {
        final total = constraints.maxWidth;
        final second = widget.second;
        final largest = total - minSecond;
        double clamp(double width) =>
            largest < minFirst ? total / 2 : width.clamp(minFirst, largest);
        final width = second == null
            ? total
            : clamp((_dragged ?? saved ?? initial) * total);
        final active = _hovered || _dragged != null;
        return Stack(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(width: width, child: widget.first),
                if (second != null) ...[
                  const VerticalDivider(width: 1),
                  Expanded(child: second),
                ],
              ],
            ),
            if (second != null)
              Positioned(
                left: width - grip / 2,
                top: 0,
                bottom: 0,
                width: grip,
                child: MouseRegion(
                  cursor: SystemMouseCursors.resizeColumn,
                  onEnter: (_) => setState(() => _hovered = true),
                  onExit: (_) => setState(() => _hovered = false),
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onHorizontalDragUpdate: (details) {
                      final box = this.context.findRenderObject()! as RenderBox;
                      final x = box.globalToLocal(details.globalPosition).dx;
                      setState(() => _dragged = clamp(x) / total);
                    },
                    onHorizontalDragEnd: (_) => unawaited(_save(_dragged)),
                    onDoubleTap: () => unawaited(_save(null)),
                    child: Center(
                      child: SizedBox(
                        width: 3,
                        height: double.infinity,
                        child: ColoredBox(
                          color: active ? colors.primary : Colors.transparent,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
