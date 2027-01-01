import 'package:bitsky/domain/models/host_key.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/domain/models/ssh_key.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'import_result.freezed.dart';

/// Ausgewählte Dateien: Pfad innerhalb der Auswahl und Inhalt.
typedef ImportFiles = Map<String, String>;

enum ImportSource {
  termius,
  tabby,
  openSsh,
  putty,
  mobaXterm,
  winScp,
  fileZilla,
  mRemoteNg,
  secureCrt,
  xshell,
  remmina,
  electerm,
  iTerm,
  windowsTerminal,
  csv,
}

/// Die Dateien passen nicht zur gewählten Quelle oder sind beschädigt.
class ImportException implements Exception {
  const new();
}

/// Das Passwort des fremden Tresors ist falsch.
class ImportPasswordException implements Exception {
  const new();
}

/// Ein Server aus einer fremden Datei, noch nicht übernommen.
@freezed
abstract class ImportedServer with _$ImportedServer {
  const factory({
    required Server server,
    String? password,
    SshKey? key,

    /// Schlüsseldatei, die bei der Auswahl nicht dabei war.
    String? missingKeyFile,
  }) = _ImportedServer;

  const new _();

  bool get hasLogin => key != null || password != null;

  @override
  String toString() => 'ImportedServer(***)';
}

/// Warum etwas nicht oder nur teilweise übernommen wird.
enum ImportNoteKind {
  jumpHost,
  portForwarding,
  proxy,
  noHost,
  notSsh,
  includeOutside,
  matchBlock,
  keyUnusable,
  userGuessed,

  /// Es gibt ein Passwort, aber nur verschlüsselt.
  passwordLocked,

  /// Die ganze Datei ist verschlüsselt.
  fileEncrypted,
}

@freezed
abstract class ImportNote with _$ImportNote {
  const factory(ImportNoteKind kind, String subject) = _ImportNote;
}

/// Was in einer Spalte einer Tabelle stehen kann.
enum CsvField { host, name, port, user, password, group }

/// Die Spalten einer Tabelle und wofür sie stehen.
@freezed
abstract class CsvTable with _$CsvTable {
  const factory({
    /// Die erste Zeile. Gibt es keine Überschriften, ist es der erste Server.
    required List<String> titles,
    required Map<CsvField, int> columns,
  }) = _CsvTable;
}

@freezed
abstract class ImportResult with _$ImportResult {
  const factory({
    @Default([]) List<ImportedServer> servers,
    @Default([]) List<HostKey> hostKeys,

    /// Schlüssel, die zu keinem Server gehören.
    @Default([]) List<SshKey> looseKeys,
    @Default([]) List<ImportNote> notes,

    /// Es gibt einen verschlüsselten Tresor mit Passwörtern, noch ungeöffnet.
    @Default(false) bool vaultLocked,

    /// Nur bei Tabellen.
    CsvTable? table,
  }) = _ImportResult;
}
