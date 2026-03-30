import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import '../../db_focus_flip_clock/data.dart';
import '../../db_focus_flip_clock/db_focus_flip_clock_entity.dart';
import '../../services/user_preferences.dart';
import '../../utils/index.dart';
class FocusFlipClockFocusRunningLogic extends GetxController {
  final _db = AppDatabase.to;
  final _prefs = UserPreferences.to;
  final RxBool isPaused = false.obs;
  final RxInt elapsedSeconds = 0.obs;
  final RxInt remainingSeconds = 0.obs;
  final RxBool isUnlimited = false.obs;
  final RxString modeName = ''.obs;
  final RxString labelName = ''.obs;
  final RxString timerDisplay = '00:00'.obs;
  final RxString progressText = ''.obs;
  final RxDouble progressValue = 0.0.obs;
  final RxInt currentSegmentIndex = 0.obs;
  final RxString currentSegmentName = ''.obs;
  final RxInt segmentElapsedSeconds = 0.obs;
  late String _mode;
  int? _labelId;
  int _totalSeconds = 0;
  late DateTime _startTime;
  Timer? _timer;
  List<ExamSegment> _examSegments = [];
  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>? ?? {};
    _totalSeconds = args['totalSeconds'] as int? ?? 1500;
    _mode = args['mode'] as String? ?? 'normal';
    _labelId = args['labelId'] as int?;
    isUnlimited.value = args['isUnlimited'] as bool? ?? false;
    labelName.value = args['labelName'] as String? ?? '';
    modeName.value = _modeDisplayName(_mode);
    if (_mode == 'exam') {
      final segmentsData = args['examSegments'] as List? ?? [];
      _examSegments = segmentsData
          .map((e) => ExamSegment.fromMap(e as Map<String, dynamic>))
          .toList();
      if (_examSegments.isNotEmpty) {
        currentSegmentName.value = _examSegments[0].name;
      }
    }
    remainingSeconds.value = _totalSeconds;
    _startTime = DateTime.now();
    _updateDisplay();
    _startTimer();
    if (_prefs.keepScreenOn) {
      WakelockPlus.enable();
    }
  }
  @override
  void onClose() {
    _timer?.cancel();
    WakelockPlus.disable();
    super.onClose();
  }
  String _modeDisplayName(String mode) {
    switch (mode) {
      case 'flip':
        return 'Flip Mode';
      case 'exam':
        return 'Exam Mode';
      default:
        return 'Focus Mode';
    }
  }
  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (isPaused.value) return;
      elapsedSeconds.value++;
      segmentElapsedSeconds.value++;
      if (!isUnlimited.value) {
        remainingSeconds.value = (_totalSeconds - elapsedSeconds.value).clamp(
          0,
          _totalSeconds,
        );
      }
      if (_mode == 'exam' && _examSegments.isNotEmpty) {
        _checkSegmentTransition();
      }
      _updateDisplay();
      if (!isUnlimited.value && remainingSeconds.value == 0) {
        _timer?.cancel();
        _onComplete();
      }
    });
  }
  void _checkSegmentTransition() {
    if (currentSegmentIndex.value >= _examSegments.length) return;
    final currentSegment = _examSegments[currentSegmentIndex.value];
    final segmentDuration = currentSegment.durationMinutes * 60;
    if (segmentElapsedSeconds.value >= segmentDuration) {
      _moveToNextSegment();
    }
  }
  void _moveToNextSegment() {
    if (currentSegmentIndex.value < _examSegments.length - 1) {
      currentSegmentIndex.value++;
      segmentElapsedSeconds.value = 0;
      currentSegmentName.value = _examSegments[currentSegmentIndex.value].name;
      successToast('Next section: ${currentSegmentName.value}');
    }
  }
  void skipToNextSegment() {
    if (_mode != 'exam' || _examSegments.isEmpty) return;
    if (currentSegmentIndex.value >= _examSegments.length - 1) {
      errorToast('Already at last section');
      return;
    }
    _moveToNextSegment();
  }
  void _updateDisplay() {
    if (isUnlimited.value) {
      final mins = elapsedSeconds.value ~/ 60;
      final secs = elapsedSeconds.value % 60;
      timerDisplay.value =
          '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
      progressText.value = '${mins}m elapsed';
      progressValue.value = 0;
    } else {
      if (_mode == 'exam' &&
          _examSegments.isNotEmpty &&
          currentSegmentIndex.value < _examSegments.length) {
        final currentSegment = _examSegments[currentSegmentIndex.value];
        final segmentDuration = currentSegment.durationMinutes * 60;
        final segmentRemaining = (segmentDuration - segmentElapsedSeconds.value)
            .clamp(0, segmentDuration);
        final mins = segmentRemaining ~/ 60;
        final secs = segmentRemaining % 60;
        timerDisplay.value =
            '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
        progressText.value =
            'Section ${currentSegmentIndex.value + 1}/${_examSegments.length}';
        progressValue.value = segmentDuration > 0
            ? segmentElapsedSeconds.value / segmentDuration
            : 0.0;
      } else {
        final mins = remainingSeconds.value ~/ 60;
        final secs = remainingSeconds.value % 60;
        timerDisplay.value =
            '${mins.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
        final totalMins = _totalSeconds ~/ 60;
        final elapsedMins = elapsedSeconds.value ~/ 60;
        progressText.value = '$elapsedMins/$totalMins min';
        progressValue.value = _totalSeconds > 0
            ? elapsedSeconds.value / _totalSeconds
            : 0.0;
      }
    }
  }
  void togglePause() {
    isPaused.toggle();
  }
  void onAbandonTap() {
    Get.dialog(
      _buildConfirmDialog(
        title: 'Abandon Focus?',
        message: 'Your progress will be saved.',
        confirmText: 'Abandon',
        confirmColor: const Color(0xFFEF4444),
        onConfirm: () async {
          Get.back();
          await _saveRecord();
          Get.until((route) => route.settings.name == '/home');
        },
      ),
    );
  }
  Future<void> _onComplete() async {
    await _saveRecord();
    _showCompleteDialog();
  }
  void _showCompleteDialog() {
    final mins = elapsedSeconds.value ~/ 60;
    final secs = elapsedSeconds.value % 60;
    final durStr = mins > 0 ? '${mins}m ${secs}s' : '${secs}s';
    Get.dialog(_buildCompleteDialog(durStr), barrierDismissible: false);
  }
  Widget _buildCompleteDialog(String durStr) {
    return AlertDialog(
      backgroundColor: const Color(0xFF1E2937),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.emoji_events_rounded,
            color: Color(0xFFF59E0B),
            size: 52,
          ),
          const SizedBox(height: 12),
          const Text(
            'Focus Complete!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'You focused for $durStr',
            style: const TextStyle(color: Colors.grey, fontSize: 14),
            textAlign: TextAlign.center,
          ),
          if (labelName.value.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              labelName.value,
              style: const TextStyle(color: Color(0xFFF59E0B), fontSize: 13),
            ),
          ],
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF59E0B),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {
                Get.back();
                Get.until((route) => route.settings.name == '/home');
              },
              child: const Text(
                'Done',
                style: TextStyle(
                  color: Color(0xFF0F172A),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildConfirmDialog({
    required String title,
    required String message,
    required String confirmText,
    required Color confirmColor,
    required VoidCallback onConfirm,
  }) {
    return AlertDialog(
      backgroundColor: const Color(0xFF1E2937),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      content: Text(
        message,
        style: const TextStyle(color: Colors.grey, fontSize: 14),
      ),
      actions: [
        TextButton(
          onPressed: () => Get.back(),
          child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: confirmColor),
          onPressed: onConfirm,
          child: Text(
            confirmText,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
  Future<void> _saveRecord() async {
    try {
      final now = DateTime.now();
      final record = FocusRecord(
        startTime: _startTime.toString(),
        endTime: now.toString(),
        duration: elapsedSeconds.value,
        mode: _mode,
        labelId: _labelId,
        createdAt: getDateString(_startTime),
      );
      await _db.insertRecord(record);
    } catch (e) {
      errorToast('Failed to save focus record');
    }
  }
  String get displayMinutes => timerDisplay.value.split(':')[0];
  String get displaySeconds => timerDisplay.value.split(':')[1];
}
