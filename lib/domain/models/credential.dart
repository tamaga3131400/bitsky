import 'package:freezed_annotation/freezed_annotation.dart';

part 'credential.freezed.dart';

/// Womit sich die App an einem Server anmeldet.
@freezed
sealed class Credential with _$Credential {
  const factory password(String password) = PasswordCredential;

  const factory key(String pem, {String? passphrase}) = KeyCredential;

  const new _();

  /// Nie Geheimnisse ausgeben, auch nicht versehentlich über ein Protokoll.
  @override
  String toString() => 'Credential(***)';
}
