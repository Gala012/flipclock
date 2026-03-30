import 'package:get/get.dart';
import 'focus_flip_clock_chime_logic.dart';
class FocusFlipClockChimeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FocusFlipClockChimeLogic>(() => FocusFlipClockChimeLogic());
  }
}
