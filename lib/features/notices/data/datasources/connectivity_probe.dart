import 'dart:io';

import 'package:flutter/foundation.dart';

/// Probes whether the host device currently has internet connectivity so
/// turning off Wi-Fi/Cellular triggers the Error State as requested in the brief.
class ConnectivityProbe {
  const ConnectivityProbe({this.enabled = true});

  final bool enabled;

  Future<bool> hasConnection() async {
    if (!enabled || kIsWeb) return true;
    try {
      final result = await InternetAddress.lookup(
        'example.com',
      ).timeout(const Duration(milliseconds: 1500));
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    } on Object {
      // If lookup times out without a socket error, avoid false offline errors.
      return true;
    }
  }
}
