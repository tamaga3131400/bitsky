// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Gleicht diesen Tresor mit allen Speicherorten ab: beim Start, nach jeder
/// Änderung, beim Zurückkehren in die App und dazwischen regelmäßig.
///
/// Der Zustand hält je Server-ID fest, wie es dort zuletzt aussah.

@ProviderFor(SyncViewModel)
final syncViewModelProvider = SyncViewModelProvider._();

/// Gleicht diesen Tresor mit allen Speicherorten ab: beim Start, nach jeder
/// Änderung, beim Zurückkehren in die App und dazwischen regelmäßig.
///
/// Der Zustand hält je Server-ID fest, wie es dort zuletzt aussah.
final class SyncViewModelProvider
    extends $NotifierProvider<SyncViewModel, Map<String, PlaceStatus>> {
  /// Gleicht diesen Tresor mit allen Speicherorten ab: beim Start, nach jeder
  /// Änderung, beim Zurückkehren in die App und dazwischen regelmäßig.
  ///
  /// Der Zustand hält je Server-ID fest, wie es dort zuletzt aussah.
  SyncViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncViewModelHash();

  @$internal
  @override
  SyncViewModel create() => SyncViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, PlaceStatus> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, PlaceStatus>>(value),
    );
  }
}

String _$syncViewModelHash() => r'9fb74b6dc8de29cd8b450cf1a884e3d50ac2b60d';

/// Gleicht diesen Tresor mit allen Speicherorten ab: beim Start, nach jeder
/// Änderung, beim Zurückkehren in die App und dazwischen regelmäßig.
///
/// Der Zustand hält je Server-ID fest, wie es dort zuletzt aussah.

abstract class _$SyncViewModel extends $Notifier<Map<String, PlaceStatus>> {
  Map<String, PlaceStatus> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<Map<String, PlaceStatus>, Map<String, PlaceStatus>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Map<String, PlaceStatus>, Map<String, PlaceStatus>>,
              Map<String, PlaceStatus>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
