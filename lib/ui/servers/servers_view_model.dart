import 'package:bitsky/data/repositories/vault_repository.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/ui/session/sessions_view_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'servers_view_model.freezed.dart';
part 'servers_view_model.g.dart';

@freezed
abstract class ServerCardData with _$ServerCardData {
  const factory({required Server server, @Default([]) List<SessionTab> tabs}) =
      _ServerCardData;

  const new _();

  /// Der Tab, dessen Zustand am meisten zählt: lieber verbunden als getrennt.
  SessionTab? get main => tabs.isEmpty
      ? null
      : tabs.reduce((a, b) => b.activity!.index < a.activity!.index ? b : a);
}

/// Ein Abschnitt der Startseite. [group] ist `null` für offene Server.
@freezed
abstract class ServerSection with _$ServerSection {
  const factory({required String? group, required List<ServerCardData> cards}) =
      _ServerSection;
}

@riverpod
class ServerSearch extends _$ServerSearch {
  @override
  String build() => '';

  // Methode statt Setter, damit alle ViewModels gleich bedient werden.
  // ignore: use_setters_to_change_properties
  void update(String query) => state = query;
}

/// Offene Server zuerst, danach nach Gruppen. Die Suche filtert beides.
@riverpod
Future<List<ServerSection>> serverSections(Ref ref) async {
  final query = ref.watch(serverSearchProvider).trim().toLowerCase();
  final sessions = ref.watch(sessionsViewModelProvider);
  final servers = await ref.watch(serversProvider.future);

  final open = <ServerCardData>[];
  final groups = <String, List<ServerCardData>>{};
  for (final server in servers) {
    final text = '${server.name} ${server.host} ${server.user} ${server.group}';
    if (!text.toLowerCase().contains(query)) continue;
    final card = ServerCardData(
      server: server,
      tabs: sessions.openFor(server.id),
    );
    if (card.tabs.isNotEmpty) {
      open.add(card);
    } else {
      groups.putIfAbsent(server.group, () => []).add(card);
    }
  }
  return [
    if (open.isNotEmpty) ServerSection(group: null, cards: open),
    for (final MapEntry(:key, :value) in groups.entries)
      ServerSection(group: key, cards: value),
  ];
}
