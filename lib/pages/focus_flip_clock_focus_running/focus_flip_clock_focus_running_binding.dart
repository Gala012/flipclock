import 'package:get/get.dart';
import 'focus_flip_clock_focus_running_logic.dart';
class FocusFlipClockFocusRunningBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FocusFlipClockFocusRunningLogic>(() => FocusFlipClockFocusRunningLogic());
  }
}
