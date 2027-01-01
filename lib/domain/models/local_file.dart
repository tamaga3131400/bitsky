import 'package:freezed_annotation/freezed_annotation.dart';

part 'local_file.freezed.dart';

/// Eine Datei oder ein Ordner auf diesem Gerät.
@freezed
abstract class LocalFile with _$LocalFile {
  const factory({
    required String path,
    required bool isFolder,
    @Default(0) int size,
    DateTime? modified,
  }) = _LocalFile;

  const new _();

  String get name => path.substring(path.lastIndexOf('/') + 1);
}
