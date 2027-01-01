import 'dart:math';

/// Reicht ein Hauptpasswort aus?
enum PasswordStrength { weak, good, strong }

/// Was Menschen ständig benutzen, zählt nur wie ein einzelnes Zeichen.
final _common = RegExp(
  'passwor[td]|geheim|hallo|schatz|sommer|winter|qwert[zy]|asdf|admin|root|'
  'server|bitsky|termius|login|welcome|master|haupt|test|abc|iloveyou',
);

/// Schätzt vorsichtig, wie schwer [password] zu erraten ist. Wer die Datei
/// für den Abgleich hat, kann in Ruhe ausprobieren.
PasswordStrength rate(String password) {
  final text = password.trim();
  final plain = text.toLowerCase().replaceAll(_common, 'x');

  var effective = 0;
  for (var i = 0; i < plain.length; i++) {
    final step = i == 0 ? 99 : plain.codeUnitAt(i) - plain.codeUnitAt(i - 1);
    // Wiederholungen und Reihen wie 1234 machen es kaum schwerer.
    if (step.abs() > 1) effective++;
  }
  var pool = 0;
  if (text.contains(RegExp(r'\p{Ll}', unicode: true))) pool += 26;
  if (text.contains(RegExp(r'\p{Lu}', unicode: true))) pool += 26;
  if (text.contains(RegExp(r'\d'))) pool += 10;
  if (text.contains(RegExp(r'[^\p{L}\d\s]', unicode: true))) pool += 20;
  final byCharacters = effective * log(max(pool, 2)) / ln2;

  // Wörter lassen sich mit einem Wörterbuch erraten, jedes zählt deshalb nur
  // wie eines von etwa 2000.
  final words = plain
      .split(RegExp(r'[^\p{L}]+', unicode: true))
      .where((word) => word.length > 2)
      .toList();
  final letters = words.fold(0, (sum, word) => sum + word.length);
  final mostlyWords = letters > plain.length * 0.6;
  final bits = mostlyWords
      ? min(
          byCharacters,
          words.toSet().length * 11 + (plain.length - letters) * 1.0,
        )
      : byCharacters;
  return switch (bits) {
    >= 65 => PasswordStrength.strong,
    >= 50 => PasswordStrength.good,
    _ => PasswordStrength.weak,
  };
}
