import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/importers/server_collector.dart';

/// Woran eine Spalte an ihrer Überschrift zu erkennen ist.
const Map<CsvField, List<String>> _names = {
  CsvField.host: [
    'host', 'hostname', 'address', 'adresse', 'ip', 'ipaddress', 'ipadresse', //
    'server', 'rechner', 'hostnameip',
  ],
  CsvField.name: [
    'name', 'label', 'title', 'titel', 'sessionname', 'bezeichnung', 'alias', //
    'displayname',
  ],
  CsvField.port: ['port', 'sshport', 'portnumber'],
  CsvField.user: [
    'user', 'username', 'benutzer', 'benutzername', 'login', 'account', //
  ],
  CsvField.password: ['password', 'passwort', 'kennwort', 'pass'],
  CsvField.group: [
    'group', 'groups', 'gruppe', 'folder', 'ordner', 'category', 'kategorie', //
    'tags',
  ],
};

String _plain(String text) =>
    text.toLowerCase().replaceAll(RegExp(r'[^\p{L}\p{N}]', unicode: true), '');

/// Ob [text] eine Tabelle ist, in der sich die Adresse finden lässt.
bool isCsv(String text) {
  final rows = parseCsv(text);
  return rows.length > 1 && _recognize(rows.first)[CsvField.host] != null;
}

/// Liest eine Tabelle, eine Zeile je Server. Ohne [columns] werden die Spalten
/// an ihren Überschriften erkannt.
ImportResult importCsv(
  ImportFiles files, {
  String? defaultUser,
  Map<CsvField, int>? columns,
}) {
  final rows = files.values
      .map(parseCsv)
      .where((rows) => rows.isNotEmpty && rows.first.length > 1)
      .firstOrNull;
  if (rows == null) throw const ImportException();
  final recognized = _recognize(rows.first);
  final chosen = columns ?? recognized;
  final hasHeader =
      recognized.isNotEmpty || _looksLikeHeader(rows, chosen[CsvField.host]);
  final collector = ServerCollector(files, defaultUser);
  if (chosen.containsKey(CsvField.host)) {
    for (final row in rows.skip(hasHeader ? 1 : 0)) {
      String at(CsvField field) {
        final column = chosen[field];
        return column == null || column >= row.length ? '' : row[column];
      }

      final protocol = _protocolOf(rows.first, row);
      if (protocol.isNotEmpty && !RegExp('ssh|sftp').hasMatch(protocol)) {
        collector.note(ImportNoteKind.notSsh, at(CsvField.name));
        continue;
      }
      collector.add(
        name: at(CsvField.name),
        host: at(CsvField.host),
        port: at(CsvField.port),
        user: at(CsvField.user),
        group: groupName(at(CsvField.group).split(RegExp(r'[/\\]'))),
        password: at(CsvField.password),
      );
    }
  }
  return collector.result().copyWith(
    table: CsvTable(titles: rows.first, columns: chosen),
  );
}

/// Ob oben eine unbekannte Überschrift steht: Sie sieht nicht wie eine Adresse
/// aus, darunter steht aber mindestens eine.
bool _looksLikeHeader(List<List<String>> rows, int? column) {
  if (column == null) return false;
  bool isAddress(List<String> row) =>
      column < row.length && RegExp('[.:]').hasMatch(row[column]);
  return !isAddress(rows.first) && rows.skip(1).any(isAddress);
}

String _protocolOf(List<String> header, List<String> row) {
  final column = header.indexWhere(
    (title) => ['protocol', 'protokoll'].contains(_plain(title)),
  );
  return column < 0 || column >= row.length ? '' : row[column].toLowerCase();
}

Map<CsvField, int> _recognize(List<String> header) {
  final titles = header.map(_plain).toList();
  return {
    for (final MapEntry(key: field, value: names) in _names.entries)
      if (titles.indexWhere(names.contains) case final column when column >= 0)
        field: column,
  };
}

/// Zerlegt [text] in Zeilen und Felder. Als Trennzeichen gilt, was in der
/// ersten Zeile am häufigsten vorkommt: Komma, Semikolon oder Tabulator.
List<List<String>> parseCsv(String text) {
  final first = text.split('\n').first;
  final separator = [',', ';', '\t'].reduce(
    (best, next) =>
        next.allMatches(first).length > best.allMatches(first).length
        ? next
        : best,
  );
  final rows = <List<String>>[];
  var row = <String>[];
  final field = StringBuffer();
  var quoted = false;
  void endField() {
    row.add(field.toString().trim());
    field.clear();
  }

  void endRow() {
    endField();
    if (row.any((value) => value.isNotEmpty)) rows.add(row);
    row = [];
  }

  for (var i = 0; i < text.length; i++) {
    final char = text[i];
    if (quoted) {
      if (char != '"') {
        field.write(char);
      } else if (i + 1 < text.length && text[i + 1] == '"') {
        field.write(char);
        i++;
      } else {
        quoted = false;
      }
    } else if (char == '"' && field.toString().trim().isEmpty) {
      field.clear();
      quoted = true;
    } else if (char == separator) {
      endField();
    } else if (char == '\n') {
      endRow();
    } else if (char != '\r') {
      field.write(char);
    }
  }
  endRow();
  return rows;
}
