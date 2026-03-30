import 'package:get/get.dart';
import 'focus_flip_clock_home_logic.dart';
class FocusFlipClockHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<FocusFlipClockHomeLogic>(FocusFlipClockHomeLogic(), permanent: true);
  }
}
