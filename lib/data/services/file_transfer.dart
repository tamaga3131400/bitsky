import 'dart:io';

import 'package:bitsky/data/services/remote_files.dart';
import 'package:bitsky/domain/models/remote_file.dart';

/// Überträgt Dateien und ganze Ordner. Ordner werden zusammengeführt, und was
/// nur am Ziel liegt, bleibt dort. [onTotal] nennt vorher die Größe.
///
/// Verknüpfungen in Ordnern bleiben aus, sie könnten im Kreis führen.
Future<void> uploadTree(
  RemoteFiles remote,
  String source,
  String target,
  TransferControl control, {
  required bool overwrite,
  required void Function(int total) onTotal,
}) async {
  if (!FileSystemEntity.isDirectorySync(source)) {
    final file = File(source);
    onTotal(await _sizeOf(file));
    await remote.upload(file, target, control, overwrite: overwrite);
    return;
  }
  final folders = <String>[];
  final files = <(File, String, int)>[];
  try {
    await for (final entry in Directory(
      source,
    ).list(recursive: true, followLinks: false)) {
      final path = '$target${entry.path.substring(source.length)}';
      if (entry is Directory) folders.add(path);
      if (entry is File) files.add((entry, path, await entry.length()));
    }
  } on FileSystemException catch (e) {
    throw FileException(FileFailure.other, e.message);
  }
  onTotal(files.fold(0, (sum, file) => sum + file.$3));

  // Sortiert steht ein Ordner immer vor seinem Inhalt.
  for (final folder in [target, ...folders..sort()]) {
    control.check();
    try {
      await remote.createFolder(folder);
    } on FileException catch (e) {
      if (e.failure != FileFailure.exists || !overwrite) rethrow;
    }
  }
  var done = 0;
  for (final (file, path, size) in files) {
    control
      ..check()
      ..startFile(done);
    await remote.upload(file, path, control, overwrite: overwrite);
    done += size;
  }
}

Future<void> downloadTree(
  RemoteFiles remote,
  RemoteFile source,
  String target,
  TransferControl control, {
  required void Function(int total) onTotal,
}) async {
  if (!source.isFolder) {
    onTotal(source.size);
    await remote.download(source.path, File(target), control);
    return;
  }
  final folders = [target];
  final files = <(RemoteFile, String)>[];
  Future<void> walk(String folder, String localFolder) async {
    for (final entry in await remote.list(folder)) {
      control.check();
      final path = '$localFolder/${entry.name}';
      if (entry.isLink) continue;
      if (entry.isFolder) {
        folders.add(path);
        await walk(entry.path, path);
      } else {
        files.add((entry, path));
      }
    }
  }

  await walk(source.path, target);
  onTotal(files.fold(0, (sum, file) => sum + file.$1.size));
  try {
    for (final folder in folders) {
      await Directory(folder).create();
    }
  } on FileSystemException catch (e) {
    throw FileException(FileFailure.other, e.message);
  }
  var done = 0;
  for (final (file, path) in files) {
    control
      ..check()
      ..startFile(done);
    await remote.download(file.path, File(path), control);
    done += file.size;
  }
}

Future<int> _sizeOf(File file) async {
  try {
    return await file.length();
  } on FileSystemException catch (e) {
    throw FileException(FileFailure.other, e.message);
  }
}
