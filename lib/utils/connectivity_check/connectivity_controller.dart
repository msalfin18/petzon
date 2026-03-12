import 'package:get/get.dart';
import 'connectivity_service.dart';

class NetworkController extends GetxController {
  late final ConnectivityService _service;
  final _status = NetworkStatus.online.obs;

  NetworkStatus get status => _status.value;
  bool get isOnline => _status.value == NetworkStatus.online;

  @override
  void onInit() {
    super.onInit();
    _service = ConnectivityService();

    // Get initial status immediately
    _status.value = _service.currentStatus;

    // Listen for status changes
    _service.status.listen((status) {
      _status.value = status;
    });
  }

  @override
  void onClose() {
    _service.dispose();
    super.onClose();
  }
}
