/// `{{container}}`, aber nicht `{{.State.Status}}` aus einem Docker-Befehl.
final _placeholder = RegExp(r'\{\{([a-zA-ZäöüÄÖÜß][\wäöüÄÖÜß -]*)\}\}');
final _control = RegExp(r'[\x00-\x1f\x7f]');
final _harmless = RegExp(r'^[\w@%+=:,./-]+$');

/// Die Namen der Platzhalter in [command], jeder einmal.
List<String> placeholdersOf(String command) =>
    {for (final match in _placeholder.allMatches(command)) match[1]!}.toList();

/// Zum Lesen: die Namen der Platzhalter in Worten.
String withLabels(String command, String Function(String name) labelOf) =>
    command.replaceAllMapped(
      _placeholder,
      (match) => '‹${labelOf(match[1]!)}›',
    );

/// Setzt [values] ein. Für die Shell bleiben sie reiner Text: Aus
/// `; rm -rf /` wird nie ein eigener Befehl. Was in [values] fehlt, bleibt als
/// Platzhalter stehen.
///
/// Wie ein Wert zu schützen ist, hängt von den Anführungszeichen um ihn herum
/// ab. Deshalb liest die Funktion den Befehl mit, auch in `$(…)`.
String fillIn(String command, Map<String, String> values) {
  final out = StringBuffer();
  // Was gerade offen ist: ', ", ` oder ( für Klammern und $(…).
  final open = <String>[];
  var i = 0;
  while (i < command.length) {
    final match = _placeholder.matchAsPrefix(command, i);
    final value = values[match?[1]];
    if (match != null) {
      out.write(value == null ? match[0] : _protect(value, open.lastOrNull));
      i = match.end;
      continue;
    }
    final char = command[i];
    final inside = open.lastOrNull;
    var length = 1;
    if (inside == "'") {
      if (char == "'") open.removeLast();
    } else if (char == r'\') {
      length = i + 1 < command.length ? 2 : 1;
    } else if (command.startsWith(r'$(', i)) {
      open.add('(');
      length = 2;
    } else if (char == inside && char != '(') {
      open.removeLast();
    } else if (char == '`') {
      open.add(char);
    } else if (inside != '"') {
      if (char == "'" || char == '"' || char == '(') open.add(char);
      if (char == ')' && inside == '(') open.removeLast();
    }
    out.write(command.substring(i, i + length));
    i += length;
  }
  return out.toString();
}

String _protect(String raw, String? inside) {
  final value = raw.replaceAll(_control, '');
  final closed = value.replaceAll("'", r"'\''");
  if (inside == "'") return closed;
  if (inside == '"') {
    return value
        .replaceAllMapped(RegExp(r'[\\"$`]'), (match) => '\\${match[0]}')
        // Die Bash ersetzt ! auch in "…", nur '…' schützt davor.
        .replaceAll('!', "\"'!'\"");
  }
  if (value == '~') return value;
  // Der eigene Ordner soll einer bleiben.
  if (value.startsWith('~/')) {
    return value == '~/' ? value : '~/${_protect(value.substring(2), null)}';
  }
  return _harmless.hasMatch(value) ? value : "'$closed'";
}
