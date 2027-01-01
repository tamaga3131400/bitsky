<p align="center"><img src="docs/bilder/bitsky.svg" width="120" alt=""></p>
<h1 align="center">Bitsky</h1>
<p align="center">SSH and SFTP for iPhone, Android and Mac. Free, open source, no account.</p>
<p align="center"><a href="https://bitsky.de/en/">Website</a> · <a href="README.de.md">Deutsch</a></p>

![Bitsky on the Mac](docs/bilder/mac.webp)

| Servers | Terminal | Commands | Files | Sync |
|---|---|---|---|---|
| ![Servers](docs/bilder/server.webp) | ![Terminal](docs/bilder/terminal.webp) | ![Commands](docs/bilder/befehle.webp) | ![Files](docs/bilder/dateien.webp) | ![Sync](docs/bilder/abgleich.webp) |

## What it does

- **Terminal:** several servers and tabs, a key bar for Esc, Tab, Ctrl and arrows, automatic reconnect, optional `tmux`
- **Files:** browse, upload, download, rename, delete and edit over SFTP
- **Commands:** 83 ready-made commands with explanations, plus your own with placeholders
- **Ports and jump hosts:** like `ssh -L` and `ssh -J`
- **Sync:** one encrypted file on a server you own, several places at once if you like
- **Import:** OpenSSH, Termius, Tabby, PuTTY, MobaXterm, WinSCP and others
- **Languages:** English, German, Turkish

## How your data is protected

Bitsky has no service of its own. It connects only to the servers you enter and collects nothing.

- On the device, servers, passwords and keys are stored in an encrypted file. Its key is kept in the keychain (iOS, macOS) or the Android Keystore.
- For sync and backups, your master password is turned into a key with Argon2id, and the data is encrypted with XChaCha20-Poly1305 before it leaves the device. The password itself is not stored.
- Unknown host keys have to be confirmed. A changed host key stops the connection.

Found a security problem? Please write to info@bitsky.de.

## Limits

- iOS closes connections shortly after you leave the app. Bitsky reconnects, and with `tmux` your session survives.
- Imports marked as experimental were tested with recreated sample files, not with real ones.
- There is no version for Windows or Linux yet.

## Build it yourself

You need [fvm](https://fvm.app). The Flutter version is set in `.fvmrc`.

```bash
fvm install
fvm flutter run
```

For iPhone and Mac, set your own team in Xcode under “Signing & Capabilities”.

## Contributing

The source code is here so that anyone can read it, build it and fork it. Bitsky is developed by one person, so issues and pull requests are turned off.

## Support Bitsky

Bitsky is free and has no ads. If you like it, you can support the work on it. This is voluntary and unlocks nothing.

[Support Bitsky via PayPal](https://paypal.me/tarikz)

## License

[MIT](LICENSE). Bitsky is built on [Flutter](https://flutter.dev), [dartssh2](https://pub.dev/packages/dartssh2), [xterm_plus](https://pub.dev/packages/xterm_plus), [libsodium](https://libsodium.org) and other free packages. The app lists all their licenses.
