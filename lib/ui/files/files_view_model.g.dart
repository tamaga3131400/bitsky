// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'files_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Die Dateien des Servers in einem Tab. Läuft weiter, wenn der Tab gerade
/// etwas anderes zeigt.

@ProviderFor(FilesViewModel)
final filesViewModelProvider = FilesViewModelFamily._();

/// Die Dateien des Servers in einem Tab. Läuft weiter, wenn der Tab gerade
/// etwas anderes zeigt.
final class FilesViewModelProvider
    extends $NotifierProvider<FilesViewModel, FilesState> {
  /// Die Dateien des Servers in einem Tab. Läuft weiter, wenn der Tab gerade
  /// etwas anderes zeigt.
  FilesViewModelProvider._({
    required FilesViewModelFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'filesViewModelProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$filesViewModelHash();

  @override
  String toString() {
    return r'filesViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  FilesViewModel create() => FilesViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FilesState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FilesState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is FilesViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$filesViewModelHash() => r'c665d27ac08df45385f7e8dcb4ba4923afe7cb28';

/// Die Dateien des Servers in einem Tab. Läuft weiter, wenn der Tab gerade
/// etwas anderes zeigt.

final class FilesViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          FilesViewModel,
          FilesState,
          FilesState,
          FilesState,
          int
        > {
  FilesViewModelFamily._()
    : super(
        retry: null,
        name: r'filesViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  /// Die Dateien des Servers in einem Tab. Läuft weiter, wenn der Tab gerade
  /// etwas anderes zeigt.

  FilesViewModelProvider call(int tabId) =>
      FilesViewModelProvider._(argument: tabId, from: this);

  @override
  String toString() => r'filesViewModelProvider';
}

/// Die Dateien des Servers in einem Tab. Läuft weiter, wenn der Tab gerade
/// etwas anderes zeigt.

abstract class _$FilesViewModel extends $Notifier<FilesState> {
  late final _$args = ref.$arg as int;
  int get tabId => _$args;

  FilesState build(int tabId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<FilesState, FilesState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FilesState, FilesState>,
              FilesState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
