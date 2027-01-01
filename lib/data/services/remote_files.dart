import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:bitsky/domain/models/remote_file.dart';
import 'package:bitsky/domain/new_id.dart';
import 'package:dartssh2/dartssh2.dart';

enum FileFailure {
  notFound,
  denied,

  /// Unter diesem Namen gibt es schon etwas.
  exists,

  /// Jemand anders hat die Datei inzwischen geändert.
  changed,

  /// Keine Textdatei, oder zu groß zum Bearbeiten.
  notText,

  /// Der Server bietet kein SFTP an.
  unsupported,

  /// Die Verbindung ist weg.
  lost,
  cancelled,
  other,
}

class FileException implements Exception {
  const new(this.failure, [this.detail = '']);

  final FileFailure failure;
  final String detail;

  @override
  String toString() => 'FileException(${failure.name}: $detail)';
}

/// Läuft gerade ein Hoch- oder Herunterladen, bricht [cancel] es ab.
class TransferControl {
  new({this.onProgress});

  /// Übertragene Bytes seit dem Anfang.
  final void Function(int bytes)? onProgress;
  bool _cancelled = false;
  int _before = 0;

  void cancel() => _cancelled = true;

  /// Die nächste Datei beginnt, davor sind [before] Bytes übertragen.
  // Eine Zuweisung läse sich hier wie ein Fortschritt.
  // ignore: use_setters_to_change_properties
  void startFile(int before) => _before = before;

  void report(int bytes) {
    check();
    onProgress?.call(_before + bytes);
  }

  void check() {
    if (_cancelled) throw const FileException(FileFailure.cancelled);
  }
}

/// Die Dateien eines Servers. Alles wirft [FileException].
abstract interface class RemoteFiles {
  /// Der Ordner, in dem die Anmeldung landet.
  Future<String> home();

  /// Ordner zuerst, dann nach Namen.
  Future<List<RemoteFile>> list(String folder);

  /// Größe, Rechte und Änderungszeit von [path].
  Future<RemoteFile> describe(String path);

  Future<void> createFolder(String path);

  /// Überschreibt nie etwas.
  Future<void> rename(String from, String to);

  /// Löscht Ordner mit Inhalt. Einer Verknüpfung folgt es nicht, es löscht nur
  /// sie selbst.
  Future<void> delete(RemoteFile file);

  /// Lädt nach [target]. Bei einem Abbruch bleibt keine halbe Datei zurück.
  Future<void> download(String path, File target, TransferControl control);

  /// Lädt [source] nach [path]. Ohne [overwrite] scheitert es, wenn es dort
  /// schon etwas gibt.
  Future<void> upload(
    File source,
    String path,
    TransferControl control, {
    bool overwrite,
  });

  Future<String> readText(String path);

  /// Schreibt in die vorhandene Datei, damit Rechte und Besitzer bleiben.
  Future<void> writeText(String path, String text);

  /// `null`, wenn es die Datei nicht gibt.
  Future<Uint8List?> readBytes(String path);

  /// Ersetzt die Datei in einem Schritt. Bricht es vorher ab, bleibt die alte
  /// ganz. Nur der eigene Benutzer darf sie lesen.
  Future<void> replaceFile(String path, Uint8List bytes);

  Future<void> close();
}

class SftpRemoteFiles implements RemoteFiles {
  const new(this._sftp, {this.onClose});

  final SftpClient _sftp;

  /// Beendet auch die Verbindung, wenn sie nur für die Dateien da ist.
  final Future<void> Function()? onClose;

  /// Größere Dateien gehören in ein richtiges Programm.
  static const int maxTextSize = 1024 * 1024;

  @override
  Future<String> home() => _guard(() => _sftp.absolute('.'));

  @override
  Future<List<RemoteFile>> list(String folder) => _guard(() async {
    final files = <RemoteFile>[];
    for (final entry in await _sftp.listdir(folder)) {
      if (entry.filename == '.' || entry.filename == '..') continue;
      // Ein bösartiger Server könnte so beim Herunterladen eines Ordners
      // außerhalb des Ziels schreiben.
      if (entry.filename.contains('/')) continue;
      files.add(
        await _describe(joinRemote(folder, entry.filename), entry.attr),
      );
    }
    return files..sort(_compare);
  });

  @override
  Future<RemoteFile> describe(String path) => _guard(
    () async =>
        await _describe(path, await _sftp.stat(path, followLink: false)),
  );

  Future<RemoteFile> _describe(String path, SftpFileAttrs attrs) async {
    var target = attrs;
    if (attrs.isSymbolicLink) {
      try {
        target = await _sftp.stat(path);
      } on SftpStatusError {
        // Führt ins Leere oder in einen gesperrten Ordner.
      }
    }
    return RemoteFile(
      path: path,
      isFolder: target.isDirectory,
      isLink: attrs.isSymbolicLink,
      size: target.size ?? 0,
      modified: switch (target.modifyTime) {
        final seconds? => DateTime.fromMillisecondsSinceEpoch(seconds * 1000),
        null => null,
      },
      mode: switch (target.mode) {
        final mode? => mode.value & 0xFFF,
        null => null,
      },
    );
  }

  static int _compare(RemoteFile a, RemoteFile b) {
    if (a.isFolder != b.isFolder) return a.isFolder ? -1 : 1;
    final byName = a.name.toLowerCase().compareTo(b.name.toLowerCase());
    return byName != 0 ? byName : a.name.compareTo(b.name);
  }

  @override
  Future<void> createFolder(String path) => _guard(() async {
    await _mustBeFree(path);
    try {
      await _sftp.mkdir(path);
    } on SftpStatusError {
      // Ein anderes Gerät kann ihn gerade eben angelegt haben. Der Server
      // meldet dann nur, dass es nicht ging.
      await _mustBeFree(path);
      rethrow;
    }
  });

  @override
  Future<void> rename(String from, String to) => _guard(() async {
    // Das Umbenennen selbst würde eine vorhandene Datei ersetzen.
    await _mustBeFree(to);
    await _sftp.rename(from, to);
  });

  @override
  Future<void> delete(RemoteFile file) => _guard(() => _delete(file));

  Future<void> _delete(RemoteFile file) async {
    if (file.isLink || !file.isFolder) {
      await _sftp.remove(file.path);
      return;
    }
    for (final child in await list(file.path)) {
      await _delete(child);
    }
    await _sftp.rmdir(file.path);
  }

  @override
  Future<void> download(String path, File target, TransferControl control) =>
      _guard(() async {
        final part = File('${target.path}.part');
        final remote = await _sftp.open(path);
        try {
          final local = await part.open(mode: FileMode.write);
          try {
            var done = 0;
            await for (final chunk in remote.read()) {
              await local.writeFrom(chunk);
              control.report(done += chunk.length);
            }
          } finally {
            await local.close();
          }
          await part.rename(target.path);
        } on Object {
          if (part.existsSync()) await part.delete();
          rethrow;
        } finally {
          await _closeQuietly(remote);
        }
      });

  @override
  Future<void> upload(
    File source,
    String path,
    TransferControl control, {
    bool overwrite = false,
  }) => _guard(() async {
    final exists = await _exists(path);
    if (exists && !overwrite) throw const FileException(FileFailure.exists);
    final remote = await _sftp.open(
      path,
      mode: exists
          ? SftpFileOpenMode.write
          : SftpFileOpenMode.write |
                SftpFileOpenMode.create |
                SftpFileOpenMode.exclusive,
    );
    try {
      await remote
          .write(
            source.openRead().map((chunk) {
              control.check();
              return Uint8List.fromList(chunk);
            }),
            onProgress: control.report,
          )
          .done;
      if (exists) await _cutAt(remote, await source.length());
      await _closeQuietly(remote);
    } on Object {
      await _closeQuietly(remote);
      if (!exists) await _removeQuietly(path);
      rethrow;
    }
  });

  @override
  Future<String> readText(String path) => _guard(() async {
    final remote = await _sftp.open(path);
    try {
      final bytes = await remote.readBytes(length: maxTextSize + 1);
      if (bytes.length > maxTextSize || bytes.contains(0)) {
        throw const FileException(FileFailure.notText);
      }
      return utf8.decode(bytes);
    } on FormatException {
      // Beim Sichern gingen sonst Zeichen verloren.
      throw const FileException(FileFailure.notText);
    } finally {
      await _closeQuietly(remote);
    }
  });

  @override
  Future<void> writeText(String path, String text) => _guard(() async {
    final bytes = utf8.encode(text);
    final remote = await _sftp.open(
      path,
      mode: SftpFileOpenMode.write | SftpFileOpenMode.create,
    );
    try {
      await remote.writeBytes(bytes);
      await _cutAt(remote, bytes.length);
    } finally {
      await _closeQuietly(remote);
    }
  });

  /// Mehr liest die App nie auf einmal in den Speicher.
  static const int _maxBytes = 20 * 1024 * 1024;

  @override
  Future<Uint8List?> readBytes(String path) => _guard(() async {
    if (!await _exists(path)) return null;
    final remote = await _sftp.open(path);
    try {
      final bytes = await remote.readBytes(length: _maxBytes + 1);
      if (bytes.length > _maxBytes) {
        throw const FileException(FileFailure.other, 'zu groß');
      }
      return bytes;
    } finally {
      await _closeQuietly(remote);
    }
  });

  @override
  Future<void> replaceFile(String path, Uint8List bytes) => _guard(() async {
    final part = '$path.${newId().substring(0, 8)}.neu';
    var complete = false;
    try {
      final remote = await _sftp.open(
        part,
        mode:
            SftpFileOpenMode.write |
            SftpFileOpenMode.create |
            SftpFileOpenMode.exclusive,
      );
      try {
        // Vor dem Schreiben, damit nie jemand mitlesen kann.
        await remote.setStat(SftpFileAttrs(mode: _ownerOnly));
        await remote.writeBytes(bytes);
      } finally {
        await _closeQuietly(remote);
      }
      try {
        await _sftp.rename(part, path);
      } on SftpStatusError {
        // Manche Server ersetzen beim Umbenennen nichts. Ab hier bleibt die
        // neue Datei liegen, falls es doch noch scheitert.
        complete = true;
        await _sftp.remove(path);
        await _sftp.rename(part, path);
      }
    } on Object {
      if (!complete) await _removeQuietly(part);
      rethrow;
    }
  });

  static const _ownerOnly = SftpFileMode.value(0x180); // 0600

  /// Kürzt eine Datei erst nach dem Schreiben. Bricht die Verbindung vorher ab,
  /// ist sie so wenigstens nicht leer.
  Future<void> _cutAt(SftpFile remote, int size) =>
      remote.setStat(SftpFileAttrs(size: size));

  Future<bool> _exists(String path) async {
    try {
      // Auch eine Verknüpfung ins Leere belegt den Namen.
      await _sftp.stat(path, followLink: false);
      return true;
    } on SftpStatusError catch (e) {
      if (e.code == SftpStatusCode.noSuchFile) return false;
      rethrow;
    }
  }

  Future<void> _mustBeFree(String path) async {
    if (await _exists(path)) throw const FileException(FileFailure.exists);
  }

  @override
  Future<void> close() => onClose?.call() ?? _sftp.close();

  // Der eigentliche Fehler steht dann schon fest.
  static Future<void> _closeQuietly(SftpFile file) async {
    try {
      await file.close();
    } on Object {
      return;
    }
  }

  Future<void> _removeQuietly(String path) async {
    try {
      await _sftp.remove(path);
    } on Object {
      return;
    }
  }

  static Future<T> _guard<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on FileException {
      rethrow;
    } on SftpStatusError catch (e) {
      throw FileException(switch (e.code) {
        SftpStatusCode.noSuchFile => FileFailure.notFound,
        SftpStatusCode.permissionDenied => FileFailure.denied,
        SftpStatusCode.noConnection ||
        SftpStatusCode.connectionLost => FileFailure.lost,
        _ => FileFailure.other,
      }, e.message);
    } on SftpAbortError catch (e) {
      throw FileException(FileFailure.lost, e.message);
    } on SSHError catch (e) {
      throw FileException(FileFailure.lost, '$e');
    } on SftpError catch (e) {
      throw FileException(FileFailure.other, e.message);
    } on FileSystemException catch (e) {
      throw FileException(FileFailure.other, e.message);
    }
  }
}
