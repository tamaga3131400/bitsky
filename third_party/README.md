# Mitgelieferte Pakete

## xterm_plus 4.2.0 (MIT)

Kopie von [pub.dev](https://pub.dev/packages/xterm_plus) mit einer Änderung in
`lib/src/ui/custom_text_edit.dart`: `smartDashesType` und `smartQuotesType`
sind abgeschaltet. Sonst macht iOS aus `--` einen Gedankenstrich und aus `""`
typografische Anführungszeichen, und Befehle wie `ls --help` scheitern.

Sobald das Paket dafür eine Einstellung hat, kann die Kopie entfallen.
