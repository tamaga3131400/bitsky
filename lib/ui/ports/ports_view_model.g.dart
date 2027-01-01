// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ports_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Hält die eingeschalteten Ports aller verbundenen Server offen. Mehrere Tabs
/// eines Servers teilen sich einen Port, denn er lässt sich nur einmal öffnen.
///
/// Der Zustand nennt den Status je Regel-ID.

@ProviderFor(PortsViewModel)
final portsViewModelProvider = PortsViewModelProvider._();

/// Hält die eingeschalteten Ports aller verbundenen Server offen. Mehrere Tabs
/// eines Servers teilen sich einen Port, denn er lässt sich nur einmal öffnen.
///
/// Der Zustand nennt den Status je Regel-ID.
final class PortsViewModelProvider
    extends $NotifierProvider<PortsViewModel, Map<String, PortStatus>> {
  /// Hält die eingeschalteten Ports aller verbundenen Server offen. Mehrere Tabs
  /// eines Servers teilen sich einen Port, denn er lässt sich nur einmal öffnen.
  ///
  /// Der Zustand nennt den Status je Regel-ID.
  PortsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'portsViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$portsViewModelHash();

  @$internal
  @override
  PortsViewModel create() => PortsViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<String, PortStatus> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<String, PortStatus>>(value),
    );
  }
}

String _$portsViewModelHash() => r'5dfc38db1c9e1a5ce8093fe080a1c70a7f351b45';

/// Hält die eingeschalteten Ports aller verbundenen Server offen. Mehrere Tabs
/// eines Servers teilen sich einen Port, denn er lässt sich nur einmal öffnen.
///
/// Der Zustand nennt den Status je Regel-ID.

abstract class _$PortsViewModel extends $Notifier<Map<String, PortStatus>> {
  Map<String, PortStatus> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<Map<String, PortStatus>, Map<String, PortStatus>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Map<String, PortStatus>, Map<String, PortStatus>>,
              Map<String, PortStatus>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

/// Die Ports eines Servers mit ihrem Status.

@ProviderFor(portEntries)
final portEntriesProvider = PortEntriesFamily._();

/// Die Ports eines Servers mit ihrem Status.

final class PortEntriesProvider
    extends
        $FunctionalProvider<List<PortEntry>, List<PortEntry>, List<PortEntry>>
    with $Provider<List<PortEntry>> {
  /// Die Ports eines Servers mit ihrem Status.
  PortEntriesProvider._({
    required PortEntriesFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'portEntriesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$portEntriesHash();

  @override
  String toString() {
    return r'portEntriesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<List<PortEntry>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<PortEntry> create(Ref ref) {
    final argument = this.argument as String;
    return portEntries(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<PortEntry> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<PortEntry>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PortEntriesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$portEntriesHash() => r'54e41cdad58f61c84e515fc23f887166490321bc';

/// Die Ports eines Servers mit ihrem Status.

final class PortEntriesFamily extends $Family
    with $FunctionalFamilyOverride<List<PortEntry>, String> {
  PortEntriesFamily._()
    : super(
        retry: null,
        name: r'portEntriesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Die Ports eines Servers mit ihrem Status.

  PortEntriesProvider call(String serverId) =>
      PortEntriesProvider._(argument: serverId, from: this);

  @override
  String toString() => r'portEntriesProvider';
}
