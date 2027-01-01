import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:bitsky/data/services/vault_crypto.dart';
import 'package:bitsky/domain/models/vault_data.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:sodium/sodium_sumo.dart';

part 'vault_storage.g.dart';

/// Legt den Tresor dauerhaft ab.
abstract interface class VaultStorage {
  /// Wirft [VaultOpenException], wenn ein vorhandener Tresor nicht lesbar ist.
  Future<VaultData> load();

  Future<void> save(VaultData data);

  /// Legt einen nicht lesbaren Tresor beiseite, statt ihn zu löschen.
  Future<void> setAside();
}

/// Eine verschlüsselte Datei. Ihr Schlüssel liegt im Schlüsselbund (iOS, Mac)
/// oder im Keystore (Android).
class EncryptedVaultStorage implements VaultStorage {
  new({
    this.directory = getApplicationSupportDirectory,
    this.sodium = SodiumSumoInit.init,
    this.keyName = 'vault_key',
  });

  final Future<Directory> Function() directory;
  final FutureOr<SodiumSumo> Function() sodium;
  final String keyName;

  static const _secureStorage = FlutterSecureStorage(
    // Ohne diese Angabe löscht Android bei einem Lesefehler den Schlüssel, und
    // der Tresor wäre verloren.
    aOptions: AndroidOptions(resetOnError: false),
    // Der neuere Schlüsselbund braucht ein Provisioning-Profil.
    mOptions: MacOsOptions(usesDataProtectionKeychain: false),
  );

  /// Räumt nach dem Gerätetest auf.
  @visibleForTesting
  static Future<void> deleteKey(String name) =>
      _secureStorage.delete(key: name);

  VaultCrypto? _crypto;

  /// Erst gesetzt, wenn der Tresor gelesen wurde. So überschreibt [save] nie
  /// eine Datei, die [load] nicht öffnen konnte.
  Uint8List? _key;

  Future<File> _file() async => File('${(await directory()).path}/vault.bin');

  @override
  Future<VaultData> load() async {
    final crypto = _crypto ??= VaultCrypto(await sodium());
    final file = await _file();
    final stored = await _secureStorage.read(key: keyName);

    if (!file.existsSync()) {
      if (stored != null) {
        _key = base64Decode(stored);
      } else {
        final key = crypto.newKey();
        await _secureStorage.write(key: keyName, value: base64Encode(key));
        _key = key;
      }
      return const VaultData();
    }

    if (stored == null) throw const VaultOpenException();
    try {
      final key = base64Decode(stored);
      final plain = crypto.openWithKey(await file.readAsBytes(), key);
      final json = jsonDecode(utf8.decode(plain)) as Map<String, dynamic>;
      // Von einer neueren App geschrieben: nicht anfassen.
      if ((json['version'] as int) > VaultData.currentVersion) {
        throw const VaultOpenException();
      }
      final data = VaultData.fromJson(json);
      _key = key;
      return data;
    } on FormatException {
      throw const VaultOpenException();
    }
  }

  @override
  Future<void> save(VaultData data) async {
    final key = _key;
    if (key == null) throw StateError('Tresor wurde noch nicht gelesen');
    final file = await _file();
    await file.parent.create(recursive: true);
    // Erst vollständig schreiben, dann austauschen. Bricht es ab, bleibt der
    // alte Stand erhalten.
    final temporary = File('${file.path}.neu');
    await temporary.writeAsBytes(
      _crypto!.sealWithKey(utf8.encode(jsonEncode(data)), key),
      flush: true,
    );
    await temporary.rename(file.path);
  }

  @override
  Future<void> setAside() async {
    final file = await _file();
    if (!file.existsSync()) return;
    final stamp = DateTime.now().millisecondsSinceEpoch;
    await file.rename('${file.path}.$stamp.alt');
  }
}

/// Hält alles nur im Speicher, für Tests und die Vorführung mit Beispielen.
class MemoryVaultStorage implements VaultStorage {
  new([this.data = const VaultData()]);

  VaultData data;

  @override
  Future<VaultData> load() async => data;

  @override
  Future<void> save(VaultData data) async => this.data = data;

  @override
  Future<void> setAside() async => data = const VaultData();
}

@Riverpod(keepAlive: true)
VaultStorage vaultStorage(Ref ref) => EncryptedVaultStorage();
