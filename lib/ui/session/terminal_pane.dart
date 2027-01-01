import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:xterm_plus/xterm_plus.dart' as xt;

/// Tasten, die auf dem Handy fehlen.
enum SpecialKey { escape, tab, left, down, up, right }

/// Bildschirm und Tastatur einer Terminal-Sitzung.
///
/// Diese Datei ist die einzige, die das Terminal-Paket kennt. So bleibt es
/// austauschbar.
class TerminalEmulator {
  new() {
    _terminal
      ..onOutput = _handleInput
      ..onResize = (columns, rows, _, _) => onResize?.call(columns, rows);
  }

  final _terminal = xt.Terminal(
    maxLines: 10000,
    // Option und AltGr schreiben Zeichen wie @ und \. Ohne diese Angabe
    // schickt das Paket stattdessen Esc und den Buchstaben. Gilt auch für
    // eine Tastatur am iPhone oder Android-Gerät.
    platform: xt.TerminalTargetPlatform.macos,
  );

  /// Was der Mensch tippt, fertig zum Senden an den Server.
  void Function(String data)? onInput;
  void Function(int columns, int rows)? onResize;

  /// Strg gilt nur für das nächste Zeichen.
  final ValueNotifier<bool> ctrlArmed = ValueNotifier(false);

  int get columns => _terminal.viewWidth;
  int get rows => _terminal.viewHeight;

  void write(String data) => _terminal.write(data);

  void paste(String text) => _terminal.paste(text);

  /// Schreibt [command] in die Eingabezeile. Erst mit [run] startet er.
  void send(String command, {required bool run}) {
    ctrlArmed.value = false;
    paste(command);
    if (run) _terminal.keyInput(xt.TerminalKey.enter);
  }

  void press(SpecialKey key) {
    final ctrl = ctrlArmed.value;
    ctrlArmed.value = false;
    _terminal.keyInput(switch (key) {
      SpecialKey.escape => xt.TerminalKey.escape,
      SpecialKey.tab => xt.TerminalKey.tab,
      SpecialKey.left => xt.TerminalKey.arrowLeft,
      SpecialKey.down => xt.TerminalKey.arrowDown,
      SpecialKey.up => xt.TerminalKey.arrowUp,
      SpecialKey.right => xt.TerminalKey.arrowRight,
    }, ctrl: ctrl);
  }

  /// Räumt auf, was ein abgebrochenes Programm wie `vim` hinterlassen hat.
  void prepareReconnect() {
    // Nur im Vollbild-Modus: Sonst springt der Cursor an eine alte Stelle, und
    // die neue Ausgabe überschreibt den Text darunter.
    if (_terminal.isUsingAltBuffer) write('\x1b[?1049l');
    write(
      '\x1b[?1000l\x1b[?1002l\x1b[?1003l\x1b[?1006l'
      '\x1b[?2004l\x1b[?1l\x1b[?25h\x1b[0m\r\n',
    );
  }

  /// Sichtbarer Text, für Tests.
  @visibleForTesting
  List<String> get visibleLines {
    final buffer = _terminal.buffer;
    return [
      for (var y = 0; y < _terminal.viewHeight; y++)
        buffer.lines[buffer.scrollBack + y].getText().trimRight(),
    ];
  }

  void dispose() => ctrlArmed.dispose();

  void _handleInput(String data) {
    if (ctrlArmed.value && data.length == 1) {
      ctrlArmed.value = false;
      final code = data.toUpperCase().codeUnitAt(0);
      if (code >= 0x40 && code <= 0x5F) {
        onInput?.call(String.fromCharCode(code - 0x40));
        return;
      }
    }
    onInput?.call(data);
  }
}

class TerminalPane extends StatelessWidget {
  const new({
    required this.emulator,
    required this.brightness,
    this.focusNode,
    super.key,
  });

  final TerminalEmulator emulator;
  final Brightness brightness;
  final FocusNode? focusNode;

  static Color backgroundFor(Brightness brightness) =>
      _themeFor(brightness).background;

  static xt.TerminalTheme _themeFor(Brightness brightness) =>
      brightness == Brightness.dark ? _dark : _light;

  @override
  Widget build(BuildContext context) {
    // Auf dem Handy schickt die Bildschirmtastatur „Löschen“ sonst nicht mit.
    final touch =
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.android;
    return xt.TerminalView(
      emulator._terminal,
      theme: _themeFor(brightness),
      textStyle: xt.TerminalStyle(fontSize: touch ? 13 : 14),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      focusNode: focusNode,
      autofocus: true,
      deleteDetection: touch,
      enableSuggestions: false,
      keyboardType: TextInputType.visiblePassword,
      keyboardAppearance: brightness,
    );
  }

  static const _light = xt.TerminalTheme(
    cursor: Color(0xFF1557B0),
    selectionCursor: Color(0xFF1557B0),
    selection: Color(0x551557B0),
    foreground: Color(0xFF1B1D21),
    background: Color(0xFFFFFFFF),
    black: Color(0xFF1B1D21),
    red: Color(0xFFB3261E),
    green: Color(0xFF1B7F3B),
    yellow: Color(0xFF8A5A00),
    blue: Color(0xFF185FA5),
    magenta: Color(0xFF8E3A9D),
    cyan: Color(0xFF0B7285),
    white: Color(0xFFD5D9DE),
    brightBlack: Color(0xFF666B73),
    brightRed: Color(0xFFCF3A32),
    brightGreen: Color(0xFF23833F),
    brightYellow: Color(0xFF946200),
    brightBlue: Color(0xFF2B73BD),
    brightMagenta: Color(0xFFA24BB2),
    brightCyan: Color(0xFF117C90),
    brightWhite: Color(0xFFF1F3F5),
    searchHitBackground: Color(0xFFFFE58A),
    searchHitBackgroundCurrent: Color(0xFFFFC53D),
    searchHitForeground: Color(0xFF1B1D21),
  );

  static const _dark = xt.TerminalTheme(
    cursor: Color(0xFF7CC0FA),
    selectionCursor: Color(0xFF7CC0FA),
    selection: Color(0x557CC0FA),
    foreground: Color(0xFFDDE1E6),
    background: Color(0xFF15181D),
    black: Color(0xFF22272E),
    red: Color(0xFFF07A74),
    green: Color(0xFF6CCB86),
    yellow: Color(0xFFE5B95C),
    blue: Color(0xFF7AB3EC),
    magenta: Color(0xFFCF93DC),
    cyan: Color(0xFF66C7D6),
    white: Color(0xFFDDE1E6),
    brightBlack: Color(0xFF8A929D),
    brightRed: Color(0xFFFF9C96),
    brightGreen: Color(0xFF8EE0A4),
    brightYellow: Color(0xFFF3CF80),
    brightBlue: Color(0xFF9CC9F5),
    brightMagenta: Color(0xFFE0B0EA),
    brightCyan: Color(0xFF8CDCE8),
    brightWhite: Color(0xFFFFFFFF),
    searchHitBackground: Color(0xFF6B5A1E),
    searchHitBackgroundCurrent: Color(0xFFB08A1E),
    searchHitForeground: Color(0xFFFFFFFF),
  );
}
