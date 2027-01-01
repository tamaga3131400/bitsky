// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vault_storage.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(vaultStorage)
final vaultStorageProvider = VaultStorageProvider._();

final class VaultStorageProvider
    extends $FunctionalProvider<VaultStorage, VaultStorage, VaultStorage>
    with $Provider<VaultStorage> {
  VaultStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'vaultStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$vaultStorageHash();

  @$internal
  @override
  $ProviderElement<VaultStorage> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  VaultStorage create(Ref ref) {
    return vaultStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VaultStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VaultStorage>(value),
    );
  }
}

String _$vaultStorageHash() => r'101ac73098e0807092df8b01d9444c67cbdd9fb7';
