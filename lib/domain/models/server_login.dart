import 'package:freezed_annotation/freezed_annotation.dart';

part 'server_login.freezed.dart';
part 'server_login.g.dart';

/// Gespeicherte Anmeldung eines Servers. Schlüssel liegen getrennt, weil
/// mehrere Server denselben benutzen können.
@freezed
sealed class ServerLogin with _$ServerLogin {
  const factory password(String password) = PasswordLogin;

  const factory key(String keyId) = KeyLogin;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$ServerLoginFromJson(json);

  @override
  String toString() => 'ServerLogin(***)';
}
