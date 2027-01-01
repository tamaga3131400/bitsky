import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:bitsky/data/importers/import_result.dart';
import 'package:file_selector/file_selector.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'import_files.g.dart';

/// Größer ist keine Konfiguration und kein Schlüssel.
const int _maxBytes = 1024 * 1024;

/// So groß darf sein, was jemand ausdrücklich auswählt, etwa ein Archiv.
const int _maxPicked = 20 * _maxBytes;

/// Was bei Windows-1252 an den Stellen 0x80 bis 0x9F steht.
const _windows = '€\u0081‚ƒ„…†‡ˆ‰Š‹Œ\u008dŽ\u008f\u0090‘’“”•–—˜™š›œ\u009džŸ';

/// Liest Text so, wie ihn Programme unter Windows, Mac und Linux schreiben.
String decodeText(Uint8List bytes) {
  if (bytes.length > 1) {
    final endian = switch ((bytes[0], bytes[1])) {
      (0xFF, 0xFE) => Endian.little,
      (0xFE, 0xFF) => Endian.big,
      _ => null,
    };
    if (endian != null) {
      final data = ByteData.sublistView(bytes);
      return String.fromCharCodes([
        for (var i = 2; i + 1 < bytes.length; i += 2) data.getUint16(i, endian),
      ]);
    }
  }
  try {
    return utf8.decode(bytes);
  } on FormatException {
    return String.fromCharCodes([
      for (final byte in bytes)
        if (byte >= 0x80 && byte < 0xA0)
          _windows.codeUnitAt(byte - 0x80)
        else
          byte,
    ]);
  }
}

/// Liest eine ausgewählte Datei. Xshell exportiert ein ZIP-Archiv, daraus
/// werden die Dateien darin.
ImportFiles readPicked(String name, Uint8List bytes) {
  final isZip = bytes.length > 3 && bytes[0] == 0x50 && bytes[1] == 0x4B;
  if (!isZip) return {name: decodeText(bytes)};
  try {
    return {
      for (final file in ZipDecoder().decodeBytes(bytes).files)
        if (file.isFile && file.size <= _maxBytes)
          file.name: decodeText(file.readBytes()!),
    };
  } on Object {
    // Ein beschädigtes Archiv ist wie eine unbekannte Datei.
    return {name: ''};
  }
}

/// Lässt den Menschen Dateien auswählen und liest sie. Etwas anderes als die
/// Auswahl darf die App am Mac nicht lesen.
abstract interface class ImportFilePicker {
  /// `null`, wenn die Auswahl abgebrochen wurde.
  Future<ImportFiles?> pick(ImportSource? source);

  Future<ImportFiles?> pickKeys();

  /// Eine einzelne Schlüsseldatei. Am Mac beginnt die Auswahl in `.ssh`.
  Future<ImportFiles?> pickKey();

  /// Liest die Datei an [path], `~` steht für das Benutzerverzeichnis. Ist es
  /// ein Ordner oder darf die App dort nicht lesen, öffnet sich die Auswahl.
  ///
  /// Wirft eine [FileSystemException], wenn es die Datei nicht gibt.
  Future<ImportFiles?> readKey(String path);
}

class SystemImportFilePicker implements ImportFilePicker {
  const new();

  static final bool _desktop =
      Platform.isMacOS || Platform.isWindows || Platform.isLinux;

  @override
  Future<ImportFiles?> pick(ImportSource? source) => switch (source) {
    ImportSource.tabby => _pickFiles(
      _home('Library/Application Support/tabby'),
    ),
    ImportSource.openSsh when _desktop => _pickFolder(_home('.ssh')),
    ImportSource.termius when _desktop => _pickFolder(_home('termius-export')),
    ImportSource.fileZilla => _pickFiles(_home('.config/filezilla')),
    _ => _pickFiles(null),
  };

  @override
  Future<ImportFiles?> pickKeys() =>
      _desktop ? _pickFolder(_home('.ssh')) : _pickFiles(null);

  @override
  Future<ImportFiles?> pickKey() => _pickFiles(_home('.ssh'));

  @override
  Future<ImportFiles?> readKey(String path) async {
    final full = path.startsWith('~/')
        ? _home(path.substring(2)) ?? path
        : path;
    if (FileSystemEntity.isDirectorySync(full)) return await _pickFiles(full);
    final file = File(full);
    try {
      if (await file.length() > _maxBytes) {
        return {file.uri.pathSegments.last: ''};
      }
      return {file.uri.pathSegments.last: decodeText(await file.readAsBytes())};
    } on PathAccessException {
      return await _pickFiles(file.parent.path);
    }
  }

  /// In der Sandbox zeigt `HOME` auf den Ordner der App, nicht auf das
  /// Benutzerverzeichnis.
  static String? _home(String path) {
    final home = Platform.environment['HOME'];
    if (!Platform.isMacOS || home == null) return null;
    return '${home.split('/Library/Containers/').first}/$path';
  }

  static Future<ImportFiles?> _pickFiles(String? initialDirectory) async {
    final files = await openFiles(initialDirectory: initialDirectory);
    if (files.isEmpty) return null;
    return {
      for (final file in files)
        if (await file.length() <= _maxPicked)
          ...readPicked(file.name, await file.readAsBytes()),
    };
  }

  static Future<ImportFiles?> _pickFolder(String? initialDirectory) async {
    final path = await getDirectoryPath(initialDirectory: initialDirectory);
    if (path == null) return null;
    return await readFolder(Directory(path));
  }

  /// Liest den Ordner und seine direkten Unterordner, etwa `config.d`.
  static Future<ImportFiles> readFolder(
    Directory folder, {
    String prefix = '',
  }) async {
    final files = <String, String>{};
    await for (final entry in folder.list()) {
      final name =
          '$prefix${entry.uri.pathSegments.lastWhere((s) => s.isNotEmpty)}';
      try {
        if (entry is File && await entry.length() <= _maxBytes) {
          files[name] = decodeText(await entry.readAsBytes());
        } else if (entry is Directory && prefix.isEmpty) {
          files.addAll(await readFolder(entry, prefix: '$name/'));
        }
      } on FileSystemException {
        // Zum Beispiel eine Verknüpfung nach außerhalb der Auswahl.
      }
    }
    return files;
  }
}

@Riverpod(keepAlive: true)
ImportFilePicker importFilePicker(Ref ref) => const SystemImportFilePicker();
