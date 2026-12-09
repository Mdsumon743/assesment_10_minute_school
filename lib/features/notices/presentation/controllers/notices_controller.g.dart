// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

final class NoticesControllerProvider
    extends $NotifierProvider<NoticesController, NoticesBoardState> {
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesBoardState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesBoardState>(value),
    );
  }
}

String _$noticesControllerHash() => r'1b3d898ea2351fe26ef1f61e07f716593a3f0784';

abstract class _$NoticesController extends $Notifier<NoticesBoardState> {
  NoticesBoardState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticesBoardState, NoticesBoardState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticesBoardState, NoticesBoardState>,
              NoticesBoardState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
