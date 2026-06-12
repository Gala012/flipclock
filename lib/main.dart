import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:focus_flip_clock/pages/focus_flip_clock_ride/focus_flip_clock_ride_binding.dart';
import 'package:focus_flip_clock/pages/focus_flip_clock_ride/focus_flip_clock_ride_view.dart';
import 'package:focus_flip_clock/pages/focus_flip_clock_settings/focus_flip_clock_settings_round.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'db_focus_flip_clock/data.dart';
import '../pages/focus_flip_clock_home/focus_flip_clock_home_binding.dart';
import '../pages/focus_flip_clock_home/focus_flip_clock_home_view.dart';
import '../pages/focus_flip_clock_menu/focus_flip_clock_menu_binding.dart';
import '../pages/focus_flip_clock_menu/focus_flip_clock_menu_view.dart';
import '../pages/focus_flip_clock_focus_setup/focus_flip_clock_focus_setup_binding.dart';
import '../pages/focus_flip_clock_focus_setup/focus_flip_clock_focus_setup_view.dart';
import '../pages/focus_flip_clock_focus_running/focus_flip_clock_focus_running_binding.dart';
import '../pages/focus_flip_clock_focus_running/focus_flip_clock_focus_running_view.dart';
import '../pages/focus_flip_clock_theme/focus_flip_clock_theme_binding.dart';
import '../pages/focus_flip_clock_theme/focus_flip_clock_theme_view.dart';
import '../pages/focus_flip_clock_sound/focus_flip_clock_sound_binding.dart';
import '../pages/focus_flip_clock_sound/focus_flip_clock_sound_view.dart';
import '../pages/focus_flip_clock_chime/focus_flip_clock_chime_binding.dart';
import '../pages/focus_flip_clock_chime/focus_flip_clock_chime_view.dart';
import '../pages/focus_flip_clock_stats/focus_flip_clock_stats_binding.dart';
import '../pages/focus_flip_clock_stats/focus_flip_clock_stats_view.dart';
import '../pages/focus_flip_clock_settings/focus_flip_clock_settings_binding.dart';
import '../pages/focus_flip_clock_settings/focus_flip_clock_settings_view.dart';
import 'services/user_preferences.dart';
import 'services/audio_player_service.dart';
const Color primaryColor = Color(0xFF0F172A);
const Color accentColor = Color(0xFFF59E0B);
const Color secondaryColor = Color(0xFF64748B);
const Color successColor = Color(0xFF22C55E);
const Color lightColor = Color(0xFFF8FAFC);
const Color cardColor = Color(0xFF1E2937);
final RouteObserver<PageRoute> routeObserver = RouteObserver<PageRoute>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarBrightness: Brightness.dark),
  );
  await _initServices();
  runApp(const MyApp());
}
Future<void> _initServices() async {
  await Get.putAsync(() => UserPreferences().init());
  await Get.putAsync(() async => AppDatabase());
  await Get.putAsync(() => AudioPlayerService().init());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          getPages: WeiClock,
          initialRoute: '/',
          navigatorObservers: [routeObserver],
          theme: ThemeData(
            useMaterial3: true,
            primaryColor: primaryColor,
            scaffoldBackgroundColor: primaryColor,
            colorScheme: ColorScheme.dark(
              primary: accentColor,
              surface: cardColor,
              onSurface: lightColor,
            ),
            appBarTheme: AppBarTheme(
              elevation: 0,
              scrolledUnderElevation: 0,
              centerTitle: true,
              backgroundColor: primaryColor,
              titleTextStyle: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 17.sp,
                color: lightColor,
              ),
              iconTheme: IconThemeData(size: 22.w, color: lightColor),
            ),
          ),
        );
      },
    );
  }
}
List<GetPage<dynamic>> WeiClock = [
  GetPage(
    name: '/',
    page: () => const FocusFlipClockRideView(),
    binding: FocusFlipClockRideBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/home',
    page: () => const FocusFlipClockHomeView(),
    binding: FocusFlipClockHomeBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/menu',
    page: () => const FocusFlipClockMenuView(),
    binding: FocusFlipClockMenuBinding(),
    transition: Transition.zoom,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/focus_setup',
    page: () => const FocusFlipClockFocusSetupView(),
    binding: FocusFlipClockFocusSetupBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/focus_round',
    page: () => const FocusFlipClockSettingsRound(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/focus_running',
    page: () => const FocusFlipClockFocusRunningView(),
    binding: FocusFlipClockFocusRunningBinding(),
    transition: Transition.cupertino,
    popGesture: false,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/theme',
    page: () => const FocusFlipClockThemeView(),
    binding: FocusFlipClockThemeBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/sound',
    page: () => const FocusFlipClockSoundView(),
    binding: FocusFlipClockSoundBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/chime',
    page: () => const FocusFlipClockChimeView(),
    binding: FocusFlipClockChimeBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/stats',
    page: () => const FocusFlipClockStatsView(),
    binding: FocusFlipClockStatsBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
  GetPage(
    name: '/settings',
    page: () => const FocusFlipClockSettingsView(),
    binding: FocusFlipClockSettingsBinding(),
    transition: Transition.cupertino,
    popGesture: true,
    preventDuplicates: false,
  ),
];