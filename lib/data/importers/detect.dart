import 'package:bitsky/data/importers/command_profiles_importer.dart';
import 'package:bitsky/data/importers/csv_importer.dart';
import 'package:bitsky/data/importers/electerm_importer.dart';
import 'package:bitsky/data/importers/file_zilla_importer.dart';
import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/importers/m_remote_ng_importer.dart';
import 'package:bitsky/data/importers/moba_xterm_importer.dart';
import 'package:bitsky/data/importers/putty_importer.dart';
import 'package:bitsky/data/importers/remmina_importer.dart';
import 'package:bitsky/data/importers/secure_crt_importer.dart';
import 'package:bitsky/data/importers/termius_importer.dart';
import 'package:bitsky/data/importers/win_scp_importer.dart';
import 'package:bitsky/data/importers/xshell_importer.dart';

final _tabbyProfiles = RegExp('^(profiles|vault):', multiLine: true);
final _sshHost = RegExp(
  r'^[ \t]*Host[ \t=]+\S',
  multiLine: true,
  caseSensitive: false,
);

/// Die Reihenfolge zählt: zuerst, was sich nicht verwechseln lässt.
final Map<ImportSource, bool Function(String text)> _tests = {
  // Dieser Ordner enthält auch Dateien für Tabby und OpenSSH.
  ImportSource.termius: isTermiusExport,
  ImportSource.mRemoteNg: isMRemoteNg,
  ImportSource.fileZilla: isFileZilla,
  ImportSource.secureCrt: isSecureCrt,
  ImportSource.xshell: isXshell,
  ImportSource.remmina: isRemmina,
  ImportSource.mobaXterm: isMobaXterm,
  ImportSource.winScp: isWinScp,
  ImportSource.putty: isPutty,
  ImportSource.electerm: isElecterm,
  ImportSource.iTerm: isITerm,
  ImportSource.windowsTerminal: isWindowsTerminal,
  // YAML vor OpenSSH: Auch dort kann eine Zeile mit „host“ beginnen.
  ImportSource.tabby: _tabbyProfiles.hasMatch,
  // Vor OpenSSH: Eine Tabelle kann mit „Host“ beginnen.
  ImportSource.csv: isCsv,
  ImportSource.openSsh: _sshHost.hasMatch,
};

/// Erkennt am Inhalt, aus welchem Programm die Dateien stammen.
ImportSource? detectSource(ImportFiles files) => _tests.entries
    .where((entry) => files.values.any(entry.value))
    .firstOrNull
    ?.key;
