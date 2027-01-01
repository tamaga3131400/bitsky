import 'dart:async';

import 'package:bitsky/data/services/device_files.dart';
import 'package:bitsky/data/services/file_transfer.dart';
import 'package:bitsky/data/services/remote_files.dart';
import 'package:bitsky/data/services/ssh_service.dart';
import 'package:bitsky/domain/models/remote_file.dart';
import 'package:bitsky/ui/files/local_files_view_model.dart';
import 'package:bitsky/ui/session/sessions_view_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'files_view_model.freezed.dart';
part 'files_view_model.g.dart';

/// Ein laufendes, wartendes oder gescheitertes Hoch- oder Herunterladen.
@freezed
abstract class Transfer with _$Transfer {
  const factory({
    required int id,
    required String name,
    required bool isUpload,
    @Default(0) int done,

    /// `null`, solange die Größe noch nicht feststeht.
    int? total,
    FileFailure? failure,
  }) = _Transfer;

  const new _();

  /// Anteil von 0 bis 1.
  double? get progress => switch (total) {
    null => null,
    0 => 1,
    final total => (done / total).clamp(0, 1).toDouble(),
  };
}

@freezed
abstract class FilesState with _$FilesState {
  const factory({
    /// Der gezeigte Ordner, `null` vor dem ersten Laden.
    String? folder,
    @Default([]) List<RemoteFile> entries,
    @Default(true) bool loading,

    /// Warum sich noch kein Ordner zeigen ließ.
    FileFailure? failure,
    @Default([]) List<Transfer> transfers,
  }) = _FilesState;
}

/// Eine geöffnete Textdatei und ihr Stand beim Lesen.
typedef OpenedText = ({RemoteFile file, String text});

/// Die Dateien des Servers in einem Tab. Läuft weiter, wenn der Tab gerade
/// etwas anderes zeigt.
@Riverpod(keepAlive: true)
class FilesViewModel extends _$FilesViewModel {
  SshConnection? _connection;
  Future<RemoteFiles>? _files;
  int _request = 0;
  int _nextId = 1;
  final _controls = <int, TransferControl>{};
  Future<void> _queue = Future.value();

  @override
  FilesState build(int tabId) {
    ref.listen(sessionsViewModelProvider, (before, after) {
      final tab = after.tabs.where((t) => t.id == tabId).firstOrNull;
      if (tab == null) {
        for (final control in _controls.values) {
          control.cancel();
        }
        ref.invalidateSelf();
      } else if (tab.status is TabConnected &&
          !identical(_sessions.connectionOf(tabId), _connection)) {
        unawaited(refresh());
      }
    });
    unawaited(Future.microtask(refresh));
    return const FilesState();
  }

  SessionsViewModel get _sessions =>
      ref.read(sessionsViewModelProvider.notifier);

  /// Die Dateien über die Verbindung, die gerade steht.
  Future<RemoteFiles> _remote() {
    final connection = _sessions.connectionOf(tabId);
    if (connection == null) throw const FileException(FileFailure.lost);
    if (!identical(connection, _connection) || _files == null) {
      _connection = connection;
      _files = connection.openFiles();
    }
    return _files!;
  }

  /// Lädt den gezeigten Ordner neu.
  Future<void> refresh() async {
    try {
      await open(state.folder);
    } on FileException {
      // Steht im Zustand, solange es noch keinen Ordner gibt. Sonst bleibt der
      // alte Stand sichtbar.
    }
  }

  /// Zeigt [folder], ohne Angabe den eigenen Ordner. Geht das nicht, bleibt der
  /// alte Ordner stehen, und es kommt eine [FileException].
  Future<void> open(String? folder) async {
    final request = ++_request;
    state = state.copyWith(loading: true, failure: null);
    try {
      final files = await _remote();
      final path = folder ?? await files.home();
      final entries = await files.list(path);
      if (request != _request || !ref.mounted) return;
      state = state.copyWith(folder: path, entries: entries, loading: false);
    } on FileException catch (e) {
      final noFiles =
          e.failure == FileFailure.unsupported || e.failure == FileFailure.lost;
      if (noFiles) _files = null;
      if (request != _request || !ref.mounted) return;
      state = state.copyWith(
        loading: false,
        failure: state.folder == null ? e.failure : null,
      );
      rethrow;
    }
  }

  Future<void> createFolder(String name) =>
      _change((files) => files.createFolder(joinRemote(state.folder!, name)));

  Future<void> rename(RemoteFile file, String name) => _change((files) {
    final folder = file.path.substring(0, file.path.lastIndexOf('/') + 1);
    return files.rename(file.path, '$folder$name');
  });

  Future<void> delete(RemoteFile file) =>
      _change((files) => files.delete(file));

  Future<void> _change(Future<void> Function(RemoteFiles files) action) async {
    try {
      await action(await _remote());
    } finally {
      // Auch nach einem Fehler: Ein Ordner kann schon halb gelöscht sein.
      if (ref.mounted) await refresh();
    }
  }

  Future<OpenedText> openText(RemoteFile file) async {
    final files = await _remote();
    final text = await files.readText(file.path);
    return (file: await files.describe(file.path), text: text);
  }

  /// Sichert [text] und liefert den neuen Stand. Hat sich die Datei seit
  /// [opened] geändert, kommt [FileFailure.changed], außer mit [force].
  Future<OpenedText> saveText(
    OpenedText opened,
    String text, {
    bool force = false,
  }) async {
    final files = await _remote();
    final path = opened.file.path;
    if (!force) {
      final now = await files.describe(path);
      if (now.modified != opened.file.modified ||
          now.size != opened.file.size) {
        throw const FileException(FileFailure.changed);
      }
    }
    await files.writeText(path, text);
    final saved = (file: await files.describe(path), text: text);
    if (ref.mounted) unawaited(refresh());
    return saved;
  }

  /// Lädt [path] in den gezeigten Ordner hoch, auch ganze Ordner.
  void upload(String path, {bool overwrite = false}) {
    final name = path.substring(path.lastIndexOf('/') + 1);
    final target = joinRemote(state.folder!, name);
    _enqueue(name, isUpload: true, (files, control, onTotal) async {
      try {
        await uploadTree(
          files,
          path,
          target,
          control,
          overwrite: overwrite,
          onTotal: onTotal,
        );
      } finally {
        if (ref.mounted) await refresh();
      }
    });
  }

  /// Lädt [file] in den Ordner [folder] auf diesem Gerät.
  void download(RemoteFile file, String folder) =>
      _enqueue(file.name, isUpload: false, (files, control, onTotal) async {
        try {
          await downloadTree(
            files,
            file,
            '$folder/${file.name}',
            control,
            onTotal: onTotal,
          );
        } finally {
          if (ref.mounted) {
            await ref.read(localFilesViewModelProvider.notifier).refresh();
          }
        }
      });

  /// Lädt [file] und fragt danach, wohin damit. So geht es am Handy.
  void downloadAndSave(RemoteFile file) =>
      _enqueue(file.name, isUpload: false, (files, control, onTotal) async {
        final device = ref.read(deviceFilesProvider);
        final folder = await device.temporaryFolder();
        try {
          final target = '${folder.path}/${file.name}';
          await downloadTree(files, file, target, control, onTotal: onTotal);
          await device.saveAt(target);
        } finally {
          await folder.delete(recursive: true);
        }
      });

  /// Bricht ab oder räumt eine gescheiterte Übertragung weg.
  void dismiss(int id) {
    _controls[id]?.cancel();
    _update(id, null);
  }

  /// Nacheinander: Mehrere gleichzeitig wären zusammen nicht schneller.
  void _enqueue(
    String name,
    Future<void> Function(
      RemoteFiles files,
      TransferControl control,
      void Function(int total) onTotal,
    )
    run, {
    required bool isUpload,
  }) {
    final id = _nextId++;
    var shown = 0;
    final control = _controls[id] = TransferControl(
      onProgress: (bytes) {
        final total = _transfer(id)?.total ?? 0;
        // Höchstens hundertmal neu zeichnen.
        if (bytes < total && bytes - shown < total / 100) return;
        shown = bytes;
        _update(id, (transfer) => transfer.copyWith(done: bytes));
      },
    );
    state = state.copyWith(
      transfers: [
        ...state.transfers,
        Transfer(id: id, name: name, isUpload: isUpload),
      ],
    );
    _queue = _queue.then((_) async {
      try {
        control.check();
        await run(
          await _remote(),
          control,
          (total) => _update(id, (t) => t.copyWith(total: total)),
        );
        _update(id, null);
      } on FileException catch (e) {
        if (e.failure == FileFailure.cancelled) {
          _update(id, null);
        } else {
          _update(id, (transfer) => transfer.copyWith(failure: e.failure));
        }
      } on Object {
        _update(id, (t) => t.copyWith(failure: FileFailure.other));
      } finally {
        _controls.remove(id);
      }
    });
  }

  Transfer? _transfer(int id) =>
      state.transfers.where((t) => t.id == id).firstOrNull;

  void _update(int id, Transfer Function(Transfer transfer)? change) {
    if (!ref.mounted) return;
    state = state.copyWith(
      transfers: [
        for (final transfer in state.transfers)
          if (transfer.id != id) transfer else ?change?.call(transfer),
      ],
    );
  }

  bool has(String name) => state.entries.any((entry) => entry.name == name);
}
