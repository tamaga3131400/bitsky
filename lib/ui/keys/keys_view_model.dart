import 'dart:io';

import 'package:bitsky/data/importers/import_result.dart';
import 'package:bitsky/data/repositories/vault_repository.dart';
import 'package:bitsky/data/services/import_files.dart';
import 'package:bitsky/data/services/ssh_keys.dart';
import 'package:bitsky/data/services/ssh_service.dart';
import 'package:bitsky/domain/models/server_login.dart';
import 'package:bitsky/domain/models/ssh_key.dart';
import 'package:bitsky/domain/new_id.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'keys_view_model.g.dart';

typedef KeyEntry = ({SshKey key, bool locked, int usedBy});

typedef KeyFile = ({String name, String pem});

enum AddKeyProblem { notFound, unusable, wrongPassphrase }

@riverpod
class KeysViewModel extends _$KeysViewModel {
  @override
  Future<List<KeyEntry>> build() async {
    final vault = await ref.watch(vaultRepositoryProvider.future);
    return [
      for (final key in vault.keys)
        (
          key: key,
          locked: inspectPem(key.pem) == PemState.locked,
          usedBy: vault.logins.values
              .where((l) => l is KeyLogin && l.keyId == key.id)
              .length,
        ),
    ];
  }

  Future<KeyFile?> pickFile() async =>
      _firstKey(await ref.read(importFilePickerProvider).pickKey());

  /// Lädt die Datei an einem eingetippten Pfad. Beides ist `null`, wenn die
  /// App nachfragen musste und die Auswahl abgebrochen wurde.
  Future<(KeyFile?, AddKeyProblem?)> loadPath(String path) async {
    try {
      final files = await ref.read(importFilePickerProvider).readKey(path);
      return (_firstKey(files), null);
    } on FileSystemException {
      return (null, AddKeyProblem.notFound);
    }
  }

  /// Name und Inhalt der ersten Datei, die ein Schlüssel ist.
  static KeyFile? _firstKey(ImportFiles? files) {
    if (files == null || files.isEmpty) return null;
    final file =
        files.entries
            .where((f) => inspectPem(f.value) != PemState.unusable)
            .firstOrNull ??
        files.entries.first;
    return (name: file.key, pem: file.value);
  }

  /// Prüft den Schlüssel und speichert ihn. Gibt den gespeicherten Schlüssel
  /// oder den Grund zurück, warum es nicht geht.
  Future<(SshKey?, AddKeyProblem?)> add({
    required String name,
    required String pem,
    required String passphrase,
  }) async {
    // Beim Einfügen gehen Zeilenumbrüche am Rand leicht verloren.
    final text = '${pem.trim()}\n';
    final state = inspectPem(text);
    if (state == PemState.unusable) return (null, AddKeyProblem.unusable);
    if (state == PemState.locked && passphrase.isNotEmpty) {
      try {
        await openPem(text, passphrase);
      } on SshException {
        return (null, AddKeyProblem.wrongPassphrase);
      }
    }
    final key = SshKey(
      id: newId(),
      name: name.trim().isEmpty ? 'SSH' : name.trim(),
      pem: text,
      passphrase: state == PemState.locked && passphrase.isNotEmpty
          ? passphrase
          : null,
    );
    await ref.read(vaultRepositoryProvider.notifier).saveKey(key);
    return (key, null);
  }

  /// Erstellt einen neuen Schlüssel und speichert ihn im Tresor.
  Future<({SshKey key, String publicKey})> create(String name) async {
    final key = SshKey(
      id: newId(),
      name: name.trim(),
      pem: await createPem(name),
    );
    final publicKey = await publicKeyLine(key);
    await ref.read(vaultRepositoryProvider.notifier).saveKey(key);
    return (key: key, publicKey: publicKey);
  }

  Future<void> delete(String id) =>
      ref.read(vaultRepositoryProvider.notifier).deleteKey(id);
}
