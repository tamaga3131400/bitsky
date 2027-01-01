import 'dart:typed_data';

import 'package:bitsky/data/services/remote_files.dart';
import 'package:bitsky/domain/models/remote_file.dart';

/// Der Ordner auf einem Speicherort, in dem die Datei für den Abgleich liegt.
class SyncFolder {
  new _(this._files, this._path);

  /// Legt den Ordner an, wenn es ihn noch nicht gibt.
  static Future<SyncFolder> open(RemoteFiles files) async {
    final path = joinRemote(await files.home(), '.bitsky');
    try {
      await files.createFolder(path);
    } on FileException catch (e) {
      if (e.failure != FileFailure.exists) rethrow;
    }
    return SyncFolder._(files, path);
  }

  final RemoteFiles _files;
  final String _path;

  /// So viele frühere Stände bleiben, höchstens einer pro Tag.
  static const _keptStates = 5;

  String get _file => joinRemote(_path, 'vault.bin');

  Future<Uint8List?> read() => _files.readBytes(_file);

  /// Ersetzt die Datei. [previous] ist ihr bisheriger Inhalt. Er bleibt als
  /// Stand des Tages erhalten, außer mit [forgetOld]: Nach einem neuen
  /// Hauptpasswort soll das alte nichts mehr öffnen.
  Future<void> write(
    Uint8List bytes, {
    required Uint8List? previous,
    required bool forgetOld,
    required DateTime now,
  }) async {
    final states = [
      for (final file in await _files.list(_path))
        if (RegExp(r'^vault-\d{4}-\d\d-\d\d\.bin$').hasMatch(file.name)) file,
    ]..sort((a, b) => b.name.compareTo(a.name));
    final today = 'vault-${now.toIso8601String().substring(0, 10)}.bin';
    final keepsState =
        previous != null &&
        !forgetOld &&
        states.every((state) => state.name != today);
    if (keepsState) {
      await _files.replaceFile(joinRemote(_path, today), previous);
    }
    await _files.replaceFile(_file, bytes);
    final kept = forgetOld ? 0 : _keptStates - (keepsState ? 1 : 0);
    await _deleteAll(states.skip(kept));
  }

  Future<void> _deleteAll(Iterable<RemoteFile> files) async {
    for (final file in files) {
      try {
        await _files.delete(file);
      } on FileException catch (e) {
        // Ein anderes Gerät hat im selben Augenblick aufgeräumt.
        if (e.failure != FileFailure.notFound) rethrow;
      }
    }
  }
}
