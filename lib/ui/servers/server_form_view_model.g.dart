// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_form_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ServerFormViewModel)
final serverFormViewModelProvider = ServerFormViewModelFamily._();

final class ServerFormViewModelProvider
    extends $AsyncNotifierProvider<ServerFormViewModel, ServerFormData> {
  ServerFormViewModelProvider._({
    required ServerFormViewModelFamily super.from,
    required String? super.argument,
  }) : super(
         retry: null,
         name: r'serverFormViewModelProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$serverFormViewModelHash();

  @override
  String toString() {
    return r'serverFormViewModelProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  ServerFormViewModel create() => ServerFormViewModel();

  @override
  bool operator ==(Object other) {
    return other is ServerFormViewModelProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$serverFormViewModelHash() =>
    r'405f84019fa6ccf6f5c5525e64d3e83531e74c27';

final class ServerFormViewModelFamily extends $Family
    with
        $ClassFamilyOverride<
          ServerFormViewModel,
          AsyncValue<ServerFormData>,
          ServerFormData,
          FutureOr<ServerFormData>,
          String?
        > {
  ServerFormViewModelFamily._()
    : super(
        retry: null,
        name: r'serverFormViewModelProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ServerFormViewModelProvider call(String? serverId) =>
      ServerFormViewModelProvider._(argument: serverId, from: this);

  @override
  String toString() => r'serverFormViewModelProvider';
}

abstract class _$ServerFormViewModel extends $AsyncNotifier<ServerFormData> {
  late final _$args = ref.$arg as String?;
  String? get serverId => _$args;

  FutureOr<ServerFormData> build(String? serverId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ServerFormData>, ServerFormData>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ServerFormData>, ServerFormData>,
              AsyncValue<ServerFormData>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
