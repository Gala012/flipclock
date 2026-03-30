import 'package:get/get.dart';
import '../../db_focus_flip_clock/data.dart';
import '../../db_focus_flip_clock/db_focus_flip_clock_entity.dart';
import '../../utils/index.dart';
class LabelStat {
  final String name;
  final String color;
  final int durationSeconds;
  double percentage;
  LabelStat({
    required this.name,
    required this.color,
    required this.durationSeconds,
    this.percentage = 0,
  });
}
class DayBar {
  final String label;
  final int normalSeconds;
  final int flipSeconds;
  final int examSeconds;
  int get total => normalSeconds + flipSeconds + examSeconds;
  const DayBar({
    required this.label,
    this.normalSeconds = 0,
    this.flipSeconds = 0,
    this.examSeconds = 0,
  });
}
class FocusFlipClockStatsLogic extends GetxController {
  final _db = AppDatabase.to;
  final RxInt distributionTab = 0.obs;
  final RxBool isLoading = false.obs;
  final RxString weekLabel = ''.obs;
  final RxString weekTotalLabel = '0 h 0 m'.obs;
  final RxList<DayBar> weekBars = <DayBar>[].obs;
  final RxList<double> hourlyData = List<double>.filled(24, 0.0).obs;
  final RxInt normalTotal = 0.obs;
  final RxInt flipTotal = 0.obs;
  final RxInt examTotal = 0.obs;
  final RxList<LabelStat> labelStats = <LabelStat>[].obs;
  final RxString distribRangeLabel = ''.obs;
  final RxInt distribTotalSeconds = 0.obs;
  late DateTime _currentWeekStart;
  DateTime? _customStart;
  DateTime? _customEnd;
  @override
  void onInit() {
    super.onInit();
    _currentWeekStart = _weekStart(DateTime.now());
    _updateWeekLabel();
    loadWeekData();
    ever(distributionTab, (_) => loadDistributionData());
  }
  DateTime _weekStart(DateTime d) {
    final diff = d.weekday - 1;
    return DateTime(d.year, d.month, d.day - diff);
  }
  void _updateWeekLabel() {
    final weekNum = _isoWeekNumber(_currentWeekStart);
    weekLabel.value = '${_currentWeekStart.year} W${weekNum.toString().padLeft(2, '0')}';
  }
  int _isoWeekNumber(DateTime d) {
    final startOfYear = DateTime(d.year, 1, 1);
    final dayDiff = d.difference(startOfYear).inDays;
    return ((dayDiff + startOfYear.weekday - 1) ~/ 7) + 1;
  }
  Future<void> loadWeekData() async {
    try {
      isLoading.value = true;
      final end = _currentWeekStart.add(const Duration(days: 6));
      final records = await _db.getRecordsByDateRange(
        getDateString(_currentWeekStart),
        getDateString(end),
      );
      _buildWeekBars(records);
      _buildHourlyData(records);
      _buildModeStats(records);
      _buildWeekTotal(records);
    } catch (e) {
      errorToast('Failed to load stats');
    } finally {
      isLoading.value = false;
    }
    loadDistributionData();
  }
  void _buildWeekBars(List<FocusRecord> records) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final bars = List.generate(7, (i) {
      final day = _currentWeekStart.add(Duration(days: i));
      final dayStr = getDateString(day);
      final dayRecords = records.where((r) => r.createdAt == dayStr).toList();
      return DayBar(
        label: days[i],
        normalSeconds: dayRecords.where((r) => r.mode == 'normal').fold(0, (s, r) => s + r.duration),
        flipSeconds: dayRecords.where((r) => r.mode == 'flip').fold(0, (s, r) => s + r.duration),
        examSeconds: dayRecords.where((r) => r.mode == 'exam').fold(0, (s, r) => s + r.duration),
      );
    });
    weekBars.assignAll(bars);
  }
  void _buildHourlyData(List<FocusRecord> records) {
    final hours = List<double>.filled(24, 0.0);
    for (final r in records) {
      try {
        final h = DateTime.parse(r.startTime).hour;
        hours[h] += r.duration / 3600.0;
      } catch (_) {}
    }
    final maxVal = hours.reduce((a, b) => a > b ? a : b);
    if (maxVal > 0) {
      for (int i = 0; i < 24; i++) {
        hours[i] = hours[i] / maxVal;
      }
    }
    hourlyData.assignAll(hours);
  }
  void _buildModeStats(List<FocusRecord> records) {
    normalTotal.value = records.where((r) => r.mode == 'normal').fold(0, (s, r) => s + r.duration);
    flipTotal.value = records.where((r) => r.mode == 'flip').fold(0, (s, r) => s + r.duration);
    examTotal.value = records.where((r) => r.mode == 'exam').fold(0, (s, r) => s + r.duration);
  }
  void _buildWeekTotal(List<FocusRecord> records) {
    final total = records.fold(0, (s, r) => s + r.duration);
    weekTotalLabel.value = _formatDuration(total);
  }
  String _formatDuration(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    return '$h h $m m';
  }
  String formatModeTotal(int seconds) {
    final h = seconds ~/ 3600;
    final m = (seconds % 3600) ~/ 60;
    if (h > 0) return '${h}h ${m}m';
    return '${m}m';
  }
  void goToPreviousWeek() {
    _currentWeekStart = _currentWeekStart.subtract(const Duration(days: 7));
    _updateWeekLabel();
    loadWeekData();
  }
  void goToNextWeek() {
    final next = _currentWeekStart.add(const Duration(days: 7));
    if (next.isAfter(DateTime.now())) return;
    _currentWeekStart = next;
    _updateWeekLabel();
    loadWeekData();
  }
  Future<void> loadDistributionData() async {
    try {
      late String start;
      late String end;
      final now = DateTime.now();
      switch (distributionTab.value) {
        case 0:
          start = end = getDateString(now);
          distribRangeLabel.value = start;
          break;
        case 1:
          final ws = _weekStart(now);
          start = getDateString(ws);
          end = getDateString(ws.add(const Duration(days: 6)));
          distribRangeLabel.value = '$start - $end';
          break;
        case 2:
          start = getDateString(DateTime(now.year, now.month, 1));
          end = getDateString(DateTime(now.year, now.month + 1, 0));
          distribRangeLabel.value = '$start - $end';
          break;
        case 3:
          if (_customStart == null || _customEnd == null) {
            distribRangeLabel.value = 'Select date range';
            labelStats.clear();
            distribTotalSeconds.value = 0;
            return;
          }
          start = getDateString(_customStart!);
          end = getDateString(_customEnd!);
          distribRangeLabel.value = '$start - $end';
          break;
        default:
          return;
      }
      final records = await _db.getRecordsByDateRange(start, end);
      await _buildLabelStats(records);
    } catch (e) {
      errorToast('Failed to load distribution');
    }
  }
  Future<void> _buildLabelStats(List<FocusRecord> records) async {
    final allLabels = await _db.getLabels();
    final labelMap = {for (final l in allLabels) l.id: l};
    final Map<String, int> durByLabel = {};
    final Map<String, String> colorByLabel = {};
    int noLabelDur = 0;
    for (final r in records) {
      if (r.labelId != null && labelMap.containsKey(r.labelId)) {
        final label = labelMap[r.labelId]!;
        durByLabel[label.name] = (durByLabel[label.name] ?? 0) + r.duration;
        colorByLabel[label.name] = label.color;
      } else {
        noLabelDur += r.duration;
      }
    }
    if (noLabelDur > 0) {
      durByLabel['No Label'] = noLabelDur;
      colorByLabel['No Label'] = '#94A3B8';
    }
    final total = durByLabel.values.fold(0, (s, v) => s + v);
    distribTotalSeconds.value = total;
    final stats = durByLabel.entries.map((e) {
      return LabelStat(
        name: e.key,
        color: colorByLabel[e.key] ?? '#94A3B8',
        durationSeconds: e.value,
        percentage: total > 0 ? (e.value / total * 100) : 0,
      );
    }).toList();
    stats.sort((a, b) => b.durationSeconds.compareTo(a.durationSeconds));
    labelStats.assignAll(stats);
  }
  void setCustomDateRange(DateTime start, DateTime end) {
    _customStart = start;
    _customEnd = end;
    loadDistributionData();
  }
}
