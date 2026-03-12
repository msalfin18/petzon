import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';

enum NetworkStatus { online, offline }

class ConnectivityService {
  final Connectivity _connectivity = Connectivity();
  late final StreamController<NetworkStatus> _controller;
  NetworkStatus _currentStatus = NetworkStatus.online;

  Stream<NetworkStatus> get status => _controller.stream;
  NetworkStatus get currentStatus => _currentStatus;

  ConnectivityService() {
    // Create broadcast stream with initial value
    _controller = StreamController<NetworkStatus>.broadcast(
      onListen: () {
        // Immediately emit current status when someone listens
        _controller.add(_currentStatus);
      },
    );

    // Start listening to connectivity changes
    _connectivity.onConnectivityChanged.listen(_updateStatus);

    // Check initial status
    _checkInitialStatus();
  }

  Future<void> _checkInitialStatus() async {
    final result = await _connectivity.checkConnectivity();
    await _updateStatus(result);
  }

  Future<void> _updateStatus(List<ConnectivityResult> results) async {
    NetworkStatus newStatus;

    if (results.contains(ConnectivityResult.none) && results.length == 1) {
      newStatus = NetworkStatus.offline;
    } else {
      final hasInternet = await _hasInternetAccess();
      newStatus = hasInternet ? NetworkStatus.online : NetworkStatus.offline;
    }

    // Only emit if status actually changed
    if (newStatus != _currentStatus) {
      _currentStatus = newStatus;
      _controller.add(newStatus);
    }
  }

  Future<bool> _hasInternetAccess() async {
    try {
      final response = await InternetAddress.lookup(
        'google.com',
      ).timeout(const Duration(seconds: 5));
      return response.isNotEmpty && response[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  void dispose() {
    _controller.close();
  }
}
