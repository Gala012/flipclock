import 'package:get/get.dart';
import '../../services/user_preferences.dart';
class FocusFlipClockThemeLogic extends GetxController {
  final _prefs = UserPreferences.to;
  final RxInt currentTab = 0.obs;
  final RxInt selectedDial = 0.obs;
  final RxString selectedWallpaper = ''.obs;
  final RxString wallpaperCategory = 'All'.obs;
  @override
  void onInit() {
    super.onInit();
    _loadPreferences();
    _setupListeners();
  }
  void _loadPreferences() {
    selectedDial.value = _prefs.selectedDial;
    selectedWallpaper.value = _prefs.selectedWallpaper;
  }
  void _setupListeners() {
    ever(selectedDial, (dial) {
      _prefs.selectedDial = dial;
    });
    ever(selectedWallpaper, (wallpaper) {
      _prefs.selectedWallpaper = wallpaper;
    });
  }
}
