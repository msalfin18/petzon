import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class OnboardController extends GetxController {
  final _storage = GetStorage();

  var viewOnboard = false.obs;
  var viewlang = false.obs;

  @override
  void onInit() {
    super.onInit();
    // Load values from storage
    viewOnboard.value = _storage.read('viewOnboard') ?? false;
    viewlang.value = _storage.read('viewlang') ?? false;
  }

  void setviewOnboard(bool value) {
    viewOnboard.value = value;
    _storage.write('viewOnboard', value);
  }

  void setviewlang(bool value) {
    viewlang.value = value;
    _storage.write('viewlang', value);
  }
}
