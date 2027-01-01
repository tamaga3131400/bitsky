<p align="center"><img src="docs/bilder/bitsky.svg" width="120" alt=""></p>
<h1 align="center">Bitsky</h1>
<p align="center">SSH und SFTP für iPhone, Android und Mac. Kostenlos, quelloffen, ohne Konto.</p>
<p align="center"><a href="https://bitsky.de">Webseite</a> · <a href="README.md">English</a></p>

![Bitsky am Mac](docs/bilder/mac-de.webp)

## Was es kann

- **Terminal:** mehrere Server und Tabs, Tastenleiste mit Esc, Tab, Strg und Pfeilen, verbindet sich von selbst neu, auf Wunsch mit `tmux`
- **Dateien:** ansehen, hochladen, herunterladen, umbenennen, löschen und bearbeiten über SFTP
- **Befehle:** 83 fertige Befehle mit Erklärung, dazu eigene mit Platzhaltern
- **Ports und Sprungserver:** wie `ssh -L` und `ssh -J`
- **Abgleich:** eine verschlüsselte Datei auf einem Server, der dir gehört, auch an mehreren Orten zugleich
- **Import:** OpenSSH, Termius, Tabby, PuTTY, MobaXterm, WinSCP und weitere
- **Sprachen:** Deutsch, Englisch, Türkisch

## Wie deine Daten geschützt sind

Bitsky hat keinen eigenen Dienst. Die App verbindet sich nur mit den Servern, die du einträgst, und sammelt nichts.

- Auf dem Gerät liegen Server, Passwörter und Schlüssel in einer verschlüsselten Datei. Ihr Schlüssel steckt im Schlüsselbund (iOS, macOS) oder im Keystore (Android).
- Für Abgleich und Sicherung entsteht aus deinem Hauptpasswort mit Argon2id ein Schlüssel. Damit verschlüsselt die App die Daten mit XChaCha20-Poly1305, bevor sie das Gerät verlassen. Das Passwort selbst wird nicht gespeichert.
- Unbekannte Server musst du bestätigen. Hat sich der Schlüssel eines Servers geändert, stoppt die Verbindung.

Eine Sicherheitslücke gefunden? Schreib bitte an info@bitsky.de.

## Grenzen

- iOS trennt Verbindungen kurz nach dem Verlassen der App. Bitsky verbindet sich neu, mit `tmux` bleibt deine Sitzung erhalten.
- Importe mit dem Hinweis „experimentell“ sind mit nachgebauten Beispielen getestet, nicht mit echten Dateien.
- Für Windows und Linux gibt es noch keine Fassung.

## Selbst bauen

Du brauchst [fvm](https://fvm.app). Die Flutter-Version steht in `.fvmrc`.

```bash
fvm install
fvm flutter run
```

Für iPhone und Mac trägst du in Xcode unter „Signing & Capabilities“ dein eigenes Team ein.

## Mitarbeit

Der Quellcode steht hier, damit ihn jeder lesen, selbst bauen und forken kann. Entwickelt wird Bitsky von einer Person, deshalb sind Issues und Pull Requests abgeschaltet.

## Bitsky unterstützen

Bitsky ist kostenlos und ohne Werbung. Gefällt dir die App, kannst du die Arbeit daran freiwillig unterstützen. Freigeschaltet wird dadurch nichts.

[Bitsky über PayPal unterstützen](https://paypal.me/tarikz)

## Lizenz

[MIT](LICENSE). Bitsky baut auf [Flutter](https://flutter.dev), [dartssh2](https://pub.dev/packages/dartssh2), [xterm_plus](https://pub.dev/packages/xterm_plus), [libsodium](https://libsodium.org) und anderen freien Paketen auf. Alle Lizenzen stehen in der App.
