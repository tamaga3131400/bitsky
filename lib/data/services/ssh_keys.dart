import 'dart:convert';
import 'dart:isolate';

import 'package:bitsky/data/services/ppk_key.dart';
import 'package:bitsky/data/services/ssh_service.dart';
import 'package:bitsky/domain/models/ssh_key.dart';
import 'package:dartssh2/dartssh2.dart';
import 'package:sodium/sodium_sumo.dart';

/// Was sich ohne Passphrase über einen privaten Schlüssel sagen lässt.
enum PemState { open, locked, unusable }

PemState inspectPem(String pem) {
  try {
    if (PpkKey.isPpk(pem)) {
      return PpkKey.parse(pem).isLocked ? PemState.locked : PemState.open;
    }
    return SSHKeyPair.isEncryptedPem(pem) ? PemState.locked : PemState.open;
  } on Object {
    return PemState.unusable;
  }
}

List<SSHKeyPair> _open(String pem, [String? passphrase]) => PpkKey.isPpk(pem)
    ? [PpkKey.parse(pem).open(passphrase)]
    : SSHKeyPair.fromPem(pem, passphrase);

/// Öffnet einen privaten Schlüssel. Wirft [SshException], wenn das nicht geht.
Future<List<SSHKeyPair>> openPem(String pem, String? passphrase) async {
  switch (inspectPem(pem)) {
    case PemState.unusable:
      throw const SshException(SshFailure.badKey);
    case PemState.locked when passphrase == null:
      throw const SshException(SshFailure.passphraseNeeded);
    case PemState.locked:
      try {
        // Das Entsperren rechnet absichtlich lange.
        return await Isolate.run(() => _open(pem, passphrase));
      } on Object {
        throw const SshException(SshFailure.wrongPassphrase);
      }
    case PemState.open:
      try {
        return _open(pem);
      } on Object {
        throw const SshException(SshFailure.badKey);
      }
  }
}

/// Erstellt einen neuen privaten Schlüssel (Ed25519) im OpenSSH-Format.
Future<String> createPem(String name) async {
  final sodium = await SodiumSumoInit.init();
  final pair = sodium.crypto.sign.keyPair();
  try {
    return pair.secretKey.runUnlockedSync<String>(
      (secret) =>
          OpenSSHEd25519KeyPair(pair.publicKey, secret, _comment(name)).toPem(),
    );
  } finally {
    pair.dispose();
  }
}

/// Der öffentliche Teil als eine Zeile für `authorized_keys`. Wirft
/// [SshException], wenn sich der private Schlüssel nicht öffnen lässt.
Future<String> publicKeyLine(SshKey key) async {
  final pair = (await openPem(key.pem, key.passphrase)).first;
  final encoded = base64Encode(pair.toPublicKey().encode());
  return '${pair.name} $encoded ${_comment(key.name)}';
}

/// Trägt [publicKey] auf dem Server ein, ohne vorhandene Zeilen zu ändern.
///
/// Der Zeilenumbruch davor ist wichtig: Endet die Datei ohne einen, hinge der
/// neue Schlüssel sonst am letzten und wäre wirkungslos. `umask` gilt nur in
/// der Klammer und schützt neu angelegte Dateien.
String installCommand(String publicKey) =>
    '(umask 077; mkdir -p ~/.ssh && '
    "printf '\\n%s\\n' '$publicKey' >> ~/.ssh/authorized_keys)";

/// Nur Zeichen, die in `authorized_keys` und in der Shell harmlos sind.
String _comment(String name) =>
    name.trim().replaceAll(RegExp(r'[^\p{L}\p{N}.@_-]+', unicode: true), '-');
