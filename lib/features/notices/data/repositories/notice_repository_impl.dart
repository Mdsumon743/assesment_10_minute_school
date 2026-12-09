import 'package:dio/dio.dart';

import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/mock_notice_interceptor.dart';
import '../models/notice_dto.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({required this._dio, required this._mockInterceptor});

  final Dio _dio;
  final MockNoticeInterceptor _mockInterceptor;

  @override
  bool get failNextLoadOnce => _mockInterceptor.failNextLoadOnce;

  @override
  set failNextLoadOnce(bool value) => _mockInterceptor.failNextLoadOnce = value;

  @override
  bool get failNextSaveOnce => _mockInterceptor.failNextSaveOnce;

  @override
  set failNextSaveOnce(bool value) => _mockInterceptor.failNextSaveOnce = value;

  @override
  bool get simulateEmpty => _mockInterceptor.simulateEmpty;

  @override
  set simulateEmpty(bool value) => _mockInterceptor.simulateEmpty = value;

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly
          ? <String, dynamic>{'filter': 'unread'}
          : null,
    );
    final rawList = response.data?['notices'] as List<dynamic>? ?? <dynamic>[];
    return rawList
        .map(
          (json) => NoticeDto.fromJson(json as Map<String, dynamic>).toDomain(),
        )
        .toList();
  }

  @override
  Future<void> markAsRead(String id) => setReadStatus(id, isRead: true);

  @override
  Future<void> setReadStatus(String id, {required bool isRead}) async {
    final action = isRead ? 'read' : 'unread';
    await _dio.post<Map<String, dynamic>>('/notices/$id/$action');
  }

  @override
  Future<void> markAllAsRead() async {
    await _dio.post<Map<String, dynamic>>('/notices/read-all');
  }

  @override
  Future<void> resetDemoData() => _mockInterceptor.resetState();
}
