import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show AssetBundle, rootBundle;

import '../../domain/entities/debug_failure_config.dart';
import '../../domain/repositories/notice_repository.dart';
import '../models/notice_dto.dart';
import 'connectivity_probe.dart';
import 'notice_local_storage.dart';

/// In-memory Dio [HttpClientAdapter] serving the Notice 101 mock endpoints:
/// - `GET /notices` (5s delay so skeleton placeholders are clearly visible)
/// - `GET /notices?filter=unread`
/// - `POST /notices/{id}/read`
/// - `POST /notices/{id}/unread`
/// - `POST /notices/read-all`
///
/// Keeps read flags both in memory and in [NoticeLocalStorage] so subsequent
/// `GET` requests and app restarts reflect the latest state.
class MockNoticeHttpAdapter implements HttpClientAdapter, MockDebugControl {
  MockNoticeHttpAdapter({
    required NoticeLocalStorage localStorage,
    AssetBundle? assetBundle,
    ConnectivityProbe connectivityProbe = const ConnectivityProbe(),
    this.loadDelay = const Duration(seconds: 5),
    this.saveDelay = const Duration(milliseconds: 550),
  }) : _localStorage = localStorage,
       _assetBundle = assetBundle ?? rootBundle,
       _connectivityProbe = connectivityProbe;

  static const String mockAssetPath = 'assets/mock/notices.json';

  final NoticeLocalStorage _localStorage;
  final AssetBundle _assetBundle;
  final ConnectivityProbe _connectivityProbe;
  final Duration loadDelay;
  final Duration saveDelay;

  final StreamController<DebugFailureConfig> _debugConfigController =
      StreamController<DebugFailureConfig>.broadcast();

  DebugFailureConfig _debugConfig = const DebugFailureConfig();
  List<NoticeDto>? _inMemoryNotices;

  @override
  DebugFailureConfig get currentConfig => _debugConfig;

  @override
  Stream<DebugFailureConfig> watchConfig() => _debugConfigController.stream;

  void _updateConfig(DebugFailureConfig next) {
    _debugConfig = next;
    if (!_debugConfigController.isClosed) {
      _debugConfigController.add(next);
    }
  }

  @override
  void setFailNextLoadOnce(bool enabled) {
    _updateConfig(_debugConfig.copyWith(failNextLoadOnce: enabled));
  }

  @override
  void setFailNextSaveOnce(bool enabled) {
    _updateConfig(_debugConfig.copyWith(failNextSaveOnce: enabled));
  }

  @override
  void setSimulateEmptyResponse(bool enabled) {
    _updateConfig(_debugConfig.copyWith(simulateEmptyResponse: enabled));
  }

  /// Resets in-memory notices and clears persisted read overrides.
  Future<void> resetState() async {
    await _localStorage.clearAll();
    _inMemoryNotices = null;
    await _ensureLoaded();
  }

  Future<List<NoticeDto>> _ensureLoaded() async {
    if (_inMemoryNotices != null) return _inMemoryNotices!;

    final rawJson = await _assetBundle.loadString(mockAssetPath);
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final rawList = (decoded['notices'] as List<dynamic>? ?? const <dynamic>[])
        .cast<Map<String, dynamic>>();

    final savedFlags = _localStorage.loadReadFlags();
    _inMemoryNotices = rawList.map((item) {
      final dto = NoticeDto.fromJson(item);
      final persistedFlag = savedFlags[dto.id];
      return persistedFlag != null ? dto.copyWith(isRead: persistedFlag) : dto;
    }).toList();

    return _inMemoryNotices!;
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final method = options.method.toUpperCase();
    final path = options.uri.path;

    final isOnline = await _connectivityProbe.hasConnection();
    if (!isOnline) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'Offline',
      );
    }

    if (method == 'GET' && path == '/notices') {
      await Future<void>.delayed(loadDelay);

      if (_debugConfig.failNextLoadOnce) {
        _updateConfig(_debugConfig.copyWith(failNextLoadOnce: false));
        return _jsonResponse(
          statusCode: 500,
          body: <String, dynamic>{'error': 'simulated_load_failure'},
        );
      }

      final allNotices = await _ensureLoaded();
      final filter = options.uri.queryParameters['filter'];
      final filtered = filter == 'unread'
          ? allNotices.where((n) => !n.isRead).toList()
          : List<NoticeDto>.of(allNotices);

      // Tip (Brief Empty State check): Comment out `responseNotices = filtered`
      // below and uncomment `responseNotices = const <NoticeDto>[]` (or toggle
      // "Simulate empty response" in the Debug menu) to trigger the Empty State.
      List<NoticeDto> responseNotices = filtered;
      // responseNotices = const <NoticeDto>[];

      if (_debugConfig.simulateEmptyResponse) {
        responseNotices = const <NoticeDto>[];
      }

      return _jsonResponse(
        statusCode: 200,
        body: <String, dynamic>{
          'server_time': DateTime.now().toUtc().toIso8601String(),
          'notices': responseNotices.map((n) => n.toJson()).toList(),
        },
      );
    }

    if (method == 'POST' && path == '/notices/read-all') {
      await Future<void>.delayed(saveDelay);

      if (_debugConfig.failNextSaveOnce) {
        _updateConfig(_debugConfig.copyWith(failNextSaveOnce: false));
        return _jsonResponse(
          statusCode: 500,
          body: <String, dynamic>{'error': 'simulated_save_failure'},
        );
      }

      final notices = await _ensureLoaded();
      var updatedCount = 0;
      final persistedUpdates = <String, bool>{};

      _inMemoryNotices = notices.map((notice) {
        if (!notice.isRead) {
          updatedCount++;
          persistedUpdates[notice.id] = true;
          return notice.copyWith(isRead: true);
        }
        return notice;
      }).toList();

      if (persistedUpdates.isNotEmpty) {
        await _localStorage.saveMultipleReadFlags(persistedUpdates);
      }

      return _jsonResponse(
        statusCode: 200,
        body: <String, dynamic>{'updated': updatedCount},
      );
    }

    final singleReadMatch = RegExp(
      r'^/notices/([^/]+)/(read|unread)$',
    ).firstMatch(path);

    if (method == 'POST' && singleReadMatch != null) {
      await Future<void>.delayed(saveDelay);

      if (_debugConfig.failNextSaveOnce) {
        _updateConfig(_debugConfig.copyWith(failNextSaveOnce: false));
        return _jsonResponse(
          statusCode: 500,
          body: <String, dynamic>{'error': 'simulated_save_failure'},
        );
      }

      final noticeId = singleReadMatch.group(1)!;
      final targetIsRead = singleReadMatch.group(2) == 'read';
      final notices = await _ensureLoaded();

      final index = notices.indexWhere((item) => item.id == noticeId);
      if (index == -1) {
        return _jsonResponse(
          statusCode: 404,
          body: <String, dynamic>{'error': 'notice_not_found'},
        );
      }

      final updated = notices[index].copyWith(isRead: targetIsRead);
      final nextList = List<NoticeDto>.of(notices);
      nextList[index] = updated;
      _inMemoryNotices = nextList;

      await _localStorage.saveReadFlag(
        noticeId: noticeId,
        isRead: targetIsRead,
      );

      return _jsonResponse(
        statusCode: 200,
        body: <String, dynamic>{'id': noticeId, 'is_read': targetIsRead},
      );
    }

    return _jsonResponse(
      statusCode: 404,
      body: <String, dynamic>{'error': 'route_not_found'},
    );
  }

  ResponseBody _jsonResponse({
    required int statusCode,
    required Map<String, dynamic> body,
  }) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {
    _debugConfigController.close();
  }
}
