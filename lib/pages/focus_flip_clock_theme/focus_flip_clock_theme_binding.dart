import 'package:get/get.dart';
import 'focus_flip_clock_theme_logic.dart';
class FocusFlipClockThemeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FocusFlipClockThemeLogic>(() => FocusFlipClockThemeLogic());
  }
}
