import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice_failure.freezed.dart';

/// Domain-level semantic failures so presentation never exposes raw HTTP/exception messages.
@freezed
sealed class NoticeFailure with _$NoticeFailure implements Exception {
  const factory NoticeFailure.network() = NoticeNetworkFailure;
  const factory NoticeFailure.loadFailed() = NoticeLoadFailure;
  const factory NoticeFailure.saveFailed() = NoticeSaveFailure;
}
