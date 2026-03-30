import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../main.dart';
class DialPreview extends StatelessWidget {
  final int idx;
  const DialPreview({super.key, required this.idx});
  @override
  Widget build(BuildContext context) {
    return switch (idx) {
      0 => _flipClock(),
      1 => _digital(),
      2 => _minimal(),
      3 => _retro(),
      4 => _neon(),
      5 => _matrix(),
      6 => _boldBlock(),
      7 => _segmented(),
      _ => _digital(),
    };
  }
  Widget _flipClock() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _flipCard('07'),
        SizedBox(height: 8.h),
        _flipCard('29'),
      ],
    );
  }
  Widget _flipCard(String val) {
    return Container(
      width: 52.w,
      height: 38.h,
      child: Stack(
        children: [
          _flipCardHalf(val, isTop: true),
          Positioned(bottom: 0, child: _flipCardHalf(val, isTop: false)),
        ],
      ),
    );
  }
  Widget _flipCardHalf(String val, {required bool isTop}) {
    return ClipRect(
      child: Align(
        alignment: isTop ? Alignment.topCenter : Alignment.bottomCenter,
        heightFactor: 0.5,
        child: Container(
          width: 52.w,
          height: 38.h,
          decoration: BoxDecoration(
            borderRadius: isTop
                ? BorderRadius.vertical(top: Radius.circular(8.w))
                : BorderRadius.vertical(bottom: Radius.circular(8.w)),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isTop
                  ? [cardColor.withValues(alpha: 0.95), const Color(0xFF1A2332)]
                  : [const Color(0xFF151D28), const Color(0xFF0F1620)],
            ),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.08),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isTop ? 0.3 : 0.5),
                blurRadius: isTop ? 3 : 5,
                offset: Offset(0, isTop ? 1 : 2),
              ),
            ],
          ),
          child: Stack(
            children: [
              if (isTop)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 12.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.white.withValues(alpha: 0.06),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              Center(
                child: Text(
                  val,
                  style: TextStyle(
                    color: lightColor.withValues(alpha: isTop ? 0.98 : 0.92),
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                    height: 1.0,
                    shadows: [
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.6),
                        blurRadius: 3,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ),
              if (isTop)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 1.5.h,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.7),
                          blurRadius: 2,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                  ),
                )
              else
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 1.5.h,
                    color: primaryColor.withValues(alpha: 0.4),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _digital() {
    const color = Color(0xFF00E676);
    final style = TextStyle(
      color: color,
      fontSize: 28.sp,
      fontWeight: FontWeight.w700,
      fontFamily: 'monospace',
      shadows: [
        Shadow(color: color.withValues(alpha: 0.6), blurRadius: 8),
        Shadow(color: color.withValues(alpha: 0.3), blurRadius: 16),
      ],
    );
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('07', style: style),
        Container(
          height: 2.h,
          width: 44.w,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.transparent,
                color.withValues(alpha: 0.4),
                Colors.transparent,
              ],
            ),
          ),
          margin: EdgeInsets.symmetric(vertical: 6.h),
        ),
        Text('29', style: style),
      ],
    );
  }
  Widget _minimal() {
    final style = TextStyle(
      color: lightColor.withValues(alpha: 0.90),
      fontSize: 32.sp,
      fontWeight: FontWeight.w200,
      height: 1.1,
      letterSpacing: -1,
    );
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('07', style: style),
        Container(
          height: 1.h,
          width: 28.w,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.transparent,
                secondaryColor.withValues(alpha: 0.4),
                Colors.transparent,
              ],
            ),
          ),
          margin: EdgeInsets.symmetric(vertical: 8.h),
        ),
        Text('29', style: style),
      ],
    );
  }
  Widget _retro() {
    const color = Color(0xFFFFB300);
    const bg = Color(0xFF1A1200);
    final box = BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(6.w),
      border: Border.all(color: color.withValues(alpha: 0.4), width: 1.5),
      boxShadow: [
        BoxShadow(color: color.withValues(alpha: 0.2), blurRadius: 6),
      ],
    );
    final style = TextStyle(
      color: color,
      fontSize: 20.sp,
      fontWeight: FontWeight.w600,
      fontFamily: 'monospace',
      shadows: [Shadow(color: color.withValues(alpha: 0.5), blurRadius: 4)],
    );
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 54.w,
          height: 34.h,
          decoration: box,
          child: Center(child: Text('07', style: style)),
        ),
        SizedBox(height: 8.h),
        Container(
          width: 54.w,
          height: 34.h,
          decoration: box,
          child: Center(child: Text('29', style: style)),
        ),
      ],
    );
  }
  Widget _neon() {
    const h = Color(0xFF00E5FF);
    const m = Color(0xFFE040FB);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '07',
          style: TextStyle(
            color: h,
            fontSize: 30.sp,
            fontWeight: FontWeight.w700,
            shadows: [
              Shadow(color: h, blurRadius: 12),
              Shadow(color: h.withValues(alpha: 0.5), blurRadius: 24),
              Shadow(color: h.withValues(alpha: 0.3), blurRadius: 36),
            ],
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          '29',
          style: TextStyle(
            color: m,
            fontSize: 30.sp,
            fontWeight: FontWeight.w700,
            shadows: [
              Shadow(color: m, blurRadius: 12),
              Shadow(color: m.withValues(alpha: 0.5), blurRadius: 24),
              Shadow(color: m.withValues(alpha: 0.3), blurRadius: 36),
            ],
          ),
        ),
      ],
    );
  }
  Widget _matrix() {
    const color = Color(0xFF39FF14);
    final style = TextStyle(
      color: color,
      fontSize: 28.sp,
      fontWeight: FontWeight.w500,
      fontFamily: 'monospace',
      shadows: [
        Shadow(color: color.withValues(alpha: 0.7), blurRadius: 12),
        Shadow(color: color.withValues(alpha: 0.4), blurRadius: 20),
      ],
    );
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('07', style: style),
        Container(
          height: 2.h,
          width: 38.w,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.transparent,
                color.withValues(alpha: 0.3),
                Colors.transparent,
              ],
            ),
          ),
          margin: EdgeInsets.symmetric(vertical: 5.h),
        ),
        Text('29', style: style),
      ],
    );
  }
  Widget _boldBlock() {
    const color = Color(0xFFF59E0B);
    final style = TextStyle(
      color: primaryColor,
      fontSize: 22.sp,
      fontWeight: FontWeight.w900,
      shadows: [
        Shadow(
          color: Colors.black.withValues(alpha: 0.3),
          blurRadius: 2,
          offset: const Offset(0, 2),
        ),
      ],
    );
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 58.w,
          height: 36.h,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8.w),
            boxShadow: [
              BoxShadow(color: color.withValues(alpha: 0.4), blurRadius: 8),
            ],
          ),
          child: Center(child: Text('07', style: style)),
        ),
        SizedBox(height: 8.h),
        Container(
          width: 58.w,
          height: 36.h,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(8.w),
            boxShadow: [
              BoxShadow(color: color.withValues(alpha: 0.3), blurRadius: 8),
            ],
          ),
          child: Center(child: Text('29', style: style)),
        ),
      ],
    );
  }
  Widget _segmented() {
    const color = Color(0xFFFF6B35);
    const bg = Color(0xFF0D0D0D);
    final box = BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(6.w),
      border: Border.all(color: color.withValues(alpha: 0.3), width: 1.5),
      boxShadow: [
        BoxShadow(color: color.withValues(alpha: 0.2), blurRadius: 6),
      ],
    );
    final style = TextStyle(
      color: color,
      fontSize: 20.sp,
      fontWeight: FontWeight.w700,
      fontFamily: 'monospace',
      shadows: [Shadow(color: color.withValues(alpha: 0.6), blurRadius: 6)],
    );
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 58.w,
          height: 34.h,
          decoration: box,
          child: Center(child: Text('07', style: style)),
        ),
        SizedBox(height: 8.h),
        Container(
          width: 58.w,
          height: 34.h,
          decoration: box,
          child: Center(child: Text('29', style: style)),
        ),
      ],
    );
  }
}
