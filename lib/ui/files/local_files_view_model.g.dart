// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_files_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Die Spalte „Dieser Mac“, gemeinsam für alle Tabs.

@ProviderFor(LocalFilesViewModel)
final localFilesViewModelProvider = LocalFilesViewModelProvider._();

/// Die Spalte „Dieser Mac“, gemeinsam für alle Tabs.
final class LocalFilesViewModelProvider
    extends $NotifierProvider<LocalFilesViewModel, LocalFilesState> {
  /// Die Spalte „Dieser Mac“, gemeinsam für alle Tabs.
  LocalFilesViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'localFilesViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$localFilesViewModelHash();

  @$internal
  @override
  LocalFilesViewModel create() => LocalFilesViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LocalFilesState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LocalFilesState>(value),
    );
  }
}

String _$localFilesViewModelHash() =>
    r'd044d2e1ae41528925dfa75f5f82ca1b4d97604f';

/// Die Spalte „Dieser Mac“, gemeinsam für alle Tabs.

abstract class _$LocalFilesViewModel extends $Notifier<LocalFilesState> {
  LocalFilesState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LocalFilesState, LocalFilesState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LocalFilesState, LocalFilesState>,
              LocalFilesState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
