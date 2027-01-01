// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_lock.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(deviceLock)
final deviceLockProvider = DeviceLockProvider._();

final class DeviceLockProvider
    extends $FunctionalProvider<DeviceLock, DeviceLock, DeviceLock>
    with $Provider<DeviceLock> {
  DeviceLockProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceLockProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceLockHash();

  @$internal
  @override
  $ProviderElement<DeviceLock> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DeviceLock create(Ref ref) {
    return deviceLock(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeviceLock value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeviceLock>(value),
    );
  }
}

String _$deviceLockHash() => r'c9466a52189af5cccbb0e5823c556612df8ff3dc';
