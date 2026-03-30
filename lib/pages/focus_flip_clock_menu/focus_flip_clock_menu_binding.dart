import 'package:get/get.dart';
import 'focus_flip_clock_menu_logic.dart';
class FocusFlipClockMenuBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FocusFlipClockMenuLogic>(() => FocusFlipClockMenuLogic());
  }
}
