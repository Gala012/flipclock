import 'package:get/get.dart';
import 'focus_flip_clock_settings_logic.dart';
class FocusFlipClockSettingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FocusFlipClockSettingsLogic>(() => FocusFlipClockSettingsLogic());
  }
}
