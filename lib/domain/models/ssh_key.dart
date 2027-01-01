import 'package:freezed_annotation/freezed_annotation.dart';

part 'ssh_key.freezed.dart';
part 'ssh_key.g.dart';

/// Ein privater Schlüssel, den mehrere Server benutzen können.
@freezed
abstract class SshKey with _$SshKey {
  const factory({
    required String id,
    required String name,
    required String pem,

    /// Fehlt sie bei einem geschützten Schlüssel, fragt die App danach.
    String? passphrase,
  }) = _SshKey;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$SshKeyFromJson(json);

  /// Nie Geheimnisse ausgeben, auch nicht versehentlich über ein Protokoll.
  @override
  String toString() => 'SshKey($name, ***)';
}
