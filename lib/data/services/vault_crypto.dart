import 'dart:convert';
import 'dart:typed_data';

import 'package:bitsky/domain/models/sync_key.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sodium/sodium_sumo.dart';

part 'vault_crypto.g.dart';

@Riverpod(keepAlive: true)
Future<VaultCrypto> vaultCrypto(Ref ref) async =>
    VaultCrypto(await SodiumSumoInit.init());

/// Falsches Passwort oder beschädigte Datei. Beides ist nicht unterscheidbar.
class VaultOpenException implements Exception {
  const new();
}

/// Verschlüsselt den Tresor mit XChaCha20-Poly1305, der Kopf ist mitgesichert.
///
/// Mit Passwort, für den Abgleich (Schlüssel aus Argon2id):
/// `TZV1` | opsLimit (4) | memLimit (4) | Salt | Nonce | Daten.
///
/// Mit Geräteschlüssel, für die Datei auf dem Gerät:
/// `TZK1` | Nonce | Daten.
class VaultCrypto {
  new(this._sodium);

  final SodiumSumo _sodium;

  static const _magic = [0x54, 0x5A, 0x56, 0x31]; // TZV1
  static const _keyMagic = [0x54, 0x5A, 0x4B, 0x31]; // TZK1
  static const _opsLimit = 3;
  static const int _memLimit = 64 * 1024 * 1024;

  // Schutz vor manipulierten Dateien, die das Gerät lahmlegen sollen.
  static const _maxOpsLimit = 10;
  static const int _maxMemLimit = 512 * 1024 * 1024;

  Aead get _aead => _sodium.crypto.aeadXChaCha20Poly1305IETF;
  int get _saltBytes => _sodium.crypto.pwhash.saltBytes;
  int get _headerLength => 12 + _saltBytes + _aead.nonceBytes;

  /// Leitet aus [password] einen neuen Schlüssel ab. Das rechnet absichtlich
  /// lange, damit sich Passwörter nicht schnell durchprobieren lassen.
  Future<SyncKey> newSyncKey(String password) {
    final limits = ByteData(8)
      ..setUint32(0, _opsLimit)
      ..setUint32(4, _memLimit);
    return _syncKey(
      password,
      Uint8List.fromList([
        ...limits.buffer.asUint8List(),
        ..._sodium.randombytes.buf(_saltBytes),
      ]),
    );
  }

  /// Der Schlüssel, der mit [password] zu dieser Datei gehört. Ob er stimmt,
  /// zeigt erst [open].
  Future<SyncKey> syncKeyFor(Uint8List sealed, String password) =>
      _syncKey(password, _originOf(sealed));

  Future<SyncKey> _syncKey(String password, Uint8List origin) async {
    final limits = ByteData.sublistView(origin);
    final key = await _deriveKey(
      password,
      Uint8List.sublistView(origin, 8),
      limits.getUint32(0),
      limits.getUint32(4),
    );
    try {
      return SyncKey(
        origin: base64Encode(origin),
        key: base64Encode(key.extractBytes()),
      );
    } finally {
      key.dispose();
    }
  }

  /// Ob [file] mit einem Hauptpasswort verschlüsselt ist.
  bool isSealed(Uint8List file) {
    try {
      _originOf(file);
      return true;
    } on VaultOpenException {
      return false;
    }
  }

  /// Ob [key] aus demselben Hauptpasswort entstanden sein kann wie die Datei.
  bool matches(Uint8List sealed, SyncKey key) =>
      base64Encode(_originOf(sealed)) == key.origin;

  /// Aufwand und Salz, mit denen der Schlüssel der Datei entstanden ist.
  Uint8List _originOf(Uint8List sealed) {
    if (sealed.length < _headerLength + _aead.aBytes) {
      throw const VaultOpenException();
    }
    for (var i = 0; i < _magic.length; i++) {
      if (sealed[i] != _magic[i]) throw const VaultOpenException();
    }
    final limits = ByteData.sublistView(sealed, 4, 12);
    final opsLimit = limits.getUint32(0);
    final memLimit = limits.getUint32(4);
    final pwhash = _sodium.crypto.pwhash;
    if (opsLimit < pwhash.opsLimitMin ||
        opsLimit > _maxOpsLimit ||
        memLimit < pwhash.memLimitMin ||
        memLimit > _maxMemLimit) {
      throw const VaultOpenException();
    }
    return Uint8List.fromList(sealed.sublist(4, 12 + _saltBytes));
  }

  Uint8List seal(Uint8List plain, SyncKey key) => _encrypt(
    plain,
    base64Decode(key.key),
    [..._magic, ...base64Decode(key.origin)],
  );

  Uint8List open(Uint8List sealed, SyncKey key) {
    if (!matches(sealed, key)) throw const VaultOpenException();
    return _decrypt(sealed, base64Decode(key.key), 12 + _saltBytes);
  }

  /// Neuer zufälliger Geräteschlüssel.
  Uint8List newKey() => _sodium.randombytes.buf(_aead.keyBytes);

  Uint8List sealWithKey(Uint8List plain, Uint8List key) =>
      _encrypt(plain, key, _keyMagic);

  Uint8List openWithKey(Uint8List sealed, Uint8List key) {
    if (sealed.length < _keyMagic.length) throw const VaultOpenException();
    for (var i = 0; i < _keyMagic.length; i++) {
      if (sealed[i] != _keyMagic[i]) throw const VaultOpenException();
    }
    return _decrypt(sealed, key, _keyMagic.length);
  }

  /// Ergibt [prefix], eine neue Nonce und die Daten.
  Uint8List _encrypt(Uint8List plain, Uint8List key, List<int> prefix) {
    final nonce = _sodium.randombytes.buf(_aead.nonceBytes);
    final header = Uint8List.fromList([...prefix, ...nonce]);
    final secureKey = _sodium.secureCopy(key);
    try {
      final cipher = _aead.encrypt(
        message: plain,
        nonce: nonce,
        key: secureKey,
        additionalData: header,
      );
      return Uint8List.fromList([...header, ...cipher]);
    } finally {
      secureKey.dispose();
    }
  }

  Uint8List _decrypt(Uint8List sealed, Uint8List key, int prefixLength) {
    final headerLength = prefixLength + _aead.nonceBytes;
    if (key.length != _aead.keyBytes ||
        sealed.length < headerLength + _aead.aBytes) {
      throw const VaultOpenException();
    }
    final secureKey = _sodium.secureCopy(key);
    try {
      return _aead.decrypt(
        cipherText: Uint8List.sublistView(sealed, headerLength),
        nonce: Uint8List.sublistView(sealed, prefixLength, headerLength),
        key: secureKey,
        additionalData: Uint8List.sublistView(sealed, 0, headerLength),
      );
    } on SodiumException {
      throw const VaultOpenException();
    } finally {
      secureKey.dispose();
    }
  }

  // Läuft im Hintergrund, sonst steht die Oberfläche kurz still.
  Future<SecureKey> _deriveKey(
    String password,
    Uint8List salt,
    int opsLimit,
    int memLimit,
  ) => _sodium.runIsolated(
    _derivation(
      _sodium,
      password: password,
      salt: Uint8List.fromList(salt),
      opsLimit: opsLimit,
      memLimit: memLimit,
      outLen: _aead.keyBytes,
    ),
  );

  // Eigene Funktion, damit der Isolate nur diese Werte erhält und nicht `this`.
  static SodiumIsolateCallback<SecureKey> _derivation(
    SodiumSumo sodium, {
    required String password,
    required Uint8List salt,
    required int opsLimit,
    required int memLimit,
    required int outLen,
  }) =>
      (_, _) => sodium.crypto.pwhash.callStr(
        outLen: outLen,
        password: password,
        salt: salt,
        opsLimit: opsLimit,
        memLimit: memLimit,
        alg: CryptoPwhashAlgorithm.argon2id13,
      );
}
