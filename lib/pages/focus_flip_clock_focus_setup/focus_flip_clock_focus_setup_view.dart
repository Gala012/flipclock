import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../components/focus_flip_clock_card.dart';
import '../../main.dart';
import 'focus_flip_clock_focus_setup_logic.dart';
class FocusFlipClockFocusSetupView
    extends GetView<FocusFlipClockFocusSetupLogic> {
  const FocusFlipClockFocusSetupView({super.key});
  static const List<String> _tabs = ['Focus', 'Flip', 'Exam'];
  static const List<Map<String, String>> _modeInfo = [
    {'title': 'Focus Mode', 'desc': 'Deep work with Pomodoro timer'},
    {'title': 'Flip Mode', 'desc': 'Immersive flip clock countdown'},
    {'title': 'Exam Mode', 'desc': 'Timed sections for test practice'},
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: lightColor,
            size: 20.w,
          ),
          onPressed: () => Get.back(),
        ),
        title: Obx(() => _buildTabBar()),
      ),
      body: Obx(() => _buildBody()),
      bottomNavigationBar: _buildStartButton(),
    );
  }
  Widget _buildTabBar() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(24.w),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(_tabs.length, (i) => _buildTab(_tabs[i], i)),
      ),
    );
  }
  Widget _buildTab(String label, int idx) {
    final selected = controller.currentTab.value == idx;
    return GestureDetector(
      onTap: () => controller.currentTab.value = idx,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: selected ? accentColor : Colors.transparent,
          borderRadius: BorderRadius.circular(20.w),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: accentColor.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? primaryColor : secondaryColor,
            fontSize: 14.sp,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
  Widget _buildBody() {
    final tab = controller.currentTab.value;
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildModeHeader(tab),
          SizedBox(height: 24.h),
          if (tab == 1) _buildFlipPreview(),
          if (tab == 1) SizedBox(height: 24.h),
          if (tab == 2) _buildExamSection(),
          if (tab == 2) SizedBox(height: 24.h),
          _buildDurationSection(),
          SizedBox(height: 24.h),
          _buildLabelPicker(),
          SizedBox(height: 24.h),
          if (tab == 2) _buildExamFooter(),
        ],
      ),
    );
  }
  Widget _buildModeHeader(int tab) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _modeInfo[tab]['title']!,
          style: TextStyle(
            color: lightColor,
            fontSize: 26.sp,
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          _modeInfo[tab]['desc']!,
          style: TextStyle(color: secondaryColor, fontSize: 14.sp),
        ),
      ],
    );
  }
  Widget _buildFlipPreview() {
    return Obx(() {
      final mins = controller.isUnlimited.value
          ? '--'
          : controller.duration.value.toInt().toString().padLeft(2, '0');
      return Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FocusFlipClockCard(value: mins),
              SizedBox(width: 8.w),
              Column(
                children: [
                  Container(
                    width: 10.w,
                    height: 10.w,
                    decoration: BoxDecoration(
                      color: accentColor,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: accentColor.withOpacity(0.6),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Container(
                    width: 10.w,
                    height: 10.w,
                    decoration: BoxDecoration(
                      color: accentColor,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: accentColor.withOpacity(0.6),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(width: 12.w),
              const FocusFlipClockCard(value: '00'),
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            'Flip Style Preview',
            style: TextStyle(color: secondaryColor, fontSize: 12.sp),
          ),
        ],
      );
    });
  }
  Widget _buildExamSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16.w),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Schedule Exam Time',
                      style: TextStyle(
                        color: lightColor,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Allocate time for each section',
                      style: TextStyle(color: secondaryColor, fontSize: 12.sp),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: controller.showAddExamSegment,
                child: Container(
                  width: 32.w,
                  height: 32.w,
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.15),
                    shape: BoxShape.circle,
                    border: Border.all(color: accentColor, width: 1.5),
                  ),
                  child: Icon(Icons.add, color: accentColor, size: 18.w),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Obx(
            () => controller.examSegments.isEmpty
                ? Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      child: Text(
                        'Schedule exam time for efficient focus',
                        style: TextStyle(
                          color: secondaryColor.withOpacity(0.6),
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                  )
                : Column(
                    children: controller.examSegments.asMap().entries.map((
                      entry,
                    ) {
                      final seg = entry.value;
                      return Container(
                        margin: EdgeInsets.only(bottom: 6.h),
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 10.h,
                        ),
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(8.w),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 24.w,
                              height: 24.w,
                              decoration: BoxDecoration(
                                color: accentColor.withOpacity(0.2),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  '${entry.key + 1}',
                                  style: TextStyle(
                                    color: accentColor,
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 10.w),
                            Expanded(
                              child: Text(
                                seg.name,
                                style: TextStyle(
                                  color: lightColor,
                                  fontSize: 13.sp,
                                ),
                              ),
                            ),
                            Text(
                              '${seg.durationMinutes}m',
                              style: TextStyle(
                                color: accentColor,
                                fontSize: 13.sp,
                              ),
                            ),
                            SizedBox(width: 8.w),
                            GestureDetector(
                              onTap: () =>
                                  controller.deleteExamSegment(seg.id!),
                              child: Icon(
                                Icons.close,
                                color: secondaryColor,
                                size: 16.w,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
          ),
        ],
      ),
    );
  }
  Widget _buildDurationSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16.w),
      ),
      child: Obx(
        () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Duration',
                  style: TextStyle(color: secondaryColor, fontSize: 13.sp),
                ),
                const Spacer(),
                Text(
                  controller.isUnlimited.value
                      ? '∞'
                      : '${controller.duration.value.toInt()}',
                  style: TextStyle(
                    color: accentColor,
                    fontSize: 36.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(width: 4.w),
                Text(
                  'min',
                  style: TextStyle(color: secondaryColor, fontSize: 14.sp),
                ),
                SizedBox(width: 8.w),
                GestureDetector(
                  onTap: controller.showDurationEditDialog,
                  child: Icon(
                    Icons.edit_outlined,
                    color: secondaryColor,
                    size: 18.w,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            if (!controller.isUnlimited.value)
              SliderTheme(
                data: SliderThemeData(
                  trackHeight: 4.h,
                  thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.w),
                  activeTrackColor: accentColor,
                  inactiveTrackColor: primaryColor,
                  thumbColor: accentColor,
                  overlayColor: accentColor.withOpacity(0.2),
                ),
                child: Slider(
                  value: controller.duration.value.clamp(1, 120),
                  min: 1,
                  max: 120,
                  onChanged: (v) {
                    controller.duration.value = v;
                    controller.isUnlimited.value = false;
                  },
                ),
              ),
            SizedBox(height: 12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: ['25 min', '60 min', '120 min', 'Unlimited'].map((
                label,
              ) {
                final isSelected = label == 'Unlimited'
                    ? controller.isUnlimited.value
                    : !controller.isUnlimited.value &&
                          controller.duration.value.toInt() ==
                              int.parse(label.split(' ')[0]);
                return GestureDetector(
                  onTap: () {
                    if (label == 'Unlimited') {
                      controller.isUnlimited.value = true;
                      controller.duration.value = 0;
                    } else {
                      controller.isUnlimited.value = false;
                      controller.duration.value = double.parse(
                        label.split(' ')[0],
                      );
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? accentColor.withOpacity(0.15)
                          : primaryColor,
                      borderRadius: BorderRadius.circular(8.w),
                      border: Border.all(
                        color: isSelected
                            ? accentColor
                            : secondaryColor.withOpacity(0.3),
                      ),
                    ),
                    child: Text(
                      label,
                      style: TextStyle(
                        color: isSelected ? accentColor : secondaryColor,
                        fontSize: 11.sp,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildLabelPicker() {
    return LabelPicker(logic: controller);
  }
  Widget _buildExamFooter() {
    return Center(
      child: Text(
        'Only calls are allowed in Exam Mode',
        style: TextStyle(color: secondaryColor, fontSize: 12.sp),
      ),
    );
  }
  Widget _buildStartButton() {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: GestureDetector(
          onTap: controller.startFocus,
          child: Container(
            width: double.infinity,
            height: 56.h,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [accentColor, Color(0xFFD97706)],
              ),
              borderRadius: BorderRadius.circular(16.w),
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: accentColor.withOpacity(0.4),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Center(
              child: Text(
                'START FOCUS',
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
