import 'package:get/get.dart';
import 'focus_flip_clock_stats_logic.dart';
class FocusFlipClockStatsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FocusFlipClockStatsLogic>(() => FocusFlipClockStatsLogic());
  }
}
