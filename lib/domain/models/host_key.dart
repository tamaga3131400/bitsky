import 'package:freezed_annotation/freezed_annotation.dart';

part 'host_key.freezed.dart';
part 'host_key.g.dart';

/// Schlüssel, mit dem sich ein Server ausweist.
@freezed
abstract class HostKey with _$HostKey {
  const factory({
    required String host,
    required int port,

    /// Art des Schlüssels, z. B. `ssh-ed25519` oder `ssh-rsa`.
    required String type,

    /// `SHA256:` und der Wert ohne `=` am Ende, wie bei OpenSSH.
    required String fingerprint,
  }) = _HostKey;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$HostKeyFromJson(json);

  /// RSA-Schlüssel heißen je nach Signatur anders, es ist derselbe Schlüssel.
  static String normalizeType(String type) =>
      type.startsWith('rsa-sha2-') ? 'ssh-rsa' : type;

  bool isFor(String host, int port) =>
      this.port == port && this.host.toLowerCase() == host.toLowerCase();
}

enum HostKeyStatus { known, unknown, changed }
