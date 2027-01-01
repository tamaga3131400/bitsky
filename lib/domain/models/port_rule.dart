import 'package:freezed_annotation/freezed_annotation.dart';

part 'port_rule.freezed.dart';
part 'port_rule.g.dart';

/// Holt einen Dienst des Servers auf dieses Gerät, wie `ssh -L`.
@freezed
abstract class PortRule with _$PortRule {
  const factory({
    required String id,

    /// Port auf diesem Gerät.
    required int localPort,

    /// Port des Dienstes.
    required int port,

    /// Adresse des Dienstes, vom Server aus gesehen.
    @Default('localhost') String host,
    @Default('') String name,

    /// Startet, sobald der Server verbunden ist.
    @Default(true) bool enabled,
  }) = _PortRule;

  const new _();

  factory fromJson(Map<String, dynamic> json) => _$PortRuleFromJson(json);

  String get target => '$host:$port';
  String get localAddress => '127.0.0.1:$localPort';

  /// Ports unter 1024 gehören dem System, dort darf eine App nicht lauschen.
  static int suggestLocalPort(int port) => port < 1024 ? port + 8000 : port;
}
