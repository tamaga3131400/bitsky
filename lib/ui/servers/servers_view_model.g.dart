// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'servers_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ServerSearch)
final serverSearchProvider = ServerSearchProvider._();

final class ServerSearchProvider
    extends $NotifierProvider<ServerSearch, String> {
  ServerSearchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serverSearchProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serverSearchHash();

  @$internal
  @override
  ServerSearch create() => ServerSearch();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$serverSearchHash() => r'fd3dea8efafed7b992edd71975e55d8050a946a0';

abstract class _$ServerSearch extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Offene Server zuerst, danach nach Gruppen. Die Suche filtert beides.

@ProviderFor(serverSections)
final serverSectionsProvider = ServerSectionsProvider._();

/// Offene Server zuerst, danach nach Gruppen. Die Suche filtert beides.

final class ServerSectionsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ServerSection>>,
          List<ServerSection>,
          FutureOr<List<ServerSection>>
        >
    with
        $FutureModifier<List<ServerSection>>,
        $FutureProvider<List<ServerSection>> {
  /// Offene Server zuerst, danach nach Gruppen. Die Suche filtert beides.
  ServerSectionsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serverSectionsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serverSectionsHash();

  @$internal
  @override
  $FutureProviderElement<List<ServerSection>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ServerSection>> create(Ref ref) {
    return serverSections(ref);
  }
}

String _$serverSectionsHash() => r'052ba6b20db76530e1d0c46e2db244ea7feb5d8a';
