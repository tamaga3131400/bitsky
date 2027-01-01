import 'dart:convert';
import 'dart:typed_data';

import 'package:dartssh2/dartssh2.dart';
import 'package:pointycastle/export.dart';

/// Ein privater Schlüssel im Format von PuTTY (`.ppk`), Version 2 und 3.
///
/// Der Aufbau steht im Anhang C der PuTTY-Anleitung.
class PpkKey {
  new _(this._version, this._fields, this._public, this._private);

  /// Wirft eine [FormatException], wenn [text] kein lesbarer Schlüssel ist.
  factory parse(String text) {
    final lines = const LineSplitter().convert(text.trim());
    final fields = <String, String>{};
    final blocks = <String, Uint8List>{};
    for (var i = 0; i < lines.length; i++) {
      final split = lines[i].indexOf(':');
      if (split < 0) throw const FormatException('PPK');
      final name = lines[i].substring(0, split);
      final value = lines[i].substring(split + 1).trim();
      fields[name] = value;
      if (!name.endsWith('-Lines')) continue;
      final end = i + 1 + int.parse(value);
      if (end > lines.length) throw const FormatException('PPK');
      blocks[name] = base64Decode(lines.sublist(i + 1, end).join().trim());
      i = end - 1;
    }
    final version = int.tryParse(fields.keys.first.replaceFirst(_start, ''));
    final public = blocks['Public-Lines'];
    final private = blocks['Private-Lines'];
    if ((version != 2 && version != 3) || public == null || private == null) {
      throw const FormatException('PPK');
    }
    return PpkKey._(version!, fields, public, private);
  }

  static const _start = 'PuTTY-User-Key-File-';

  static bool isPpk(String text) => text.trimLeft().startsWith(_start);

  final int _version;
  final Map<String, String> _fields;
  final Uint8List _public;
  final Uint8List _private;

  String get _type => _fields.values.first;

  bool get isLocked => _fields['Encryption'] != 'none';

  /// Wirft eine [FormatException], wenn [passphrase] nicht stimmt oder die
  /// Datei beschädigt ist.
  SSHKeyPair open(String? passphrase) {
    final secret = utf8.encode(isLocked ? passphrase ?? '' : '');
    var plain = _private;
    Uint8List macKey;
    if (_version == 3) {
      macKey = Uint8List(0);
      if (isLocked) {
        final keys = _argon2(secret);
        plain = _decrypt(keys.sublist(0, 32), keys.sublist(32, 48));
        macKey = keys.sublist(48);
      }
    } else {
      macKey = _sha1([
        ...ascii.encode('putty-private-key-file-mac-key'),
        ...secret,
      ]);
      if (isLocked) {
        final key = Uint8List.fromList([
          ..._sha1([0, 0, 0, 0, ...secret]),
          ..._sha1([0, 0, 0, 1, ...secret]),
        ]);
        plain = _decrypt(key.sublist(0, 32), Uint8List(16));
      }
    }
    _checkMac(plain, macKey);
    return _toKeyPair(plain);
  }

  Uint8List _argon2(Uint8List secret) {
    int number(String name) => int.parse(_fields[name]!);
    final type = switch (_fields['Key-Derivation']) {
      'Argon2d' => Argon2Parameters.ARGON2_d,
      'Argon2i' => Argon2Parameters.ARGON2_i,
      'Argon2id' => Argon2Parameters.ARGON2_id,
      _ => throw const FormatException('PPK'),
    };
    final salt = _fields['Argon2-Salt']!;
    final derivator = Argon2BytesGenerator()
      ..init(
        Argon2Parameters(
          type,
          _hex(salt),
          desiredKeyLength: 80,
          iterations: number('Argon2-Passes'),
          memory: number('Argon2-Memory'),
          lanes: number('Argon2-Parallelism'),
        ),
      );
    return derivator.process(secret);
  }

  Uint8List _decrypt(Uint8List key, Uint8List iv) {
    if (_fields['Encryption'] != 'aes256-cbc' || _private.length % 16 != 0) {
      throw const FormatException('PPK');
    }
    final cipher = CBCBlockCipher(AESEngine())
      ..init(false, ParametersWithIV(KeyParameter(key), iv));
    final out = Uint8List(_private.length);
    for (var i = 0; i < out.length; i += 16) {
      cipher.processBlock(_private, i, out, i);
    }
    return out;
  }

  void _checkMac(Uint8List plain, Uint8List key) {
    final data = BytesBuilder();
    for (final part in [
      utf8.encode(_type),
      utf8.encode(_fields['Encryption']!),
      utf8.encode(_fields['Comment'] ?? ''),
      _public,
      plain,
    ]) {
      data
        ..add(Uint8List(4)..buffer.asByteData().setUint32(0, part.length))
        ..add(part);
    }
    final mac = HMac(_version == 3 ? SHA256Digest() : SHA1Digest(), 64)
      ..init(KeyParameter(key));
    final expected = mac.process(data.takeBytes());
    final actual = _hex(_fields['Private-MAC'] ?? '');
    var difference = expected.length ^ actual.length;
    for (var i = 0; i < expected.length && i < actual.length; i++) {
      difference |= expected[i] ^ actual[i];
    }
    if (difference != 0) throw const FormatException('PPK');
  }

  SSHKeyPair _toKeyPair(Uint8List plain) {
    final comment = _fields['Comment'] ?? '';
    final public = _Reader(_public)..string();
    final private = _Reader(plain);
    switch (_type) {
      case 'ssh-rsa':
        final e = public.number();
        final n = public.number();
        final d = private.number();
        final p = private.number();
        final q = private.number();
        return OpenSSHRsaKeyPair(n, e, d, private.number(), p, q, comment);
      case 'ssh-ed25519':
        final point = public.string();
        final seed = private.string();
        return OpenSSHEd25519KeyPair(
          point,
          Uint8List.fromList([...seed, ...point]),
          comment,
        );
      case 'ecdsa-sha2-nistp256' ||
          'ecdsa-sha2-nistp384' ||
          'ecdsa-sha2-nistp521':
        final curve = ascii.decode(public.string());
        return OpenSSHEcdsaKeyPair(
          curve,
          public.string(),
          private.number(),
          comment,
        );
      default:
        throw const FormatException('PPK');
    }
  }

  static Uint8List _sha1(List<int> data) =>
      SHA1Digest().process(Uint8List.fromList(data));

  static Uint8List _hex(String text) => Uint8List.fromList([
    for (var i = 0; i + 1 < text.length; i += 2)
      int.parse(text.substring(i, i + 2), radix: 16),
  ]);
}

/// Liest Zeichenketten und Zahlen mit vorangestellter Länge.
class _Reader {
  new(this._data);

  final Uint8List _data;
  int _position = 0;

  Uint8List string() {
    if (_position + 4 > _data.length) throw const FormatException('PPK');
    final length = ByteData.sublistView(_data).getUint32(_position);
    final start = _position + 4;
    if (start + length > _data.length) throw const FormatException('PPK');
    _position = start + length;
    return _data.sublist(start, _position);
  }

  BigInt number() => string().fold(
    BigInt.zero,
    (value, byte) => (value << 8) | BigInt.from(byte),
  );
}
