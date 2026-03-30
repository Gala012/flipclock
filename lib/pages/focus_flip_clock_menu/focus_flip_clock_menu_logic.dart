import 'package:get/get.dart';
import '../../services/user_preferences.dart';
import '../../services/audio_player_service.dart';
class FocusFlipClockMenuLogic extends GetxController {
  final _prefs = UserPreferences.to;
  final _audioService = AudioPlayerService.to;
  final RxInt lastDuration = 25.obs;
  RxBool get isSoundPlaying => _audioService.playingIndex.value >= 0 ? true.obs : false.obs;
  RxInt get playingIndex => _audioService.playingIndex;
  RxString get currentSceneName => _audioService.currentSceneName;
  RxDouble get volume => _audioService.volume;
  RxDouble get position => _audioService.position;
  RxDouble get duration => _audioService.duration;
  @override
  void onInit() {
    super.onInit();
    lastDuration.value = _prefs.lastFocusDuration;
  }
  @override
  void onReady() {
    super.onReady();
    _refreshState();
  }
  void _refreshState() {
    lastDuration.value = _prefs.lastFocusDuration;
  }
  void onStartFocusTap() {
    _prefs.lastFocusDuration = lastDuration.value;
    Get.toNamed('/focus_running', arguments: {
      'totalSeconds': lastDuration.value * 60,
      'mode': 'normal',
      'isUnlimited': false,
    });
  }
  Future<void> onVolumeChanged(double v) async {
    await _audioService.setVolume(v);
  }
  Future<void> onStopSound() async {
    await _audioService.stopPlaying();
  }
}
