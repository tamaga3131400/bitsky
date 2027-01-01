import 'package:freezed_annotation/freezed_annotation.dart';

part 'remote_file.freezed.dart';

/// Eine Datei oder ein Ordner auf dem Server.
@freezed
abstract class RemoteFile with _$RemoteFile {
  const factory({
    required String path,

    /// Auch bei einer Verknüpfung, die zu einem Ordner führt.
    required bool isFolder,
    @Default(false) bool isLink,
    @Default(0) int size,
    DateTime? modified,

    /// Rechte wie `0644`, ohne die Art der Datei.
    int? mode,
  }) = _RemoteFile;

  const new _();

  String get name => path.substring(path.lastIndexOf('/') + 1);
}

/// Setzt [name] an [folder].
String joinRemote(String folder, String name) =>
    folder.endsWith('/') ? '$folder$name' : '$folder/$name';
