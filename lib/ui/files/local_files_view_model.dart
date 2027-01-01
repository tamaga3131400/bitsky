import 'dart:async';
import 'dart:io';

import 'package:bitsky/data/services/device_files.dart';
import 'package:bitsky/domain/models/local_file.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'local_files_view_model.freezed.dart';
part 'local_files_view_model.g.dart';

@freezed
abstract class LocalFilesState with _$LocalFilesState {
  const factory({
    /// Der ausgewählte Ordner. Weiter nach oben darf die App nicht.
    required String root,
    required String folder,
    @Default([]) List<LocalFile> entries,

    /// Der Ordner ließ sich nicht lesen.
    @Default(false) bool failed,
  }) = _LocalFilesState;
}

/// Die Spalte „Dieser Mac“, gemeinsam für alle Tabs.
@Riverpod(keepAlive: true)
class LocalFilesViewModel extends _$LocalFilesViewModel {
  @override
  LocalFilesState build() {
    final downloads = ref.watch(deviceFilesProvider).downloads;
    unawaited(Future.microtask(refresh));
    return LocalFilesState(root: downloads, folder: downloads);
  }

  Future<void> refresh() => open(state.folder);

  Future<void> open(String folder) async {
    try {
      final entries = await ref.read(deviceFilesProvider).list(folder);
      state = state.copyWith(folder: folder, entries: entries, failed: false);
    } on FileSystemException {
      state = state.copyWith(folder: folder, entries: const [], failed: true);
    }
  }

  Future<void> pick() async {
    final folder = await ref.read(deviceFilesProvider).pickFolder(state.folder);
    if (folder == null) return;
    state = state.copyWith(root: folder);
    await open(folder);
  }

  /// Sieht nach, statt der Liste zu glauben: Versteckte Dateien fehlen dort,
  /// und inzwischen kann etwas dazugekommen sein.
  bool has(String name) =>
      ref.read(deviceFilesProvider).exists('${state.folder}/$name');
}
