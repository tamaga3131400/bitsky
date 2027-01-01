// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'keys_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(KeysViewModel)
final keysViewModelProvider = KeysViewModelProvider._();

final class KeysViewModelProvider
    extends $AsyncNotifierProvider<KeysViewModel, List<KeyEntry>> {
  KeysViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'keysViewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$keysViewModelHash();

  @$internal
  @override
  KeysViewModel create() => KeysViewModel();
}

String _$keysViewModelHash() => r'48c00a99a1f4ba42e0f79f4258e574797f98c85e';

abstract class _$KeysViewModel extends $AsyncNotifier<List<KeyEntry>> {
  FutureOr<List<KeyEntry>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<KeyEntry>>, List<KeyEntry>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<KeyEntry>>, List<KeyEntry>>,
              AsyncValue<List<KeyEntry>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
