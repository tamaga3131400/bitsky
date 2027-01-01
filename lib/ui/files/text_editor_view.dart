import 'dart:async';

import 'package:bitsky/data/services/remote_files.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/core/confirm_dialog.dart';
import 'package:bitsky/ui/files/files_pane.dart';
import 'package:bitsky/ui/files/files_view_model.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:re_editor/re_editor.dart';

/// Öffnet eine Textdatei zum Bearbeiten.
Future<void> showTextEditor(
  BuildContext context, {
  required int tabId,
  required OpenedText opened,
}) => Navigator.of(context).push(
  MaterialPageRoute<void>(
    fullscreenDialog: true,
    builder: (_) => TextEditorView(tabId: tabId, opened: opened),
  ),
);

class TextEditorView extends ConsumerStatefulWidget {
  const new({required this.tabId, required this.opened, super.key});

  final int tabId;
  final OpenedText opened;

  @override
  ConsumerState<TextEditorView> createState() => _TextEditorViewState();
}

class _TextEditorViewState extends ConsumerState<TextEditorView> {
  late OpenedText _opened = widget.opened;
  late final CodeLineEditingController _controller =
      CodeLineEditingController.fromText(
        _opened.text,
        // Sonst bekäme eine Datei aus Windows still andere Zeilenenden.
        CodeLineOptions(
          lineBreak: _opened.text.contains('\r\n')
              ? TextLineBreak.crlf
              : TextLineBreak.lf,
        ),
      )..addListener(_onChange);

  /// Der Text, wie ihn der Editor gleich nach dem Öffnen ausgibt.
  late String _clean = _controller.text;
  late final bool _mixedLineBreaks = _clean != _opened.text;
  bool _dirty = false;
  bool _saving = false;

  void _onChange() {
    final dirty = _controller.text != _clean;
    if (dirty != _dirty) setState(() => _dirty = dirty);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save({bool force = false}) async {
    if (_saving || !_dirty) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final text = _controller.text;
    setState(() => _saving = true);
    FileFailure? failure;
    try {
      _opened = await ref
          .read(filesViewModelProvider(widget.tabId).notifier)
          .saveText(_opened, text, force: force);
      _clean = text;
    } on FileException catch (e) {
      failure = e.failure;
    }
    if (!mounted) return;
    setState(() {
      _saving = false;
      _dirty = _controller.text != _clean;
    });
    if (failure == FileFailure.changed) {
      final overwrite = await confirmDialog(
        context,
        title: l10n.fileChanged,
        body: l10n.fileChangedBody,
        action: l10n.overwrite,
      );
      if (overwrite) await _save(force: true);
      return;
    }
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          failure == null ? l10n.saved : describeFileFailure(l10n, failure),
        ),
      ),
    );
  }

  Future<void> _close() async {
    final l10n = AppLocalizations.of(context);
    final navigator = Navigator.of(context);
    final discard =
        !_dirty ||
        await confirmDialog(
          context,
          title: l10n.discardTitle,
          body: l10n.discardBody,
          action: l10n.discard,
        );
    if (discard) navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_close());
      },
      child: CallbackShortcuts(
        bindings: {
          const SingleActivator(LogicalKeyboardKey.keyS, meta: true): _save,
        },
        child: Scaffold(
          appBar: AppBar(
            leading: IconButton(
              tooltip: l10n.close,
              icon: const Icon(Icons.close),
              onPressed: _close,
            ),
            title: Text(_opened.file.name),
            actions: [
              TextButton(
                onPressed: _dirty && !_saving ? _save : null,
                child: Text(l10n.save),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: SafeArea(
            top: false,
            child: Column(
              children: [
                if (_mixedLineBreaks)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: Text(
                      l10n.mixedLineBreaks,
                      style: TextStyle(color: colors.onSurfaceVariant),
                    ),
                  ),
                const Divider(),
                Expanded(
                  child: CodeEditor(
                    controller: _controller,
                    wordWrap: true,
                    // Eine Konfiguration soll nur enthalten, was man tippt.
                    autocompleteSymbols: false,
                    style: CodeEditorStyle(
                      fontFamily: 'Menlo',
                      fontFamilyFallback: const ['monospace'],
                      fontSize: 14,
                      fontHeight: 1.4,
                      textColor: colors.onSurface,
                      backgroundColor: colors.surface,
                      cursorColor: colors.primary,
                      cursorLineColor: colors.surfaceContainerLow,
                      selectionColor: colors.primary.withValues(alpha: 0.3),
                    ),
                    indicatorBuilder: (context, controller, chunks, notifier) =>
                        DefaultCodeLineNumber(
                          controller: controller,
                          notifier: notifier,
                          textStyle: TextStyle(
                            color: colors.onSurfaceVariant,
                            fontSize: 12,
                            height: 1.4,
                          ),
                        ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
