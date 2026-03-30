import 'package:get/get.dart';
import 'focus_flip_clock_sound_logic.dart';
class FocusFlipClockSoundBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FocusFlipClockSoundLogic>(() => FocusFlipClockSoundLogic());
  }
}
