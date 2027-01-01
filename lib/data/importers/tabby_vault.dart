import 'dart:convert';
import 'dart:typed_data';

import 'package:bitsky/data/importers/import_result.dart';
import 'package:crypto/crypto.dart' show Hmac, sha512;
import 'package:pointycastle/export.dart';

/// Der entschlüsselte Tresor aus Tabby.
class TabbyVault {
  const new({required this.config, required this.secrets});

  /// Nur gefüllt, wenn Tabby die ganze Konfiguration verschlüsselt.
  final Map<dynamic, dynamic> config;
  final List<({String type, Map<dynamic, dynamic> key, String value})> secrets;

  /// Öffnet den Eintrag `vault` aus `config.yaml`. Rechnet spürbar lange und
  /// gehört deshalb in einen Isolate.
  ///
  /// Wirft [ImportPasswordException] bei falschem Passwort.
  static TabbyVault open(Map<dynamic, dynamic> stored, String password) {
    if (stored['version'] != 1) throw const ImportException();
    final Uint8List salt;
    final Uint8List iv;
    final Uint8List cipherText;
    try {
      salt = _fromHex(stored['keySalt'] as String);
      iv = _fromHex(stored['iv'] as String);
      cipherText = base64Decode(stored['contents'] as String);
    } on Object {
      throw const ImportException();
    }

    final key = _deriveKey(password, salt);
    final cipher =
        PaddedBlockCipherImpl(PKCS7Padding(), CBCBlockCipher(AESEngine()))
          ..init(
            false,
            PaddedBlockCipherParameters<ParametersWithIV<KeyParameter>, Null>(
              ParametersWithIV(KeyParameter(key), iv),
              null,
            ),
          );

    try {
      final json = jsonDecode(
        utf8.decode(cipher.process(cipherText)),
      ) as Map<String, dynamic>;
      return TabbyVault(
        config: json['config'] as Map? ?? const {},
        secrets: [
          for (final secret in json['secrets'] as List? ?? const [])
            if (secret case {
              'type': final String type,
              'key': final Map<dynamic, dynamic> key,
              'value': final String value,
            })
              (type: type, key: key, value: value),
        ],
      );
    } on Object {
      // Ein falscher Schlüssel ergibt unlesbare Daten, keine eigene Meldung.
      throw const ImportPasswordException();
    }
  }

  String? passwordFor(String host, int port, String user) => secrets
      .where(
        (s) =>
            s.type == 'ssh:password' &&
            s.key['host'] == host &&
            s.key['user'] == user &&
            (s.key['port'] ?? 22) == port,
      )
      .firstOrNull
      ?.value;

  /// Tabby merkt sich zur Passphrase nur den Hash der Schlüsseldatei.
  String? passphraseFor(String pem) {
    final hash = '${sha512.convert(utf8.encode(pem))}';
    return secrets
        .where((s) => s.type == 'ssh:key-passphrase' && s.key['hash'] == hash)
        .firstOrNull
        ?.value;
  }

  ({String name, String content})? fileFor(String id) {
    for (final secret in secrets) {
      if (secret.type != 'file' || secret.key['id'] != id) continue;
      try {
        return (
          name: '${secret.key['description'] ?? id}',
          content: utf8.decode(base64Decode(secret.value)),
        );
      } on FormatException {
        return null;
      }
    }
    return null;
  }

  /// PBKDF2 mit HMAC-SHA512, 100.000 Runden. Selbst geschrieben, weil
  /// `pointycastle` dafür am Mac neun Sekunden braucht statt 0,3.
  static Uint8List _deriveKey(String password, Uint8List salt) {
    final hmac = Hmac(sha512, utf8.encode(password));
    var block = hmac.convert([...salt, 0, 0, 0, 1]).bytes;
    final result = Uint8List.fromList(block);
    for (var round = 1; round < 100000; round++) {
      block = hmac.convert(block).bytes;
      for (var i = 0; i < result.length; i++) {
        result[i] ^= block[i];
      }
    }
    // Ein Block hat 64 Byte, der Schlüssel braucht 32.
    return Uint8List.sublistView(result, 0, 32);
  }

  static Uint8List _fromHex(String hex) => Uint8List.fromList([
    for (var i = 0; i < hex.length; i += 2)
      int.parse(hex.substring(i, i + 2), radix: 16),
  ]);
}
