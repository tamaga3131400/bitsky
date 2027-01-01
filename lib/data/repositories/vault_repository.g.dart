// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vault_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Einzige Quelle für Server, Schlüssel und Einstellungen. Jede Änderung wird
/// sofort gespeichert.

@ProviderFor(VaultRepository)
final vaultRepositoryProvider = VaultRepositoryProvider._();

/// Einzige Quelle für Server, Schlüssel und Einstellungen. Jede Änderung wird
/// sofort gespeichert.
final class VaultRepositoryProvider
    extends $AsyncNotifierProvider<VaultRepository, VaultData> {
  /// Einzige Quelle für Server, Schlüssel und Einstellungen. Jede Änderung wird
  /// sofort gespeichert.
  VaultRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noRetry,
        name: r'vaultRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$vaultRepositoryHash();

  @$internal
  @override
  VaultRepository create() => VaultRepository();
}

String _$vaultRepositoryHash() => r'dada9df9acee5de3301cfa0cc198b4be42aa7ec8';

/// Einzige Quelle für Server, Schlüssel und Einstellungen. Jede Änderung wird
/// sofort gespeichert.

abstract class _$VaultRepository extends $AsyncNotifier<VaultData> {
  FutureOr<VaultData> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<VaultData>, VaultData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<VaultData>, VaultData>,
              AsyncValue<VaultData>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(servers)
final serversProvider = ServersProvider._();

final class ServersProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Server>>,
          List<Server>,
          FutureOr<List<Server>>
        >
    with $FutureModifier<List<Server>>, $FutureProvider<List<Server>> {
  ServersProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noRetry,
        name: r'serversProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serversHash();

  @$internal
  @override
  $FutureProviderElement<List<Server>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Server>> create(Ref ref) {
    return servers(ref);
  }
}

String _$serversHash() => r'2e63cd4136781cb194fc3cc96b5f59c7309649ad';
