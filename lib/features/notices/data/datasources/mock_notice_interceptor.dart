import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show AssetBundle, rootBundle;

import '../../../../core/const/app_constants.dart';
import '../models/notice_dto.dart';
import 'notice_local_storage.dart';

/// Simple Dio [Interceptor] that acts as our local Mock API:
/// - `GET /notices` (and `?filter=unread`) with a 5-second delay for skeleton UI
/// - `POST /notices/{id}/read` & `POST /notices/{id}/unread`
/// - `POST /notices/read-all`
class MockNoticeInterceptor extends Interceptor {
  MockNoticeInterceptor({
    required this._localStorage,
    AssetBundle? assetBundle,
    this.loadDelay = AppConstants.mockLoadDelay,
    this.saveDelay = AppConstants.mockSaveDelay,
    this.checkDeviceInternet = true,
  }) : _assetBundle = assetBundle ?? rootBundle;

  final NoticeLocalStorage _localStorage;
  final AssetBundle _assetBundle;
  final Duration loadDelay;
  final Duration saveDelay;
  final bool checkDeviceInternet;

  bool failNextLoadOnce = false;
  bool failNextSaveOnce = false;
  bool simulateEmpty = false;

  List<NoticeDto>? _memoryNotices;

  Future<void> resetState() async {
    await _localStorage.clearAll();
    _memoryNotices = null;
  }

  Future<List<NoticeDto>> _loadIfNeeded() async {
    if (_memoryNotices != null) return _memoryNotices!;

    final jsonString = await _assetBundle.loadString(
      AppConstants.mockNoticesAssetPath,
    );
    final decoded = jsonDecode(jsonString) as Map<String, dynamic>;
    final rawList = decoded['notices'] as List<dynamic>;
    final savedFlags = _localStorage.loadReadFlags();

    _memoryNotices = rawList.map((item) {
      final dto = NoticeDto.fromJson(item as Map<String, dynamic>);
      final saved = savedFlags[dto.id];
      return saved != null ? dto.copyWith(isRead: saved) : dto;
    }).toList();

    return _memoryNotices!;
  }

  Future<bool> _isOffline() async {
    if (!checkDeviceInternet || kIsWeb) return false;
    try {
      final res = await InternetAddress.lookup('example.com')
          .timeout(const Duration(milliseconds: 1500));
      return res.isEmpty;
    } on SocketException {
      return true;
    } on Object {
      return false;
    }
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (await _isOffline()) {
      return handler.reject(
        DioException.connectionError(
          requestOptions: options,
          reason: 'Offline',
        ),
      );
    }

    final path = options.path;

    // 1. GET /notices (or GET /notices?filter=unread)
    if (options.method == 'GET' && path == '/notices') {
      await Future<void>.delayed(loadDelay);

      if (failNextLoadOnce) {
        failNextLoadOnce = false;
        return handler.reject(
          DioException(requestOptions: options, message: 'Mock load failed'),
        );
      }

      final all = await _loadIfNeeded();
      final unreadOnly = options.queryParameters['filter'] == 'unread';
      var list = unreadOnly ? all.where((n) => !n.isRead).toList() : all;

      // Tip: Comment out the line above or set `simulateEmpty = true` to test Empty State.
      if (simulateEmpty) list = const <NoticeDto>[];

      return handler.resolve(
        Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: 200,
          data: <String, dynamic>{
            'server_time': DateTime.now().toIso8601String(),
            'notices': list.map((n) => n.toJson()).toList(),
          },
        ),
      );
    }

    // 2. POST /notices/read-all
    if (options.method == 'POST' && path == '/notices/read-all') {
      await Future<void>.delayed(saveDelay);

      if (failNextSaveOnce) {
        failNextSaveOnce = false;
        return handler.reject(
          DioException(requestOptions: options, message: 'Mock save failed'),
        );
      }

      final all = await _loadIfNeeded();
      var updated = 0;
      final savedUpdates = <String, bool>{};

      _memoryNotices = all.map((n) {
        if (!n.isRead) {
          updated++;
          savedUpdates[n.id] = true;
          return n.copyWith(isRead: true);
        }
        return n;
      }).toList();

      await _localStorage.saveMultipleReadFlags(savedUpdates);

      return handler.resolve(
        Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: 200,
          data: <String, dynamic>{'updated': updated},
        ),
      );
    }

    // 3. POST /notices/{id}/read or /notices/{id}/unread
    final segments = Uri.parse(path).pathSegments;
    if (options.method == 'POST' &&
        segments.length == 3 &&
        segments[0] == 'notices') {
      await Future<void>.delayed(saveDelay);

      if (failNextSaveOnce) {
        failNextSaveOnce = false;
        return handler.reject(
          DioException(requestOptions: options, message: 'Mock save failed'),
        );
      }

      final id = segments[1];
      final isRead = segments[2] == 'read';
      final all = await _loadIfNeeded();

      _memoryNotices = all
          .map((n) => n.id == id ? n.copyWith(isRead: isRead) : n)
          .toList();
      await _localStorage.saveReadFlag(noticeId: id, isRead: isRead);

      return handler.resolve(
        Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: 200,
          data: <String, dynamic>{'id': id, 'is_read': isRead},
        ),
      );
    }

    return handler.reject(
      DioException(requestOptions: options, message: 'Not found'),
    );
  }
}
