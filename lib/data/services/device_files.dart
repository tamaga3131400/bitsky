import 'dart:io';

import 'package:bitsky/domain/models/local_file.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter_file_dialog/flutter_file_dialog.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_files.g.dart';

/// Dateien auf diesem Gerät. Am Mac darf die App nur in „Downloads“ und in
/// Ordner, die der Mensch ausgewählt hat.
abstract interface class DeviceFiles {
  /// Der Ordner, mit dem die Spalte am Mac beginnt.
  String get downloads;

  /// `null`, wenn die Auswahl abgebrochen wurde.
  Future<String?> pickFolder(String current);

  /// Ordner zuerst, dann nach Namen, ohne versteckte Dateien.
  Future<List<LocalFile>> list(String folder);

  bool exists(String path);

  /// Pfade der ausgewählten Dateien.
  Future<List<String>> pickFiles();

  /// Ein leerer Ordner für Dateien, die gleich weitergereicht werden.
  Future<Directory> temporaryFolder();

  /// Fragt, wohin die Datei an [path] soll, und legt sie dort ab. Gibt `false`
  /// zurück, wenn die Auswahl abgebrochen wurde.
  Future<bool> saveAt(String path);
}

class SystemDeviceFiles implements DeviceFiles {
  const new();

  @override
  String get downloads {
    // In der Sandbox zeigt `HOME` auf den Ordner der App.
    final home = Platform.environment['HOME'] ?? '';
    return '${home.split('/Library/Containers/').first}/Downloads';
  }

  @override
  Future<String?> pickFolder(String current) =>
      getDirectoryPath(initialDirectory: current);

  @override
  Future<List<LocalFile>> list(String folder) async {
    final files = <LocalFile>[];
    await for (final entry in Directory(folder).list()) {
      // Auf einem Netzlaufwerk kann das dauern.
      // ignore: avoid_slow_async_io
      final stat = await entry.stat();
      final file = LocalFile(
        path: entry.path,
        isFolder: stat.type == FileSystemEntityType.directory,
        size: stat.size,
        modified: stat.modified,
      );
      final gone = stat.type == FileSystemEntityType.notFound;
      if (!gone && !file.name.startsWith('.')) files.add(file);
    }
    return files..sort(
      (a, b) => a.isFolder != b.isFolder
          ? (a.isFolder ? -1 : 1)
          : a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );
  }

  @override
  bool exists(String path) =>
      FileSystemEntity.typeSync(path, followLinks: false) !=
      FileSystemEntityType.notFound;

  @override
  Future<List<String>> pickFiles() async => [
    for (final file in await openFiles()) file.path,
  ];

  @override
  Future<Directory> temporaryFolder() async {
    final folder = await getTemporaryDirectory();
    // Am Mac gibt es ihn anfangs noch nicht.
    await folder.create(recursive: true);
    return await folder.createTemp('laden');
  }

  @override
  Future<bool> saveAt(String path) async {
    final name = path.substring(path.lastIndexOf('/') + 1);
    if (Platform.isMacOS) {
      final target = await getSaveLocation(suggestedName: name);
      if (target == null) return false;
      await File(path).copy(target.path);
      return true;
    }
    final saved = await FlutterFileDialog.saveFile(
      params: SaveFileDialogParams(sourceFilePath: path, fileName: name),
    );
    return saved != null;
  }
}

@Riverpod(keepAlive: true)
DeviceFiles deviceFiles(Ref ref) => const SystemDeviceFiles();
