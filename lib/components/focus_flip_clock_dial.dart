import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../main.dart';
import 'focus_flip_clock_card.dart';
class FocusFlipClockDial extends StatelessWidget {
  final int dialIndex;
  final String hour;
  final String minute;
  final String amPm;
  final bool isLandscape;
  const FocusFlipClockDial({
    super.key,
    required this.dialIndex,
    required this.hour,
    required this.minute,
    required this.amPm,
    this.isLandscape = false,
  });
  @override
  Widget build(BuildContext context) {
    return switch (dialIndex) {
      0 => _flipClock(),
      1 => _digital(),
      2 => _minimal(),
      3 => _retro(),
      4 => _neon(),
      5 => _matrix(),
      6 => _boldBlock(),
      7 => _segmented(),
      _ => _flipClock(),
    };
  }
  Widget _flipClock() {
    if (isLandscape) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          FocusFlipClockCard(
            value: hour,
            badge: amPm.isNotEmpty ? amPm : null,
            isLandscape: true,
          ),
          SizedBox(width: 20.w),
          FocusFlipClockCard(value: minute, isLandscape: true),
        ],
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FocusFlipClockCard(value: hour, badge: amPm.isNotEmpty ? amPm : null),
        SizedBox(height: 20.h),
        FocusFlipClockCard(value: minute),
      ],
    );
  }
  Widget _digital() {
    const color = Color(0xFF00E676);
    final hourStyle = TextStyle(
      color: color,
      fontSize: isLandscape ? 96.sp : 120.sp,
      fontWeight: FontWeight.w700,
      fontFamily: 'monospace',
      shadows: [Shadow(color: color.withOpacity(0.6), blurRadius: 16)],
    );
    final minuteStyle = TextStyle(
      color: color,
      fontSize: isLandscape ? 96.sp : 120.sp,
      fontWeight: FontWeight.w700,
      fontFamily: 'monospace',
      shadows: [Shadow(color: color.withOpacity(0.6), blurRadius: 16)],
    );
    if (isLandscape) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(hour, style: hourStyle),
          SizedBox(width: 16.w),
          Container(width: 2.w, height: 80.h, color: color.withOpacity(0.3)),
          SizedBox(width: 16.w),
          Text(minute, style: minuteStyle),
        ],
      );
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(hour, style: hourStyle),
        Container(
          height: 2.h,
          width: 120.w,
          color: color.withOpacity(0.3),
          margin: EdgeInsets.symmetric(vertical: 12.h),
        ),
        Text(minute, style: minuteStyle),
      ],
    );
  }
  Widget _minimal() {
    final hourStyle = TextStyle(
      color: lightColor.withOpacity(0.88),
      fontSize: isLandscape ? 110.sp : 140.sp,
      fontWeight: FontWeight.w200,
      height: 1.1,
    );
    final minuteStyle = TextStyle(
      color: lightColor.withOpacity(0.88),
      fontSize: isLandscape ? 110.sp : 140.sp,
      fontWeight: FontWeight.w200,
      height: 1.1,
    );
    if (isLandscape) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(hour, style: hourStyle),
          SizedBox(width: 20.w),
          Container(
            height: 90.h,
            width: 1.w,
            color: secondaryColor.withOpacity(0.35),
          ),
          SizedBox(width: 20.w),
          Text(minute, style: minuteStyle),
        ],
      );
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(hour, style: hourStyle),
        Container(
          height: 1.h,
          width: 100.w,
          color: secondaryColor.withOpacity(0.35),
          margin: EdgeInsets.symmetric(vertical: 16.h),
        ),
        Text(minute, style: minuteStyle),
      ],
    );
  }
  Widget _retro() {
    const color = Color(0xFFFFB300);
    const bg = Color(0xFF1A1200);
    final boxWidth = isLandscape ? 130.w : 200.w;
    final boxHeight = isLandscape ? 300.h : 130.h;
    final fontSize = isLandscape ? 55.sp : 100.sp;
    final box = BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(12.w),
      border: Border.all(color: color.withOpacity(0.3), width: 2),
    );
    final style = TextStyle(
      color: color,
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
      fontFamily: 'monospace',
    );
    if (isLandscape) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: boxWidth,
            height: boxHeight,
            decoration: box,
            child: Center(child: Text(hour, style: style)),
          ),
          SizedBox(width: 20.w),
          Container(
            width: boxWidth,
            height: boxHeight,
            decoration: box,
            child: Center(child: Text(minute, style: style)),
          ),
        ],
      );
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: boxWidth,
          height: boxHeight,
          decoration: box,
          child: Center(child: Text(hour, style: style)),
        ),
        SizedBox(height: 16.h),
        Container(
          width: boxWidth,
          height: boxHeight,
          decoration: box,
          child: Center(child: Text(minute, style: style)),
        ),
      ],
    );
  }
  Widget _neon() {
    const h = Color(0xFF00E5FF);
    const m = Color(0xFFE040FB);
    final hourStyle = TextStyle(
      color: h,
      fontSize: isLandscape ? 100.sp : 130.sp,
      fontWeight: FontWeight.w700,
      shadows: [
        Shadow(color: h, blurRadius: 16),
        Shadow(color: h.withOpacity(0.4), blurRadius: 40),
      ],
    );
    final minuteStyle = TextStyle(
      color: m,
      fontSize: isLandscape ? 100.sp : 130.sp,
      fontWeight: FontWeight.w700,
      shadows: [
        Shadow(color: m, blurRadius: 16),
        Shadow(color: m.withOpacity(0.4), blurRadius: 40),
      ],
    );
    if (isLandscape) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(hour, style: hourStyle),
          SizedBox(width: 24.w),
          Text(minute, style: minuteStyle),
        ],
      );
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(hour, style: hourStyle),
        SizedBox(height: 20.h),
        Text(minute, style: minuteStyle),
      ],
    );
  }
  Widget _matrix() {
    const color = Color(0xFF39FF14);
    final style = TextStyle(
      color: color,
      fontSize: isLandscape ? 100.sp : 125.sp,
      fontWeight: FontWeight.w500,
      fontFamily: 'monospace',
      shadows: [Shadow(color: color.withOpacity(0.7), blurRadius: 20)],
    );
    if (isLandscape) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(hour, style: style),
          SizedBox(width: 16.w),
          Container(height: 100.h, width: 2.w, color: color.withOpacity(0.3)),
          SizedBox(width: 16.w),
          Text(minute, style: style),
        ],
      );
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(hour, style: style),
        Container(
          height: 2.h,
          width: 110.w,
          color: color.withOpacity(0.3),
          margin: EdgeInsets.symmetric(vertical: 12.h),
        ),
        Text(minute, style: style),
      ],
    );
  }
  Widget _boldBlock() {
    const color = Color(0xFFF59E0B);
    final boxWidth = isLandscape ? 140.w : 220.w;
    final boxHeight = isLandscape ? 300.h : 130.h;
    final fontSize = isLandscape ? 58.sp : 110.sp;
    final style = TextStyle(
      color: primaryColor,
      fontSize: fontSize,
      fontWeight: FontWeight.w900,
    );
    if (isLandscape) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: boxWidth,
            height: boxHeight,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(16.w),
            ),
            child: Center(child: Text(hour, style: style)),
          ),
          SizedBox(width: 16.w),
          Container(
            width: boxWidth,
            height: boxHeight,
            decoration: BoxDecoration(
              color: color.withOpacity(0.65),
              borderRadius: BorderRadius.circular(16.w),
            ),
            child: Center(child: Text(minute, style: style)),
          ),
        ],
      );
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: boxWidth,
          height: boxHeight,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16.w),
          ),
          child: Center(child: Text(hour, style: style)),
        ),
        SizedBox(height: 16.h),
        Container(
          width: boxWidth,
          height: boxHeight,
          decoration: BoxDecoration(
            color: color.withOpacity(0.65),
            borderRadius: BorderRadius.circular(16.w),
          ),
          child: Center(child: Text(minute, style: style)),
        ),
      ],
    );
  }
  Widget _segmented() {
    const color = Color(0xFFFF6B35);
    const bg = Color(0xFF0D0D0D);
    final boxWidth = isLandscape ? 135.w : 210.w;
    final boxHeight = isLandscape ? 300.h : 125.h;
    final fontSize = isLandscape ? 58.sp : 105.sp;
    final box = BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(12.w),
      border: Border.all(color: color.withOpacity(0.2), width: 2),
    );
    final style = TextStyle(
      color: color,
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      fontFamily: 'monospace',
      shadows: [Shadow(color: color.withOpacity(0.5), blurRadius: 10)],
    );
    if (isLandscape) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: boxWidth,
            height: boxHeight,
            decoration: box,
            child: Center(child: Text(hour, style: style)),
          ),
          SizedBox(width: 18.w),
          Container(
            width: boxWidth,
            height: boxHeight,
            decoration: box,
            child: Center(child: Text(minute, style: style)),
          ),
        ],
      );
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: boxWidth,
          height: boxHeight,
          decoration: box,
          child: Center(child: Text(hour, style: style)),
        ),
        SizedBox(height: 14.h),
        Container(
          width: boxWidth,
          height: boxHeight,
          decoration: box,
          child: Center(child: Text(minute, style: style)),
        ),
      ],
    );
  }
}
