import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';
import '../../services/user_preferences.dart';
import '../../utils/index.dart';
class FocusFlipClockChimeLogic extends GetxController {
  final _prefs = UserPreferences.to;
  final RxBool enabled = false.obs;
  final RxInt startHour = 8.obs;
  final RxInt endHour = 22.obs;
  final AudioPlayer _player = AudioPlayer();
  Timer? _chimeTimer;
  @override
  void onInit() {
    super.onInit();
    _loadSettings();
    _scheduleChimeCheck();
  }
  @override
  void onClose() {
    _chimeTimer?.cancel();
    _player.dispose();
    super.onClose();
  }
  void _loadSettings() {
    enabled.value = _prefs.chimeEnabled;
    startHour.value = _prefs.chimeStartHour;
    endHour.value = _prefs.chimeEndHour;
  }
  void onEnabledChanged(bool v) {
    enabled.value = v;
    _prefs.chimeEnabled = v;
    if (v) {
      _scheduleChimeCheck();
    } else {
      _chimeTimer?.cancel();
    }
  }
  void onStartHourChanged(int h) {
    if (h >= endHour.value) {
      errorToast('Start time must be before end time');
      return;
    }
    startHour.value = h;
    _prefs.chimeStartHour = h;
  }
  void onEndHourChanged(int h) {
    if (h <= startHour.value) {
      errorToast('End time must be after start time');
      return;
    }
    endHour.value = h;
    _prefs.chimeEndHour = h;
  }
  void _scheduleChimeCheck() {
    _chimeTimer?.cancel();
    if (!enabled.value) return;
    final now = DateTime.now();
    final nextMinute = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour,
      now.minute + 1,
    );
    final delay = nextMinute.difference(now);
    _chimeTimer = Timer(delay, () {
      _checkAndChime();
      _chimeTimer = Timer.periodic(const Duration(minutes: 1), (_) {
        _checkAndChime();
      });
    });
  }
  Future<void> _checkAndChime() async {
    if (!enabled.value) return;
    final now = DateTime.now();
    if (now.minute != 0) return;
    if (now.hour < startHour.value || now.hour >= endHour.value) return;
    try {
      await _player.stop();
      final hour12 = now.hour == 0
          ? 12
          : (now.hour > 12 ? now.hour - 12 : now.hour);
      final file = 'voice_$hour12.mp3';
      await _player.play(AssetSource('sounds/$file'));
    } catch (_) {}
  }
}
