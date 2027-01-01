// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ImportViewModel)
final importViewModelProvider = ImportViewModelProvider._();

final class ImportViewModelProvider
    extends $NotifierProvider<ImportViewModel, ImportState> {
  ImportViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'importViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$importViewModelHash();

  @$internal
  @override
  ImportViewModel create() => ImportViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ImportState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ImportState>(value),
    );
  }
}

String _$importViewModelHash() => r'f8cc771742abf1dceed66df7f26c1a07c585db9e';

abstract class _$ImportViewModel extends $Notifier<ImportState> {
  ImportState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ImportState, ImportState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ImportState, ImportState>,
              ImportState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
