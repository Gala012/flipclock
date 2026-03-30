import 'package:get/get.dart';
import '../../services/audio_player_service.dart';
import '../../utils/index.dart';
class FocusFlipClockSoundLogic extends GetxController {
  final _audioService = AudioPlayerService.to;
  RxInt get playingIndex => _audioService.playingIndex;
  RxDouble get volume => _audioService.volume;
  Future<void> onSceneTap(int idx) async {
    if (playingIndex.value == idx) {
      await _audioService.stopPlaying();
    } else {
      try {
        await _audioService.playScene(idx);
        await Future.delayed(const Duration(milliseconds: 300));
        Get.back();
      } catch (e) {
        errorToast('Failed to load audio, please try again');
      }
    }
  }
  Future<void> onVolumeChanged(double v) async {
    await _audioService.setVolume(v);
  }
}
