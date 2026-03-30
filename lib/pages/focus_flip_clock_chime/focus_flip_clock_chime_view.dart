import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../main.dart';
import 'focus_flip_clock_chime_logic.dart';
class FocusFlipClockChimeView extends GetView<FocusFlipClockChimeLogic> {
  const FocusFlipClockChimeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text('Hourly Chime'),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: lightColor,
            size: 20.w,
          ),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildToggleSection(),
            SizedBox(height: 20.h),
            Obx(
              () => controller.enabled.value
                  ? _buildTimeRangeSection()
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildToggleSection() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14.w),
      ),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.alarm_rounded, color: accentColor, size: 22.w),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hourly Chime',
                  style: TextStyle(
                    color: lightColor,
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'Play voice announcement at every hour',
                  style: TextStyle(color: secondaryColor, fontSize: 12.sp),
                ),
              ],
            ),
          ),
          Obx(
            () => Switch(
              value: controller.enabled.value,
              onChanged: controller.onEnabledChanged,
              activeColor: accentColor,
              activeTrackColor: accentColor.withOpacity(0.3),
              inactiveThumbColor: secondaryColor,
              inactiveTrackColor: primaryColor,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildTimeRangeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 4.w, bottom: 10.h),
          child: Text(
            'Active Hours',
            style: TextStyle(
              color: secondaryColor,
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(14.w),
          ),
          child: Column(
            children: [
              _buildTimePicker('Start Time', controller.startHour),
              Divider(height: 1, color: secondaryColor.withOpacity(0.1)),
              _buildTimePicker('End Time', controller.endHour),
            ],
          ),
        ),
        SizedBox(height: 12.h),
        Obx(
          () => Center(
            child: Text(
              'Chimes daily from ${_fmt(controller.startHour.value)}:00 to ${_fmt(controller.endHour.value)}:00',
              style: TextStyle(color: secondaryColor, fontSize: 12.sp),
            ),
          ),
        ),
      ],
    );
  }
  Widget _buildTimePicker(String label, RxInt hour) {
    return GestureDetector(
      onTap: () async {
        final t = await showTimePicker(
          context: Get.context!,
          initialTime: TimeOfDay(hour: hour.value, minute: 0),
          builder: (ctx, child) => Theme(
            data: ThemeData.dark().copyWith(
              colorScheme: ColorScheme.dark(
                primary: accentColor,
                surface: cardColor,
              ),
            ),
            child: child!,
          ),
        );
        if (t != null) {
          if (label == 'Start Time') {
            controller.onStartHourChanged(t.hour);
          } else {
            controller.onEndHourChanged(t.hour);
          }
        }
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Row(
          children: [
            Text(
              label,
              style: TextStyle(color: lightColor, fontSize: 14.sp),
            ),
            const Spacer(),
            Obx(
              () => Text(
                '${_fmt(hour.value)}:00',
                style: TextStyle(
                  color: accentColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(width: 6.w),
            Icon(Icons.chevron_right, color: secondaryColor, size: 20.w),
          ],
        ),
      ),
    );
  }
  String _fmt(int h) => h.toString().padLeft(2, '0');
}
