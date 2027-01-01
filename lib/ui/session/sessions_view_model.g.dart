// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessions_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SessionsViewModel)
final sessionsViewModelProvider = SessionsViewModelProvider._();

final class SessionsViewModelProvider
    extends $NotifierProvider<SessionsViewModel, SessionsState> {
  SessionsViewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sessionsViewModelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sessionsViewModelHash();

  @$internal
  @override
  SessionsViewModel create() => SessionsViewModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SessionsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SessionsState>(value),
    );
  }
}

String _$sessionsViewModelHash() => r'517b97b85e64ed8f082302619fbd07c9cfb635d0';

abstract class _$SessionsViewModel extends $Notifier<SessionsState> {
  SessionsState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SessionsState, SessionsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SessionsState, SessionsState>,
              SessionsState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
