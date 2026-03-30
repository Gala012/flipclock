import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../main.dart';
import 'focus_flip_clock_stats_logic.dart';
class FocusFlipClockStatsView extends GetView<FocusFlipClockStatsLogic> {
  const FocusFlipClockStatsView({super.key});
  static const List<String> _weekDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const List<String> _distTabs = ['Day', 'Week', 'Month', 'Custom'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text('Focus Stats'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: lightColor, size: 20.w),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() => controller.isLoading.value
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildWeekSummary(),
                  SizedBox(height: 16.h),
                  _buildWeekBarChart(),
                  SizedBox(height: 12.h),
                  _buildHourDistChart(),
                  SizedBox(height: 12.h),
                  _buildModeStats(),
                  SizedBox(height: 20.h),
                  _buildDistributionSection(),
                  SizedBox(height: 24.h),
                ],
              ),
            )),
    );
  }
  Widget _buildWeekSummary() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(14.w)),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('This Week', style: TextStyle(color: secondaryColor, fontSize: 13.sp)),
              SizedBox(height: 4.h),
              Obx(() {
                final parts = controller.weekTotalLabel.value.split(' ');
                return RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(text: parts[0], style: TextStyle(color: lightColor, fontSize: 32.sp, fontWeight: FontWeight.w700)),
                      TextSpan(text: ' h ', style: TextStyle(color: secondaryColor, fontSize: 16.sp)),
                      TextSpan(text: parts[2], style: TextStyle(color: lightColor, fontSize: 32.sp, fontWeight: FontWeight.w700)),
                      TextSpan(text: ' m', style: TextStyle(color: secondaryColor, fontSize: 16.sp)),
                    ],
                  ),
                );
              }),
            ],
          ),
          const Spacer(),
          Row(
            children: [
              GestureDetector(
                onTap: controller.goToPreviousWeek,
                child: Icon(Icons.chevron_left, color: secondaryColor, size: 20.w),
              ),
              Obx(() => Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                decoration: BoxDecoration(color: primaryColor, borderRadius: BorderRadius.circular(8.w)),
                child: Text(controller.weekLabel.value, style: TextStyle(color: secondaryColor, fontSize: 12.sp)),
              )),
              GestureDetector(
                onTap: controller.goToNextWeek,
                child: Icon(Icons.chevron_right, color: secondaryColor, size: 20.w),
              ),
            ],
          ),
        ],
      ),
    );
  }
  Widget _buildWeekBarChart() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(14.w)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Daily Focus', style: TextStyle(color: lightColor, fontSize: 14.sp, fontWeight: FontWeight.w500)),
              const Spacer(),
              _buildLegendDot(accentColor, 'Focus'),
              SizedBox(width: 10.w),
              _buildLegendDot(const Color(0xFF3B82F6), 'Flip'),
              SizedBox(width: 10.w),
              _buildLegendDot(const Color(0xFFEF4444), 'Exam'),
            ],
          ),
          SizedBox(height: 12.h),
          Obx(() {
            final bars = controller.weekBars;
            if (bars.isEmpty) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 24.h),
                  child: Text('No records this week', style: TextStyle(color: secondaryColor, fontSize: 13.sp)),
                ),
              );
            }
            final maxVal = bars.map((b) => b.total).reduce((a, b) => a > b ? a : b);
            return SizedBox(
              height: 120.h,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: bars.asMap().entries.map((entry) {
                  final bar = entry.value;
                  final ratio = maxVal > 0 ? bar.total / maxVal : 0.0;
                  return Expanded(
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 2.w),
                      height: (100 * ratio).h + 4,
                      decoration: BoxDecoration(
                        color: bar.total > 0 ? accentColor : accentColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(4.w),
                      ),
                    ),
                  );
                }).toList(),
              ),
            );
          }),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _weekDays
                .map((d) => Text(d, style: TextStyle(color: secondaryColor, fontSize: 11.sp)))
                .toList(),
          ),
          SizedBox(height: 8.h),
          Text(
            'Cross-day focus stats counted from start day',
            style: TextStyle(color: secondaryColor.withOpacity(0.6), fontSize: 10.sp),
          ),
        ],
      ),
    );
  }
  Widget _buildLegendDot(Color color, String label) {
    return Row(
      children: [
        Container(width: 8.w, height: 8.w, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        SizedBox(width: 4.w),
        Text(label, style: TextStyle(color: secondaryColor, fontSize: 11.sp)),
      ],
    );
  }
  Widget _buildHourDistChart() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(14.w)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Time Distribution', style: TextStyle(color: lightColor, fontSize: 14.sp, fontWeight: FontWeight.w500)),
          SizedBox(height: 12.h),
          Obx(() => SizedBox(
            height: 70.h,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(24, (i) {
                final val = controller.hourlyData[i];
                return Expanded(
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 1.w),
                    height: (50 * val).h + 2,
                    decoration: BoxDecoration(
                      color: accentColor.withOpacity(val > 0 ? (0.3 + val * 0.7) : 0.1),
                      borderRadius: BorderRadius.circular(2.w),
                    ),
                  ),
                );
              }),
            ),
          )),
          SizedBox(height: 8.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['0', '6', '12', '18', '24']
                .map((t) => Text(t + 'h', style: TextStyle(color: secondaryColor, fontSize: 10.sp)))
                .toList(),
          ),
        ],
      ),
    );
  }
  Widget _buildModeStats() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(14.w)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('By Mode', style: TextStyle(color: lightColor, fontSize: 14.sp, fontWeight: FontWeight.w500)),
          SizedBox(height: 12.h),
          Obx(() => Row(
            children: [
              _buildModeItem('Focus', controller.formatModeTotal(controller.normalTotal.value), accentColor),
              _buildModeItem('Flip', controller.formatModeTotal(controller.flipTotal.value), const Color(0xFF3B82F6)),
              _buildModeItem('Exam', controller.formatModeTotal(controller.examTotal.value), const Color(0xFFEF4444)),
            ],
          )),
        ],
      ),
    );
  }
  Widget _buildModeItem(String name, String dur, Color color) {
    return Expanded(
      child: Column(
        children: [
          Container(
            width: 36.w,
            height: 36.w,
            decoration: BoxDecoration(color: color.withOpacity(0.15), shape: BoxShape.circle),
            child: Center(
              child: Text(name[0], style: TextStyle(color: color, fontSize: 15.sp, fontWeight: FontWeight.bold)),
            ),
          ),
          SizedBox(height: 6.h),
          Text(name, style: TextStyle(color: secondaryColor, fontSize: 11.sp)),
          SizedBox(height: 2.h),
          Text(dur, style: TextStyle(color: lightColor, fontSize: 12.sp, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
  Widget _buildDistributionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Focus Distribution', style: TextStyle(color: lightColor, fontSize: 16.sp, fontWeight: FontWeight.w600)),
        SizedBox(height: 12.h),
        _buildDistTabs(),
        SizedBox(height: 8.h),
        Obx(() => Text(controller.distribRangeLabel.value, style: TextStyle(color: secondaryColor, fontSize: 12.sp))),
        SizedBox(height: 16.h),
        Obx(() {
          if (controller.labelStats.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 32.h),
                child: Text('No focus records for this period', style: TextStyle(color: secondaryColor, fontSize: 13.sp)),
              ),
            );
          }
          return Column(
            children: [
              _buildDonutChart(),
              SizedBox(height: 16.h),
              _buildLabelList(),
            ],
          );
        }),
      ],
    );
  }
  Widget _buildDistTabs() {
    return Obx(() => Row(
      children: List.generate(_distTabs.length, (i) {
        final selected = controller.distributionTab.value == i;
        return GestureDetector(
          onTap: () {
            if (i == 3) {
              _showCustomDatePicker();
            } else {
              controller.distributionTab.value = i;
            }
          },
          child: Container(
            margin: EdgeInsets.only(right: 8.w),
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
            decoration: BoxDecoration(
              color: selected ? accentColor : cardColor,
              borderRadius: BorderRadius.circular(20.w),
            ),
            child: Text(
              _distTabs[i],
              style: TextStyle(
                color: selected ? primaryColor : secondaryColor,
                fontSize: 13.sp,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        );
      }),
    ));
  }
  void _showCustomDatePicker() async {
    final now = DateTime.now();
    final range = await showDateRangePicker(
      context: Get.context!,
      firstDate: DateTime(now.year - 2),
      lastDate: now,
      builder: (ctx, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: ColorScheme.dark(primary: accentColor, surface: cardColor),
        ),
        child: child!,
      ),
    );
    if (range != null) {
      controller.distributionTab.value = 3;
      controller.setCustomDateRange(range.start, range.end);
    }
  }
  Widget _buildDonutChart() {
    return Obx(() {
      final stats = controller.labelStats;
      final total = controller.distribTotalSeconds.value;
      final h = total ~/ 3600;
      final m = (total % 3600) ~/ 60;
      return Center(
        child: SizedBox(
          width: 180.w,
          height: 180.w,
          child: CustomPaint(
            painter: _DonutChartPainter(stats),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('${h}h ${m}m', style: TextStyle(color: lightColor, fontSize: 18.sp, fontWeight: FontWeight.w700)),
                  Text('Total', style: TextStyle(color: secondaryColor, fontSize: 12.sp)),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
  Widget _buildLabelList() {
    return Obx(() {
      final stats = controller.labelStats;
      return Container(
        decoration: BoxDecoration(color: cardColor, borderRadius: BorderRadius.circular(14.w)),
        child: Column(
          children: List.generate(stats.length, (i) {
            final item = stats[i];
            final color = Color(int.parse(item.color.replaceFirst('#', '0xFF')));
            final h = item.durationSeconds ~/ 3600;
            final m = (item.durationSeconds % 3600) ~/ 60;
            final durStr = h > 0 ? '${h}h ${m}m' : '${m}m';
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              decoration: BoxDecoration(
                border: i < stats.length - 1
                    ? Border(bottom: BorderSide(color: secondaryColor.withOpacity(0.1)))
                    : null,
              ),
              child: Row(
                children: [
                  Container(width: 10.w, height: 10.w, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
                  SizedBox(width: 10.w),
                  Text(item.name, style: TextStyle(color: lightColor, fontSize: 14.sp)),
                  const Spacer(),
                  Text('${item.percentage.toStringAsFixed(0)}%', style: TextStyle(color: secondaryColor, fontSize: 13.sp)),
                  SizedBox(width: 16.w),
                  Text(durStr, style: TextStyle(color: accentColor, fontSize: 13.sp, fontWeight: FontWeight.w500)),
                ],
              ),
            );
          }),
        ),
      );
    });
  }
}
class _DonutChartPainter extends CustomPainter {
  final List<LabelStat> stats;
  _DonutChartPainter(this.stats);
  @override
  void paint(Canvas canvas, Size size) {
    if (stats.isEmpty) return;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 8;
    const strokeWidth = 22.0;
    double startAngle = -1.5707963;
    for (final item in stats) {
      final color = Color(int.parse(item.color.replaceFirst('#', '0xFF')));
      final sweep = item.percentage / 100 * 2 * 3.14159;
      final paint = Paint()
        ..color = color
        ..strokeWidth = strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweep - 0.05,
        false,
        paint,
      );
      startAngle += sweep;
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
