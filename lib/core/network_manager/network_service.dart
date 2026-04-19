import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkService {
  static final NetworkService _instance = NetworkService._internal();
  factory NetworkService() => _instance;
  NetworkService._internal();

  var _currentConnectivityType = ConnectivityResult.none;

  bool get hasConnection => _currentConnectivityType != ConnectivityResult.none;

  void observeNetwork(void Function(bool hasConnection) connectionChanged) {
    Connectivity()
        .onConnectivityChanged
        .listen((List<ConnectivityResult> result) {
      _currentConnectivityType =
          result.isNotEmpty ? result.first : ConnectivityResult.none;
      connectionChanged(hasConnection);
    });
  }

  Future<bool> doWeHaveNetwork() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    }
  }
}

