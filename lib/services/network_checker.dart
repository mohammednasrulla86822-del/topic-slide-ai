import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkChecker {
  final Connectivity _connectivity = Connectivity();

  // Check if device has internet connection
  Future<bool> get isConnected async {
    final result = await _connectivity.checkConnectivity();
    return result == ConnectivityResult.mobile ||
        result == ConnectivityResult.wifi ||
        result == ConnectivityResult.ethernet;
  }

  // Get current connectivity status
  Future<ConnectivityResult> get connectionStatus async {
    return await _connectivity.checkConnectivity();
  }

  // Stream of connectivity changes
  Stream<ConnectivityResult> get onConnectivityChanged {
    return _connectivity.onConnectivityChanged;
  }

  // Check if connected to WiFi
  Future<bool> get isConnectedToWiFi async {
    final result = await _connectivity.checkConnectivity();
    return result == ConnectivityResult.wifi;
  }

  // Check if connected to Mobile Data
  Future<bool> get isConnectedToMobile async {
    final result = await _connectivity.checkConnectivity();
    return result == ConnectivityResult.mobile;
  }

  // Get connection type as string
  Future<String> get connectionType async {
    final result = await _connectivity.checkConnectivity();

    if (result == ConnectivityResult.wifi) {
      return 'WiFi';
    } else if (result == ConnectivityResult.mobile) {
      return 'Mobile Data';
    } else if (result == ConnectivityResult.ethernet) {
      return 'Ethernet';
    } else {
      return 'No Connection';
    }
  }
}
