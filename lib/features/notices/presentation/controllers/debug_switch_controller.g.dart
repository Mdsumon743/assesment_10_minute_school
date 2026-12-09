// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_switch_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DebugSwitchController)
final debugSwitchControllerProvider = DebugSwitchControllerProvider._();

final class DebugSwitchControllerProvider
    extends $NotifierProvider<DebugSwitchController, DebugFailureConfig> {
  DebugSwitchControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugSwitchControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugSwitchControllerHash();

  @$internal
  @override
  DebugSwitchController create() => DebugSwitchController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugFailureConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugFailureConfig>(value),
    );
  }
}

String _$debugSwitchControllerHash() =>
    r'a395229b776bc960c056711cd6cd4e2d7532440a';

abstract class _$DebugSwitchController extends $Notifier<DebugFailureConfig> {
  DebugFailureConfig build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DebugFailureConfig, DebugFailureConfig>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DebugFailureConfig, DebugFailureConfig>,
              DebugFailureConfig,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
