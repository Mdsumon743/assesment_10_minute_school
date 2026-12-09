// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_domain_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(noticeRepository)
final noticeRepositoryProvider = NoticeRepositoryProvider._();

final class NoticeRepositoryProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  NoticeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryHash() => r'50e54fa88cc14f182c0c4cca2686ec345c62c7b8';

@ProviderFor(mockDebugControl)
final mockDebugControlProvider = MockDebugControlProvider._();

final class MockDebugControlProvider
    extends
        $FunctionalProvider<
          MockDebugControl,
          MockDebugControl,
          MockDebugControl
        >
    with $Provider<MockDebugControl> {
  MockDebugControlProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockDebugControlProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockDebugControlHash();

  @$internal
  @override
  $ProviderElement<MockDebugControl> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MockDebugControl create(Ref ref) {
    return mockDebugControl(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockDebugControl value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockDebugControl>(value),
    );
  }
}

String _$mockDebugControlHash() => r'6c0ef9a3ec3b50c0739c0700a9d059638946a16c';
