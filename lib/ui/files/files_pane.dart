import 'dart:async';

import 'package:bitsky/data/services/device_files.dart';
import 'package:bitsky/data/services/remote_files.dart';
import 'package:bitsky/domain/models/local_file.dart';
import 'package:bitsky/domain/models/remote_file.dart';
import 'package:bitsky/l10n/app_localizations.dart';
import 'package:bitsky/ui/core/confirm_dialog.dart';
import 'package:bitsky/ui/core/empty_hint.dart';
import 'package:bitsky/ui/core/split_view.dart';
import 'package:bitsky/ui/files/file_row.dart';
import 'package:bitsky/ui/files/files_view_model.dart';
import 'package:bitsky/ui/files/local_files_view_model.dart';
import 'package:bitsky/ui/files/name_dialog.dart';
import 'package:bitsky/ui/files/path_bar.dart';
import 'package:bitsky/ui/files/text_editor_view.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Was bei Dateien schiefgehen kann, in Worten.
String describeFileFailure(AppLocalizations l10n, FileFailure failure) =>
    switch (failure) {
      FileFailure.notFound => l10n.fileNotFound,
      FileFailure.denied => l10n.fileDenied,
      FileFailure.exists => l10n.fileExists,
      FileFailure.changed => l10n.fileChanged,
      FileFailure.notText => l10n.fileNotText,
      FileFailure.unsupported => l10n.fileUnsupported,
      FileFailure.lost => l10n.fileLost,
      FileFailure.cancelled || FileFailure.other => l10n.fileOther,
    };

/// Dateien des Servers. Am Mac steht links daneben ein Ordner dieses Macs, am
/// Handy gibt es nur die Liste.
class FilesPane extends ConsumerWidget {
  const new({required this.tabId, required this.serverName, super.key});

  final int tabId;
  final String serverName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transfers = ref.watch(
      filesViewModelProvider(tabId).select((state) => state.transfers),
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final twoColumns =
            defaultTargetPlatform == TargetPlatform.macOS &&
            constraints.maxWidth >= 600;
        final remote = _RemoteColumn(
          tabId: tabId,
          title: twoColumns ? serverName : null,
          twoColumns: twoColumns,
        );
        return Column(
          children: [
            Expanded(
              child: twoColumns
                  ? SplitView(
                      split: PaneSplit.files,
                      first: _LocalColumn(tabId: tabId),
                      second: remote,
                    )
                  : remote,
            ),
            if (transfers.isNotEmpty)
              _TransferBar(tabId: tabId, transfers: transfers),
          ],
        );
      },
    );
  }
}

/// Fragt nach, wenn es am Ziel schon etwas mit diesem Namen gibt.
Future<bool> _mayReplace(
  BuildContext context, {
  required bool exists,
  required String name,
  required bool isFolder,
}) async {
  if (!exists) return true;
  final l10n = AppLocalizations.of(context);
  return await confirmDialog(
    context,
    title: l10n.replaceTitle(name),
    body: isFolder ? l10n.replaceFolderBody : l10n.replaceFileBody,
    action: l10n.replace,
  );
}

class _LocalColumn extends ConsumerWidget {
  const new({required this.tabId});

  final int tabId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(localFilesViewModelProvider);
    final viewModel = ref.read(localFilesViewModelProvider.notifier);
    final remote = ref.read(filesViewModelProvider(tabId).notifier);

    Future<void> upload(LocalFile file) async {
      final replaces = remote.has(file.name);
      final confirmed = await _mayReplace(
        context,
        exists: replaces,
        name: file.name,
        isFolder: file.isFolder,
      );
      if (confirmed) remote.upload(file.path, overwrite: replaces);
    }

    Future<void> download(RemoteFile file) async {
      final confirmed = await _mayReplace(
        context,
        exists: viewModel.has(file.name),
        name: file.name,
        isFolder: file.isFolder,
      );
      if (confirmed) remote.download(file, state.folder);
    }

    return _DropColumn<RemoteFile>(
      onDrop: download,
      child: Column(
        children: [
          PathBar(
            icon: Icons.laptop_mac,
            title: l10n.thisMac,
            root: state.root,
            rootLabel: state.root.split('/').last,
            path: state.folder,
            onOpen: viewModel.open,
            actions: [
              IconButton(
                tooltip: l10n.chooseFolder,
                icon: const Icon(Icons.folder_open_outlined, size: 20),
                onPressed: viewModel.pick,
              ),
              IconButton(
                tooltip: l10n.refresh,
                icon: const Icon(Icons.refresh, size: 20),
                onPressed: viewModel.refresh,
              ),
            ],
          ),
          const Divider(),
          Expanded(
            child: state.failed
                ? EmptyHint(
                    icon: Icons.folder_off_outlined,
                    title: l10n.localFolderFailed,
                    action: FilledButton(
                      onPressed: viewModel.pick,
                      child: Text(l10n.chooseFolder),
                    ),
                  )
                : state.entries.isEmpty
                ? EmptyHint(
                    icon: Icons.folder_outlined,
                    title: l10n.emptyFolder,
                  )
                : ListView.builder(
                    itemCount: state.entries.length,
                    itemBuilder: (context, index) {
                      final file = state.entries[index];
                      return _Draggable(
                        data: file,
                        name: file.name,
                        child: FileRow(
                          name: file.name,
                          isFolder: file.isFolder,
                          size: file.size,
                          modified: file.modified,
                          onTap: file.isFolder
                              ? () => viewModel.open(file.path)
                              : null,
                          trailing: IconButton(
                            tooltip: l10n.uploadFile(file.name),
                            icon: const Icon(Icons.arrow_forward, size: 20),
                            onPressed: () => upload(file),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _RemoteColumn extends ConsumerWidget {
  const new({
    required this.tabId,
    required this.title,
    required this.twoColumns,
  });

  final int tabId;
  final String? title;
  final bool twoColumns;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(filesViewModelProvider(tabId));
    final viewModel = ref.read(filesViewModelProvider(tabId).notifier);
    final messenger = ScaffoldMessenger.of(context);

    Future<void> attempt(Future<void> Function() action) async {
      try {
        await action();
      } on FileException catch (e) {
        messenger.showSnackBar(
          SnackBar(content: Text(describeFileFailure(l10n, e.failure))),
        );
      }
    }

    Future<void> upload(String path, {required bool isFolder}) async {
      final name = path.substring(path.lastIndexOf('/') + 1);
      final replaces = viewModel.has(name);
      final confirmed = await _mayReplace(
        context,
        exists: replaces,
        name: name,
        isFolder: isFolder,
      );
      if (confirmed) viewModel.upload(path, overwrite: replaces);
    }

    Future<void> pickUploads() async {
      for (final path in await ref.read(deviceFilesProvider).pickFiles()) {
        if (!context.mounted) return;
        await upload(path, isFolder: false);
      }
    }

    Future<void> createFolder() async {
      final name = await showNameDialog(
        context,
        title: l10n.newFolder,
        action: l10n.create,
      );
      if (name != null) await attempt(() => viewModel.createFolder(name));
    }

    Future<void> rename(RemoteFile file) async {
      final name = await showNameDialog(
        context,
        title: l10n.rename,
        action: l10n.rename,
        name: file.name,
      );
      if (name != null) await attempt(() => viewModel.rename(file, name));
    }

    Future<void> delete(RemoteFile file) async {
      final confirmed = await confirmDialog(
        context,
        title: l10n.deleteFileTitle(file.name),
        body: file.isFolder && !file.isLink
            ? l10n.deleteFolderBody
            : l10n.deleteFileBody,
        action: l10n.delete,
      );
      if (confirmed) await attempt(() => viewModel.delete(file));
    }

    Future<void> download(RemoteFile file) async {
      if (!twoColumns) return viewModel.downloadAndSave(file);
      final confirmed = await _mayReplace(
        context,
        exists: ref.read(localFilesViewModelProvider.notifier).has(file.name),
        name: file.name,
        isFolder: file.isFolder,
      );
      if (!confirmed) return;
      viewModel.download(file, ref.read(localFilesViewModelProvider).folder);
    }

    Future<void> openFile(RemoteFile file) => attempt(() async {
      final opened = await viewModel.openText(file);
      if (!context.mounted) return;
      await showTextEditor(context, tabId: tabId, opened: opened);
    });

    final Widget body;
    if (state.failure case final failure?) {
      body = EmptyHint(
        icon: Icons.folder_off_outlined,
        title: describeFileFailure(l10n, failure),
        action: FilledButton(
          onPressed: viewModel.refresh,
          child: Text(l10n.tryAgain),
        ),
      );
    } else if (state.folder == null) {
      body = const Center(child: CircularProgressIndicator());
    } else if (state.entries.isEmpty) {
      body = EmptyHint(icon: Icons.folder_outlined, title: l10n.emptyFolder);
    } else {
      body = ListView.builder(
        // Ein anderer Ordner beginnt wieder oben.
        key: PageStorageKey(state.folder),
        itemCount: state.entries.length,
        itemBuilder: (context, index) {
          final file = state.entries[index];
          final menu = MenuAnchor(
            menuChildren: [
              if (!file.isFolder)
                MenuItemButton(
                  leadingIcon: const Icon(Icons.edit_note),
                  onPressed: () => openFile(file),
                  child: Text(l10n.editText),
                ),
              // Am Handy lassen sich nur einzelne Dateien ablegen.
              if (twoColumns || !file.isFolder)
                MenuItemButton(
                  leadingIcon: const Icon(Icons.download_outlined),
                  onPressed: () => download(file),
                  child: Text(l10n.download),
                ),
              MenuItemButton(
                leadingIcon: const Icon(Icons.drive_file_rename_outline),
                onPressed: () => rename(file),
                child: Text(l10n.rename),
              ),
              MenuItemButton(
                leadingIcon: const Icon(Icons.delete_outline),
                onPressed: () => delete(file),
                child: Text(l10n.delete),
              ),
            ],
            builder: (context, menu, _) => IconButton(
              tooltip: l10n.moreFor(file.name),
              icon: const Icon(Icons.more_horiz, size: 20),
              onPressed: () => menu.isOpen ? menu.close() : menu.open(),
            ),
          );
          final row = FileRow(
            name: file.name,
            isFolder: file.isFolder,
            isLink: file.isLink,
            size: file.size,
            modified: file.modified,
            onTap: () => file.isFolder
                ? attempt(() => viewModel.open(file.path))
                : openFile(file),
            leading: twoColumns
                ? IconButton(
                    tooltip: l10n.downloadFile(file.name),
                    icon: const Icon(Icons.arrow_back, size: 20),
                    onPressed: () => download(file),
                  )
                : null,
            trailing: menu,
          );
          return twoColumns
              ? _Draggable(data: file, name: file.name, child: row)
              : row;
        },
      );
    }

    return _DropColumn<LocalFile>(
      onDrop: (file) => upload(file.path, isFolder: file.isFolder),
      child: Column(
        children: [
          PathBar(
            icon: twoColumns ? Icons.dns_outlined : null,
            title: title,
            root: '/',
            rootLabel: '/',
            path: state.folder ?? '/',
            onOpen: (path) => attempt(() => viewModel.open(path)),
            actions: [
              IconButton(
                tooltip: l10n.homeFolder,
                icon: const Icon(Icons.home_outlined, size: 20),
                onPressed: () => attempt(() => viewModel.open(null)),
              ),
              if (state.folder != null) ...[
                if (!twoColumns)
                  IconButton(
                    tooltip: l10n.upload,
                    icon: const Icon(Icons.upload_outlined, size: 20),
                    onPressed: pickUploads,
                  ),
                IconButton(
                  tooltip: l10n.newFolder,
                  icon: const Icon(Icons.create_new_folder_outlined, size: 20),
                  onPressed: createFolder,
                ),
              ],
              IconButton(
                tooltip: l10n.refresh,
                icon: const Icon(Icons.refresh, size: 20),
                onPressed: () => attempt(() => viewModel.open(state.folder)),
              ),
            ],
          ),
          SizedBox(
            height: 2,
            child: state.loading && state.folder != null
                ? const LinearProgressIndicator()
                : const Divider(),
          ),
          Expanded(
            child: twoColumns
                ? body
                : RefreshIndicator(onRefresh: viewModel.refresh, child: body),
          ),
        ],
      ),
    );
  }
}

/// Mit der Maus in die andere Spalte ziehen.
class _Draggable<T extends Object> extends StatelessWidget {
  const new({required this.data, required this.name, required this.child});

  final T data;
  final String name;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Draggable<T>(
      data: data,
      dragAnchorStrategy: pointerDragAnchorStrategy,
      feedback: Material(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Text(name, style: TextStyle(color: colors.onPrimaryContainer)),
        ),
      ),
      child: child,
    );
  }
}

/// Nimmt Dateien aus der anderen Spalte an.
class _DropColumn<T extends Object> extends StatelessWidget {
  const new({required this.onDrop, required this.child});

  final ValueChanged<T> onDrop;
  final Widget child;

  @override
  Widget build(BuildContext context) => DragTarget<T>(
    onAcceptWithDetails: (details) => onDrop(details.data),
    builder: (context, candidates, _) => DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        border: candidates.isEmpty
            ? null
            : Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 2,
              ),
      ),
      child: child,
    ),
  );
}

class _TransferBar extends ConsumerWidget {
  const new({required this.tabId, required this.transfers});

  final int tabId;
  final List<Transfer> transfers;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final viewModel = ref.read(filesViewModelProvider(tabId).notifier);
    // Gescheiterte bleiben stehen, bis man sie wegklickt. Von den anderen
    // läuft immer nur die erste.
    final failed = transfers.where((t) => t.failure != null).toList();
    final waiting = transfers.where((t) => t.failure == null).toList();
    final shown = [...failed.take(3), ...waiting.take(1)];
    return Material(
      color: colors.surfaceContainer,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final transfer in shown)
              ListTile(
                dense: true,
                leading: Icon(
                  transfer.failure != null
                      ? Icons.error_outline
                      : transfer.isUpload
                      ? Icons.upload_outlined
                      : Icons.download_outlined,
                  color: transfer.failure != null
                      ? colors.error
                      : colors.primary,
                ),
                title: Text(
                  transfer.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: switch (transfer.failure) {
                  final failure? => Text(
                    describeFileFailure(l10n, failure),
                    style: TextStyle(color: colors.error),
                  ),
                  null => Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: LinearProgressIndicator(value: transfer.progress),
                  ),
                },
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (transfer.failure == null)
                      Text(
                        [
                          if (transfer.progress case final progress?)
                            '${(progress * 100).floor()} %',
                          if (waiting.length > 1)
                            l10n.transfersWaiting(waiting.length - 1),
                        ].join(' · '),
                      ),
                    IconButton(
                      tooltip: transfer.failure == null
                          ? l10n.cancel
                          : l10n.dismiss,
                      icon: const Icon(Icons.close, size: 20),
                      onPressed: () => viewModel.dismiss(transfer.id),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
