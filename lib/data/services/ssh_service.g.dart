// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ssh_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sshService)
final sshServiceProvider = SshServiceProvider._();

final class SshServiceProvider
    extends $FunctionalProvider<SshService, SshService, SshService>
    with $Provider<SshService> {
  SshServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sshServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sshServiceHash();

  @$internal
  @override
  $ProviderElement<SshService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SshService create(Ref ref) {
    return sshService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SshService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SshService>(value),
    );
  }
}

String _$sshServiceHash() => r'728a5e87bc9d860474c81352cd6d44c22fc07111';
