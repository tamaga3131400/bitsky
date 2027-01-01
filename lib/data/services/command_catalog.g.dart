// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'command_catalog.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(commandCatalog)
final commandCatalogProvider = CommandCatalogFamily._();

final class CommandCatalogProvider
    extends
        $FunctionalProvider<
          AsyncValue<CommandCatalog>,
          CommandCatalog,
          FutureOr<CommandCatalog>
        >
    with $FutureModifier<CommandCatalog>, $FutureProvider<CommandCatalog> {
  CommandCatalogProvider._({
    required CommandCatalogFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'commandCatalogProvider',
         isAutoDispose: false,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$commandCatalogHash();

  @override
  String toString() {
    return r'commandCatalogProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<CommandCatalog> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<CommandCatalog> create(Ref ref) {
    final argument = this.argument as String;
    return commandCatalog(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CommandCatalogProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$commandCatalogHash() => r'65498deaec0aa3f250febec51021bdff3467f160';

final class CommandCatalogFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<CommandCatalog>, String> {
  CommandCatalogFamily._()
    : super(
        retry: null,
        name: r'commandCatalogProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: false,
      );

  CommandCatalogProvider call(String language) =>
      CommandCatalogProvider._(argument: language, from: this);

  @override
  String toString() => r'commandCatalogProvider';
}
