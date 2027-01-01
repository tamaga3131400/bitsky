// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vault_crypto.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(vaultCrypto)
final vaultCryptoProvider = VaultCryptoProvider._();

final class VaultCryptoProvider
    extends
        $FunctionalProvider<
          AsyncValue<VaultCrypto>,
          VaultCrypto,
          FutureOr<VaultCrypto>
        >
    with $FutureModifier<VaultCrypto>, $FutureProvider<VaultCrypto> {
  VaultCryptoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'vaultCryptoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$vaultCryptoHash();

  @$internal
  @override
  $FutureProviderElement<VaultCrypto> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<VaultCrypto> create(Ref ref) {
    return vaultCrypto(ref);
  }
}

String _$vaultCryptoHash() => r'c3bf61bd3ac009b6e2b6527f1b8fd51c87f3db1b';
