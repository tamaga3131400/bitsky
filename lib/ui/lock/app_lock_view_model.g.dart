// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_lock_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Ob gerade die Sperrseite zu sehen ist.

@ProviderFor(isLocked)
final isLockedProvider = IsLockedProvider._();

/// Ob gerade die Sperrseite zu sehen ist.

final class IsLockedProvider extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  /// Ob gerade die Sperrseite zu sehen ist.
  IsLockedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isLockedProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isLockedHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isLocked(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isLockedHash() => r'fd72ef845f733cecf3414d1c4dd1dfb5d725ace2';

/// Der Zustand sagt, ob der Mensch sich seit dem letzten Sperren ausgewiesen
/// hat. Verbindungen laufen unabhängig davon weiter.

@ProviderFor(AppLockViewModel)
final appLockViewModelProvider = AppLockViewModelProvider._();

/// Der Zustand sagt, ob der Mensch sich seit dem letzten Sperren ausgewiesen
/// hat. Verbindungen laufen unabhängig davon weiter.
final class AppLockViewModelProvider
    extends $NotifierProvider<AppLockViewModel, bool> {
  /// Der Zustand sagt, ob der Mensch sich seit dem letzten Sperren ausgewiesen
  /// hat. Verbindungen laufen unabhängig davon weiter.
  AppLockViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appLockViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appLockViewModelHash();

  @$internal
  @override
  AppLockViewModel create() => AppLockViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$appLockViewModelHash() => r'd2faa767968cf7e3778afabed04f0ee7ab295e5b';

/// Der Zustand sagt, ob der Mensch sich seit dem letzten Sperren ausgewiesen
/// hat. Verbindungen laufen unabhängig davon weiter.

abstract class _$AppLockViewModel extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
