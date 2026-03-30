import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../components/focus_flip_clock_card.dart';
import '../../main.dart';
import 'focus_flip_clock_focus_running_logic.dart';
class FocusFlipClockFocusRunningView
    extends GetView<FocusFlipClockFocusRunningLogic> {
  const FocusFlipClockFocusRunningView({super.key});
  @override
  Widget build(BuildContext context) {
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    return Scaffold(
      backgroundColor: primaryColor,
      body: SafeArea(
        child: isLandscape
            ? _buildLandscapeLayout()
            : Column(
                children: [
                  _buildTopBar(),
                  Obx(
                    () => controller.modeName.value == 'Exam Mode'
                        ? _buildExamSegmentInfo()
                        : const SizedBox.shrink(),
                  ),
                  const Spacer(),
                  _buildTimerArea(),
                  const Spacer(),
                  _buildProgressBar(),
                  SizedBox(height: 24.h),
                  _buildControls(),
                  SizedBox(height: 48.h),
                ],
              ),
      ),
    );
  }
  Widget _buildLandscapeLayout() {
    return Obx(
      () => Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FocusFlipClockCard(
              value: controller.displayMinutes,
              isLandscape: true,
            ),
            SizedBox(width: 20.w),
            FocusFlipClockCard(
              value: controller.displaySeconds,
              isLandscape: true,
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildTopBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      child: Row(
        children: [
          Obx(
            () => Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(20.w),
              ),
              child: Text(
                controller.modeName.value,
                style: TextStyle(color: secondaryColor, fontSize: 13.sp),
              ),
            ),
          ),
          const Spacer(),
          Obx(
            () => controller.labelName.value.isNotEmpty
                ? Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: cardColor,
                      borderRadius: BorderRadius.circular(20.w),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 6.w,
                          height: 6.w,
                          decoration: BoxDecoration(
                            color: accentColor,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Text(
                          controller.labelName.value,
                          style: TextStyle(
                            color: secondaryColor,
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
  Widget _buildExamSegmentInfo() {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 0),
      child: Obx(
        () => Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(12.w),
            border: Border.all(color: accentColor.withOpacity(0.3), width: 1),
          ),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(8.w),
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8.w),
                ),
                child: Icon(
                  Icons.list_alt_rounded,
                  color: accentColor,
                  size: 18.w,
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Current Section',
                      style: TextStyle(color: secondaryColor, fontSize: 11.sp),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      controller.currentSegmentName.value,
                      style: TextStyle(
                        color: lightColor,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: accentColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(6.w),
                ),
                child: Text(
                  '${controller.currentSegmentIndex.value + 1}',
                  style: TextStyle(
                    color: accentColor,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildTimerArea() {
    return Column(
      children: [
        Obx(
          () => Text(
            controller.isUnlimited.value ? 'Elapsed' : 'Remaining',
            style: TextStyle(color: secondaryColor, fontSize: 14.sp),
          ),
        ),
        SizedBox(height: 20.h),
        _buildLargeTimer(),
      ],
    );
  }
  Widget _buildLargeTimer() {
    return Obx(
      () => Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FocusFlipClockCard(value: controller.displayMinutes),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Column(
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
                        blurRadius: 10,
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
                        blurRadius: 10,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          FocusFlipClockCard(value: controller.displaySeconds),
        ],
      ),
    );
  }
  Widget _buildProgressBar() {
    return Obx(() {
      if (controller.isUnlimited.value) return const SizedBox.shrink();
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Progress',
                  style: TextStyle(color: secondaryColor, fontSize: 12.sp),
                ),
                Text(
                  controller.progressText.value,
                  style: TextStyle(color: accentColor, fontSize: 12.sp),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            ClipRRect(
              borderRadius: BorderRadius.circular(4.w),
              child: LinearProgressIndicator(
                value: controller.progressValue.value,
                backgroundColor: cardColor,
                valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                minHeight: 6.h,
              ),
            ),
          ],
        ),
      );
    });
  }
  Widget _buildControls() {
    return Obx(() {
      final isExamMode = controller.modeName.value == 'Exam Mode';
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildControlBtn(
            Icons.close,
            'Abandon',
            cardColor,
            secondaryColor,
            onTap: controller.onAbandonTap,
          ),
          SizedBox(width: 24.w),
          _buildControlBtn(
            controller.isPaused.value
                ? Icons.play_arrow_rounded
                : Icons.pause_rounded,
            controller.isPaused.value ? 'Resume' : 'Pause',
            accentColor,
            primaryColor,
            size: 64.w,
            onTap: controller.togglePause,
          ),
          if (isExamMode) ...[
            SizedBox(width: 24.w),
            _buildControlBtn(
              Icons.skip_next_rounded,
              'Next',
              cardColor,
              accentColor,
              onTap: controller.skipToNextSegment,
            ),
          ],
        ],
      );
    });
  }
  Widget _buildControlBtn(
    IconData icon,
    String label,
    Color bgColor,
    Color iconColor, {
    double? size,
    required VoidCallback onTap,
  }) {
    final s = size ?? 52.w;
    final isAccent = bgColor == accentColor;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: s,
            height: s,
            decoration: BoxDecoration(
              gradient: isAccent
                  ? const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [accentColor, Color(0xFFD97706)],
                    )
                  : null,
              color: isAccent ? null : bgColor,
              shape: BoxShape.circle,
              border: isAccent
                  ? Border.all(color: Colors.white.withOpacity(0.1), width: 1.5)
                  : null,
              boxShadow: isAccent
                  ? [
                      BoxShadow(
                        color: accentColor.withOpacity(0.5),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ]
                  : [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
            ),
            child: Icon(icon, color: iconColor, size: s * 0.45),
          ),
          SizedBox(height: 8.h),
          Text(
            label.toUpperCase(),
            style: TextStyle(
              color: isAccent ? lightColor : secondaryColor,
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.0,
            ),
          ),
        ],
      ),
    );
  }
}
