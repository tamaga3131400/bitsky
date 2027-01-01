import 'package:bitsky/domain/models/port_rule.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'server.freezed.dart';
part 'server.g.dart';

/// Symbol auf der Serverkarte.
enum ServerIcon { web, mail, database, backup, media, code, cloud, server }

/// Ein gespeicherter Server.
@freezed
abstract class Server with _$Server {
  const factory({
    required String id,
    required String name,
    required String host,
    required String user,
    @Default(22) int port,
    @Default('') String group,
    @Default(ServerIcon.server) ServerIcon icon,

    /// Die Sitzung läuft auf dem Server in `tmux` weiter, wenn die Verbindung
    /// abreißt.
    @Default(false) bool tmux,

    /// Server, über den dieser erreicht wird, wie `ssh -J`.
    String? jumpId,
    @Default([]) List<PortRule> ports,
  }) = _Server;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$ServerFromJson(json);

  /// `user@host`, mit Port nur wenn er vom Standard abweicht.
  String get address => port == 22 ? '$user@$host' : '$user@$host:$port';

  /// Gleiche Adresse, gleicher Port und gleicher Benutzer.
  bool sameTarget(Server other) =>
      host.toLowerCase() == other.host.toLowerCase() &&
      port == other.port &&
      user == other.user;
}
