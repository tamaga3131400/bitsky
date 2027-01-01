import 'package:freezed_annotation/freezed_annotation.dart';

part 'command.freezed.dart';
part 'command.g.dart';

/// Ein Befehl zum Einfügen, mitgeliefert oder selbst angelegt.
@freezed
abstract class Command with _$Command {
  const factory({
    required String id,
    required String title,

    /// Darf Platzhalter wie `{{container}}` enthalten.
    required String text,
    @Default('') String hint,

    /// Ändert oder löscht etwas, die App fragt vor dem Ausführen nach.
    @Default(false) bool changes,

    /// Gehört ins Terminal des Macs, nicht auf den Server.
    @Default(false) bool forMac,
  }) = _Command;

  factory fromJson(Map<String, dynamic> json) => _$CommandFromJson(json);
}

/// Mitgelieferte Befehle zu einem Thema.
@freezed
abstract class CommandPack with _$CommandPack {
  const factory({
    required String id,
    required String title,
    required List<Command> commands,
  }) = _CommandPack;
}
