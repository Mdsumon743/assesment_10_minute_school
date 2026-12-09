import 'package:dio/dio.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_failure.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/mock_notice_http_adapter.dart';
import '../models/notices_response_dto.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required Dio dio,
    required MockNoticeHttpAdapter mockAdapter,
  }) : _dio = dio,
       _mockAdapter = mockAdapter;

  final Dio _dio;
  final MockNoticeHttpAdapter _mockAdapter;

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly
            ? const <String, dynamic>{'filter': 'unread'}
            : null,
      );
      final data = response.data;
      if (data == null) {
        throw const NoticeFailure.loadFailed();
      }
      final parsed = NoticesResponseDto.fromJson(data);
      return parsed.notices.map((dto) => dto.toDomain()).toList();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.connectionError ||
          error.type == DioExceptionType.connectionTimeout) {
        throw const NoticeFailure.network();
      }
      throw const NoticeFailure.loadFailed();
    } on NoticeFailure {
      rethrow;
    } on Object {
      throw const NoticeFailure.loadFailed();
    }
  }

  @override
  Future<void> markAsRead(String noticeId) async {
    await setReadStatus(noticeId: noticeId, isRead: true);
  }

  @override
  Future<void> setReadStatus({
    required String noticeId,
    required bool isRead,
  }) async {
    final action = isRead ? 'read' : 'unread';
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$noticeId/$action');
    } on DioException {
      throw const NoticeFailure.saveFailed();
    } on Object {
      throw const NoticeFailure.saveFailed();
    }
  }

  @override
  Future<int> markAllAsRead() async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      return (response.data?['updated'] as num?)?.toInt() ?? 0;
    } on DioException {
      throw const NoticeFailure.saveFailed();
    } on Object {
      throw const NoticeFailure.saveFailed();
    }
  }

  @override
  Future<void> resetToInitialMockState() async {
    await _mockAdapter.resetState();
  }
}
