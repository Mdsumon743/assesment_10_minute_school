import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/debug_failure_config.dart';
import '../../domain/providers/notice_domain_providers.dart';

part 'debug_switch_controller.g.dart';

@riverpod
class DebugSwitchController extends _$DebugSwitchController {
  StreamSubscription<DebugFailureConfig>? _subscription;

  @override
  DebugFailureConfig build() {
    final debugControl = ref.watch(mockDebugControlProvider);
    _subscription?.cancel();
    _subscription = debugControl.watchConfig().listen((updated) {
      state = updated;
    });
    ref.onDispose(() {
      _subscription?.cancel();
    });
    return debugControl.currentConfig;
  }

  void setFailNextLoadOnce(bool enabled) {
    ref.read(mockDebugControlProvider).setFailNextLoadOnce(enabled);
  }

  void setFailNextSaveOnce(bool enabled) {
    ref.read(mockDebugControlProvider).setFailNextSaveOnce(enabled);
  }

  void setSimulateEmptyResponse(bool enabled) {
    ref.read(mockDebugControlProvider).setSimulateEmptyResponse(enabled);
  }
}
