// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_files.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(deviceFiles)
final deviceFilesProvider = DeviceFilesProvider._();

final class DeviceFilesProvider
    extends $FunctionalProvider<DeviceFiles, DeviceFiles, DeviceFiles>
    with $Provider<DeviceFiles> {
  DeviceFilesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceFilesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceFilesHash();

  @$internal
  @override
  $ProviderElement<DeviceFiles> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DeviceFiles create(Ref ref) {
    return deviceFiles(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeviceFiles value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeviceFiles>(value),
    );
  }
}

String _$deviceFilesHash() => r'ac2261dc84ae18770fed2862b05d1e9e79e385ba';
