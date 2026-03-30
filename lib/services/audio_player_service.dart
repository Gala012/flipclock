import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';
import 'user_preferences.dart';
class AudioPlayerService extends GetxService {
  static AudioPlayerService get to => Get.find();
  final AudioPlayer _player = AudioPlayer();
  final RxInt playingIndex = (-1).obs;
  final RxDouble volume = 0.7.obs;
  final RxDouble position = 0.0.obs;
  final RxDouble duration = 0.0.obs;
  final RxString currentSceneName = ''.obs;
  static const List<String> sceneFiles = [
    'rain.mp3',
    'forest.mp3',
    'ocean.mp3',
    'whale.mp3',
    'cave.mp3',
    'library.mp3',
    'birds.mp3',
    'waterfall.mp3',
    'seaside.mp3',
  ];
  static const List<String> sceneNames = [
    'Rain',
    'Forest',
    'Ocean',
    'Whale',
    'Cave',
    'Library',
    'Birds',
    'Waterfall',
    'Seaside',
  ];
  final _prefs = UserPreferences.to;
  Future<AudioPlayerService> init() async {
    volume.value = _prefs.soundVolume;
    await _player.setVolume(volume.value);
    await _player.setReleaseMode(ReleaseMode.loop);
    _player.onPositionChanged.listen((p) {
      position.value = p.inMilliseconds.toDouble();
    });
    _player.onDurationChanged.listen((d) {
      duration.value = d.inMilliseconds.toDouble();
    });
    final savedIdx = _prefs.soundSceneId;
    if (savedIdx >= 0 && savedIdx < sceneFiles.length) {
      playingIndex.value = savedIdx;
      currentSceneName.value = sceneNames[savedIdx];
      await playScene(savedIdx);
    }
    return this;
  }
  @override
  void onClose() {
    _player.dispose();
    super.onClose();
  }
  Future<void> playScene(int idx) async {
    if (idx < 0 || idx >= sceneFiles.length) return;
    try {
      await _player.stop();
      final file = sceneFiles[idx];
      await _player.play(AssetSource('sounds/$file'));
      playingIndex.value = idx;
      currentSceneName.value = sceneNames[idx];
      _prefs.soundSceneId = idx;
    } catch (e) {
      playingIndex.value = -1;
      currentSceneName.value = '';
      _prefs.soundSceneId = -1;
      rethrow;
    }
  }
  Future<void> stopPlaying() async {
    await _player.stop();
    playingIndex.value = -1;
    currentSceneName.value = '';
    _prefs.soundSceneId = -1;
    position.value = 0.0;
  }
  Future<void> setVolume(double v) async {
    volume.value = v;
    await _player.setVolume(v);
    _prefs.soundVolume = v;
  }
  bool get isPlaying => playingIndex.value >= 0;
}
