import 'package:get/get.dart';
import 'focus_flip_clock_focus_setup_logic.dart';
class FocusFlipClockFocusSetupBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FocusFlipClockFocusSetupLogic>(() => FocusFlipClockFocusSetupLogic());
  }
}
