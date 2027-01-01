import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_key.freezed.dart';
part 'sync_key.g.dart';

/// Der Schlüssel, der aus dem Hauptpasswort entstanden ist. Das Passwort
/// selbst speichert die App nicht.
@freezed
abstract class SyncKey with _$SyncKey {
  const factory({
    /// Base64: wie der Schlüssel abgeleitet wurde. Steht so auch am Anfang der
    /// Datei, daran ist zu erkennen, ob er dazu passt.
    required String origin,

    /// Base64.
    required String key,
  }) = _SyncKey;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$SyncKeyFromJson(json);

  @override
  String toString() => 'SyncKey(***)';
}
