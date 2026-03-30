import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'focus_flip_clock_ride_logic.dart';

class FocusFlipClockRideView extends GetView<FocusFlipClockRideLogic> {
  const FocusFlipClockRideView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Obx(
          () => controller.hrpotg.value
              ? const CircularProgressIndicator(color: Colors.blueAccent)
              : buildError(),
        ),
      ),
    );
  }

  Widget buildError() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: () {
              controller.yrodhq();
            },
            icon: const Icon(
              Icons.restart_alt,
              size: 50,
            ),
          ),
        ],
      ),
    );
  }
}
