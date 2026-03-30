import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../components/focus_flip_clock_dial.dart';
import '../../main.dart';
import 'focus_flip_clock_home_logic.dart';
class FocusFlipClockHomeView extends StatefulWidget {
  const FocusFlipClockHomeView({super.key});
  @override
  State<FocusFlipClockHomeView> createState() => _FocusFlipClockHomeViewState();
}
class _FocusFlipClockHomeViewState extends State<FocusFlipClockHomeView>
    with WidgetsBindingObserver, RouteAware {
  FocusFlipClockHomeLogic get controller => Get.find<FocusFlipClockHomeLogic>();
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute) {
      routeObserver.subscribe(this, route);
    }
  }
  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
  @override
  void didPopNext() {
    controller.refreshData();
  }
  @override
  void didPush() {
  }
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      controller.refreshData();
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      body: OrientationBuilder(
        builder: (context, orientation) {
          final isLandscape = orientation == Orientation.landscape;
          controller.isLandscape.value = isLandscape;
          return GestureDetector(
            onTap: () => controller.onScreenTap(isLandscape),
            behavior: HitTestBehavior.opaque,
            child: Stack(
              children: [
                _buildBackground(),
                SafeArea(
                  child: Stack(
                    children: [
                      Obx(
                        () => AnimatedOpacity(
                          duration: const Duration(milliseconds: 400),
                          opacity: controller.controlsVisible.value ? 1.0 : 0.0,
                          child: IgnorePointer(
                            ignoring: !controller.controlsVisible.value,
                            child: _buildControls(isLandscape),
                          ),
                        ),
                      ),
                      Center(child: _buildClock(isLandscape)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
  Widget _buildControls(bool isLandscape) {
    if (isLandscape) {
      return const SizedBox.shrink();
    }
    return Column(
      children: [
        _buildTopInfo(),
        const Spacer(),
        SizedBox(height: 240.h),
        const Spacer(),
        _buildBottomBar(),
      ],
    );
  }
  Widget _buildBackground() {
    return Obx(() {
      final wallpaper = controller.selectedWallpaper.value;
      if (wallpaper.isEmpty) {
        return Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 1.5,
                colors: [Color(0xFF151E32), Color(0xFF0A1020)],
              ),
            ),
          ),
        );
      }
      return Positioned.fill(
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              wallpaper,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                decoration: const BoxDecoration(
                  gradient: RadialGradient(
                    center: Alignment.center,
                    radius: 1.5,
                    colors: [Color(0xFF151E32), Color(0xFF0A1020)],
                  ),
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.3),
                    Colors.black.withOpacity(0.5),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
  Widget _buildTopInfo() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 10.w,
                  vertical: 4.h,
                ),
                decoration: BoxDecoration(
                  color: cardColor.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(20.w),
                ),
                child: Obx(
                  () => Text(
                    controller.dateLabel.value,
                    style: TextStyle(
                      color: accentColor,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Obx(() {
            if (controller.dailyQuote.value.isEmpty) {
              return const SizedBox.shrink();
            }
            return Container(
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                color: cardColor.withOpacity(0.6),
                borderRadius: BorderRadius.circular(12.w),
                border: Border.all(
                  color: lightColor.withOpacity(0.1),
                  width: 1,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 2.h),
                    child: Icon(
                      Icons.format_quote_rounded,
                      color: accentColor.withOpacity(0.6),
                      size: 20.w,
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          controller.dailyQuote.value,
                          style: TextStyle(
                            color: lightColor.withOpacity(0.95),
                            fontSize: 13.sp,
                            fontStyle: FontStyle.italic,
                            height: 1.4,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (controller.quoteAuthor.value.isNotEmpty) ...[
                          SizedBox(height: 6.h),
                          Text(
                            '— ${controller.quoteAuthor.value}',
                            style: TextStyle(
                              color: accentColor.withOpacity(0.8),
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w),
                  InkWell(
                    onTap: controller.refreshQuote,
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: EdgeInsets.all(6.w),
                      child: Icon(
                        Icons.refresh_rounded,
                        color: accentColor.withOpacity(0.7),
                        size: 18.w,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
  Widget _buildClock(bool isLandscape) {
    return Obx(
      () => FocusFlipClockDial(
        dialIndex: controller.selectedDial.value,
        hour: controller.currentHour.value,
        minute: controller.currentMinute.value,
        amPm: controller.amPm.value,
        isLandscape: isLandscape,
      ),
    );
  }
  Widget _buildBottomBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
      child: _buildBottomBarContent(),
    );
  }
  Widget _buildBottomBarContent() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Obx(
          () => _buildIconBtn(
            controller.isLandscape.value
                ? Icons.screen_rotation_outlined
                : Icons.screen_rotation_outlined,
            onTap: controller.isLandscape.value
                ? controller.onPortraitTap
                : controller.onLandscapeTap,
          ),
        ),
        Flexible(
          child: Text(
            'Tap screen to open menu',
            style: TextStyle(
              color: lightColor.withOpacity(0.8),
              fontSize: 12.sp,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        GestureDetector(
          onTap: controller.onFocusTap,
          child: Container(
            width: 56.w,
            height: 56.w,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [accentColor, Color(0xFFD97706)],
              ),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: accentColor.withOpacity(0.5),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Icon(Icons.timer_outlined, color: primaryColor, size: 28.w),
          ),
        ),
      ],
    );
  }
  Widget _buildIconBtn(IconData icon, {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44.w,
        height: 44.w,
        decoration: BoxDecoration(
          color: cardColor.withOpacity(0.8),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: lightColor.withOpacity(0.9), size: 22.w),
      ),
    );
  }
}
