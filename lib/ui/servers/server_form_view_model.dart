import 'package:bitsky/data/repositories/vault_repository.dart';
import 'package:bitsky/domain/models/server.dart';
import 'package:bitsky/domain/models/server_login.dart';
import 'package:bitsky/domain/models/ssh_key.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'server_form_view_model.freezed.dart';
part 'server_form_view_model.g.dart';

@freezed
abstract class ServerFormData with _$ServerFormData {
  const factory({
    /// `null` bei einem neuen Server.
    required Server? server,
    required ServerLogin? login,
    required List<SshKey> keys,
    required List<String> groups,
    required bool hasHostKey,

    /// Als Sprungserver möglich, ohne dass ein Kreis entsteht.
    required List<Server> jumpServers,

    /// So viele Server werden über diesen erreicht.
    required int reachedThrough,
  }) = _ServerFormData;
}

@riverpod
class ServerFormViewModel extends _$ServerFormViewModel {
  @override
  Future<ServerFormData> build(String? serverId) async {
    final vault = await ref.watch(vaultRepositoryProvider.future);
    final server = serverId == null ? null : vault.serverById(serverId);
    final behind = {
      if (serverId != null)
        for (final other in vault.reachedThrough(serverId)) other.id,
    };
    return ServerFormData(
      server: server,
      login: vault.logins[serverId],
      keys: vault.keys,
      groups: {
        for (final server in vault.servers)
          if (server.group.isNotEmpty) server.group,
      }.toList()..sort(),
      hasHostKey:
          server != null &&
          vault.hostKeysOf(server.host, server.port).isNotEmpty,
      jumpServers: [
        for (final other in vault.servers)
          if (other.id != serverId && !behind.contains(other.id)) other,
      ],
      reachedThrough: behind.length,
    );
  }

  /// [password] `null` lässt ein schon gespeichertes Passwort unverändert.
  Future<void> save(
    Server server, {
    required String? password,
    required String? keyId,
  }) async {
    final old = (await future).login;
    final login = keyId != null
        ? ServerLogin.key(keyId)
        : password != null
        ? ServerLogin.password(password)
        : old is PasswordLogin
        ? old
        : null;
    await _vault.saveServer(server, login);
  }

  Future<void> delete() async {
    final server = (await future).server;
    if (server != null) await _vault.deleteServer(server.id);
  }

  Future<void> forgetHostKey() async {
    final server = (await future).server;
    if (server != null) await _vault.forgetHostKeys(server.host, server.port);
  }

  VaultRepository get _vault => ref.read(vaultRepositoryProvider.notifier);
}
