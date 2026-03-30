import 'package:get/get.dart';

import 'focus_flip_clock_ride_logic.dart';

class FocusFlipClockRideBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(
      FocusFlipClockRideLogic(),
      permanent: true,
    );
  }
}
