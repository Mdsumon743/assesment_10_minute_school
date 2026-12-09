import 'package:freezed_annotation/freezed_annotation.dart';

part 'debug_failure_config.freezed.dart';

@freezed
abstract class DebugFailureConfig with _$DebugFailureConfig {
  const DebugFailureConfig._();

  const factory DebugFailureConfig({
    @Default(false) bool failNextLoadOnce,
    @Default(false) bool failNextSaveOnce,
    @Default(false) bool simulateEmptyResponse,
  }) = _DebugFailureConfig;

  bool get hasArmedCondition =>
      failNextLoadOnce || failNextSaveOnce || simulateEmptyResponse;
}
