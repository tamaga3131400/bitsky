// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'commands_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Selbst angelegte Befehle, nach Namen.

@ProviderFor(ownCommands)
final ownCommandsProvider = OwnCommandsProvider._();

/// Selbst angelegte Befehle, nach Namen.

final class OwnCommandsProvider
    extends $FunctionalProvider<List<Command>, List<Command>, List<Command>>
    with $Provider<List<Command>> {
  /// Selbst angelegte Befehle, nach Namen.
  OwnCommandsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ownCommandsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ownCommandsHash();

  @$internal
  @override
  $ProviderElement<List<Command>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Command> create(Ref ref) {
    return ownCommands(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Command> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Command>>(value),
    );
  }
}

String _$ownCommandsHash() => r'6e48a4bca11a788d333827a3e77447ee0ec5231b';

/// Die eingeschalteten Pakete.

@ProviderFor(activePacks)
final activePacksProvider = ActivePacksFamily._();

/// Die eingeschalteten Pakete.

final class ActivePacksProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CommandPack>>,
          List<CommandPack>,
          FutureOr<List<CommandPack>>
        >
    with
        $FutureModifier<List<CommandPack>>,
        $FutureProvider<List<CommandPack>> {
  /// Die eingeschalteten Pakete.
  ActivePacksProvider._({
    required ActivePacksFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'activePacksProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$activePacksHash();

  @override
  String toString() {
    return r'activePacksProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<CommandPack>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CommandPack>> create(Ref ref) {
    final argument = this.argument as String;
    return activePacks(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ActivePacksProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$activePacksHash() => r'79b97e76d8a46121a3577a776d1837f2e2679084';

/// Die eingeschalteten Pakete.

final class ActivePacksFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<CommandPack>>, String> {
  ActivePacksFamily._()
    : super(
        retry: null,
        name: r'activePacksProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Die eingeschalteten Pakete.

  ActivePacksProvider call(String language) =>
      ActivePacksProvider._(argument: language, from: this);

  @override
  String toString() => r'activePacksProvider';
}

/// Ob die Spalte mit den Befehlen neben dem Terminal offen ist.

@ProviderFor(CommandColumn)
final commandColumnProvider = CommandColumnProvider._();

/// Ob die Spalte mit den Befehlen neben dem Terminal offen ist.
final class CommandColumnProvider
    extends $NotifierProvider<CommandColumn, bool> {
  /// Ob die Spalte mit den Befehlen neben dem Terminal offen ist.
  CommandColumnProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'commandColumnProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$commandColumnHash();

  @$internal
  @override
  CommandColumn create() => CommandColumn();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$commandColumnHash() => r'c276b408da14db2a8c9b273db0e81c0ba7964747';

/// Ob die Spalte mit den Befehlen neben dem Terminal offen ist.

abstract class _$CommandColumn extends $Notifier<bool> {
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
