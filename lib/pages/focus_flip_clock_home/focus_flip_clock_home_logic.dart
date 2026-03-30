import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../services/user_preferences.dart';
import '../../utils/index.dart';
import '../focus_flip_clock_settings/focus_flip_clock_settings_logic.dart';
class FocusFlipClockHomeLogic extends GetxController with WidgetsBindingObserver {
  final _prefs = UserPreferences.to;
  final RxString currentHour = ''.obs;
  final RxString currentMinute = ''.obs;
  final RxString amPm = ''.obs;
  final RxString dateLabel = ''.obs;
  final RxString dailyQuote = ''.obs;
  final RxString quoteAuthor = ''.obs;
  final RxBool controlsVisible = true.obs;
  final RxBool isLandscape = false.obs;
  final RxInt selectedDial = 0.obs;
  final RxString selectedWallpaper = ''.obs;
  Timer? _clockTimer;
  Timer? _hideTimer;
  int _currentQuoteIndex = 0;
  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);
    _updateTime();
    _updateDate();
    _loadDailyQuote();
    _loadThemeSettings();
    _startClock();
    _startHideTimer();
  }
  void _loadThemeSettings() {
    final newDial = _prefs.selectedDial;
    final newWallpaper = _prefs.selectedWallpaper;
    if (selectedDial.value != newDial) {
      selectedDial.value = newDial;
    }
    if (selectedWallpaper.value != newWallpaper) {
      selectedWallpaper.value = newWallpaper;
    }
  }
  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    _clockTimer?.cancel();
    _hideTimer?.cancel();
    super.onClose();
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshAllData();
    }
  }
  void _refreshAllData() {
    _loadThemeSettings();
    _loadDailyQuote();
    _updateDate();
    _updateTime();
  }
  void _startClock() {
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateTime();
    });
  }
  void _updateTime() {
    final now = DateTime.now();
    final use24h = _prefs.use24h;
    if (use24h) {
      currentHour.value = now.hour.toString().padLeft(2, '0');
      amPm.value = '';
    } else {
      final h = now.hour % 12;
      currentHour.value = (h == 0 ? 12 : h).toString().padLeft(2, '0');
      amPm.value = now.hour < 12 ? 'AM' : 'PM';
    }
    currentMinute.value = now.minute.toString().padLeft(2, '0');
  }
  void _updateDate() {
    final now = DateTime.now();
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    final weekday = weekdays[now.weekday - 1];
    final month = months[now.month - 1];
    dateLabel.value = '$month ${now.day}, ${now.year} · $weekday';
  }
  void _loadDailyQuote() {
    final custom = _prefs.customQuote;
    if (custom.isNotEmpty && _prefs.showQuote) {
      dailyQuote.value = custom;
      quoteAuthor.value = '';
      return;
    }
    if (_prefs.showQuote) {
      final quotes = FocusFlipClockSettingsLogic.quotes;
      _currentQuoteIndex = (DateTime.now().dayOfYear % quotes.length).toInt();
      final quote = quotes[_currentQuoteIndex];
      dailyQuote.value = quote['text'] ?? '';
      quoteAuthor.value = quote['author'] ?? '';
    } else {
      dailyQuote.value = '';
      quoteAuthor.value = '';
    }
  }
  void refreshQuote() {
    if (!_prefs.showQuote) {
      errorToast('Quote display is disabled');
      return;
    }
    final custom = _prefs.customQuote;
    if (custom.isNotEmpty) {
      errorToast('Using custom quote');
      return;
    }
    final quotes = FocusFlipClockSettingsLogic.quotes;
    _currentQuoteIndex = (_currentQuoteIndex + 1) % quotes.length;
    final quote = quotes[_currentQuoteIndex];
    dailyQuote.value = quote['text'] ?? '';
    quoteAuthor.value = quote['author'] ?? '';
    successToast('Quote refreshed');
  }
  void _startHideTimer() {
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(seconds: 5), () {
      controlsVisible.value = false;
    });
  }
  void resetHideTimer() {
    _startHideTimer();
  }
  void onScreenTap(bool isLandscape) {
    if (isLandscape) {
      onPortraitTap();
      return;
    }
    if (!controlsVisible.value) {
      controlsVisible.value = true;
      _startHideTimer();
    } else {
      _startHideTimer();
      Get.toNamed('/menu');
    }
  }
  void onFocusTap() {
    _startHideTimer();
    Get.toNamed('/focus_setup');
  }
  void onLandscapeTap() {
    isLandscape.value = true;
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }
  void onPortraitTap() {
    isLandscape.value = false;
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }
  @override
  void onReady() {
    super.onReady();
    _refreshAllData();
  }
  void refreshTheme() {
    _loadThemeSettings();
  }
  void refreshData() {
    _refreshAllData();
  }
}
extension _DateTimeExt on DateTime {
  int get dayOfYear {
    final start = DateTime(year, 1, 1);
    return difference(start).inDays;
  }
}
