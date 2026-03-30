import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../main.dart';
import 'focus_flip_clock_menu_logic.dart';
class FocusFlipClockMenuView extends GetView<FocusFlipClockMenuLogic> {
  const FocusFlipClockMenuView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080E1A),
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          'MENU',
          style: TextStyle(
            color: lightColor.withOpacity(0.8),
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            letterSpacing: 4,
          ),
        ),
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        toolbarHeight: 64.h,
        actions: [
          GestureDetector(
            onTap: () => Get.toNamed('/settings'),
            child: Container(
              width: 36.w,
              height: 36.w,
              margin: EdgeInsets.only(right: 16.w),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.06),
                border: Border.all(color: Colors.white.withOpacity(0.08)),
              ),
              child: Icon(
                Icons.settings_outlined,
                color: lightColor.withOpacity(0.7),
                size: 18.w,
              ),
            ),
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () => Get.back(),
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            children: [
              _buildAmbientBackground(),
              SafeArea(
                bottom: false,
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16.w,
                          vertical: 4.h,
                        ),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {},
                              child: Column(
                                children: [
                                  _buildFocusHeroCard(),
                                  SizedBox(height: 10.h),
                                  Row(
                                    children: [
                                      Expanded(child: _buildLandscapeCard()),
                                      SizedBox(width: 10.w),
                                      Expanded(child: _buildThemeCard()),
                                    ],
                                  ),
                                  SizedBox(height: 10.h),
                                  _buildSoundCard(),
                                  SizedBox(height: 10.h),
                                  _buildBottomBar(),
                                ],
                              ),
                            ),
                            SizedBox(height: 16.h),
                          ],
                        ),
                      ),
                    ),
                    Obx(
                      () => controller.playingIndex.value >= 0
                          ? _buildMusicProgressBar()
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildAmbientBackground() {
    return Positioned.fill(
      child: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0E1628), Color(0xFF080E1A)],
              ),
            ),
          ),
          Positioned(
            top: -80,
            left: -80,
            child: _glowBlob(200, accentColor.withOpacity(0.14)),
          ),
          Positioned(
            top: 200,
            right: -60,
            child: _glowBlob(180, successColor.withOpacity(0.07)),
          ),
          Positioned(
            bottom: 80,
            left: 20,
            child: _glowBlob(160, accentColor.withOpacity(0.05)),
          ),
        ],
      ),
    );
  }
  Widget _glowBlob(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(colors: [color, Colors.transparent]),
      ),
    );
  }
  Widget _buildFocusHeroCard() {
    return GestureDetector(
      onTap: () => Get.toNamed('/focus_setup'),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22.w),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1D2338), Color(0xFF111625)],
          ),
          border: Border.all(color: accentColor.withOpacity(0.3), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: accentColor.withOpacity(0.18),
              blurRadius: 28,
              offset: const Offset(0, 10),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22.w),
          child: Stack(
            children: [
              Positioned(
                top: -30,
                right: -30,
                child: _glowBlob(180, accentColor.withOpacity(0.2)),
              ),
              Padding(
                padding: EdgeInsets.all(20.w),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(child: _buildFocusCardLeft()),
                    SizedBox(width: 20.w),
                    _buildFocusStartBtn(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildFocusCardLeft() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
              decoration: BoxDecoration(
                color: accentColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(6.w),
                border: Border.all(color: accentColor.withOpacity(0.4)),
              ),
              child: Text(
                'FOCUS MODE',
                style: TextStyle(
                  color: accentColor,
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Text(
          'Deep Work\nSession',
          style: TextStyle(
            color: lightColor,
            fontSize: 22.sp,
            fontWeight: FontWeight.w800,
            height: 1.2,
            letterSpacing: 0.5,
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          'Pomodoro · Flip · Exam',
          style: TextStyle(
            color: secondaryColor.withOpacity(0.7),
            fontSize: 11.sp,
            letterSpacing: 0.5,
          ),
        ),
        SizedBox(height: 16.h),
        Obx(() {
          final last = controller.lastDuration.value;
          final chips = [
            last - 1,
            last,
            last + 1,
          ].where((v) => v > 0).take(3).toList();
          return Row(
            children: chips.map((min) {
              final isSelected = min == last;
              return Padding(
                padding: EdgeInsets.only(right: 8.w),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 5.h,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? accentColor.withOpacity(0.2)
                        : Colors.white.withOpacity(0.04),
                    borderRadius: BorderRadius.circular(8.w),
                    border: Border.all(
                      color: isSelected
                          ? accentColor.withOpacity(0.7)
                          : Colors.white.withOpacity(0.08),
                    ),
                  ),
                  child: Text(
                    '${min}m',
                    style: TextStyle(
                      color: isSelected ? accentColor : secondaryColor,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              );
            }).toList(),
          );
        }),
      ],
    );
  }
  Widget _buildFocusStartBtn() {
    return GestureDetector(
      onTap: controller.onStartFocusTap,
      child: Column(
        children: [
          Container(
            width: 60.w,
            height: 60.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [accentColor, Color(0xFFD97706)],
              ),
              boxShadow: [
                BoxShadow(
                  color: accentColor.withOpacity(0.55),
                  blurRadius: 20,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Icon(
              Icons.play_arrow_rounded,
              color: primaryColor,
              size: 32.w,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'START',
            style: TextStyle(
              color: accentColor.withOpacity(0.9),
              fontSize: 10.sp,
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildLandscapeCard() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        height: 148.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18.w),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF171E2E), Color(0xFF0F1420)],
          ),
          border: Border.all(color: Colors.white.withOpacity(0.07), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18.w),
          child: Stack(
            children: [
              Positioned(
                top: -40,
                right: -40,
                child: _glowBlob(120, const Color(0xFF60A5FA).withOpacity(0.1)),
              ),
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3B82F6).withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10.w),
                        border: Border.all(
                          color: const Color(0xFF3B82F6).withOpacity(0.2),
                        ),
                      ),
                      child: Icon(
                        Icons.stay_current_landscape_rounded,
                        color: const Color(0xFF60A5FA),
                        size: 20.w,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      'Landscape',
                      style: TextStyle(
                        color: lightColor,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildMiniFlipCard('10'),
                        SizedBox(width: 5.w),
                        Text(
                          ':',
                          style: TextStyle(
                            color: accentColor.withOpacity(0.8),
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(width: 5.w),
                        _buildMiniFlipCard('30'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildMiniFlipCard(String val) {
    return Container(
      width: 36.w,
      height: 40.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6.w),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF232C3E), Color(0xFF131820)],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.08), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          Center(
            child: Text(
              val,
              style: TextStyle(
                color: lightColor,
                fontSize: 19.sp,
                fontWeight: FontWeight.w800,
                height: 1.0,
              ),
            ),
          ),
          Positioned(
            top: 19.h,
            left: 0,
            right: 0,
            child: Container(height: 1.h, color: primaryColor.withOpacity(0.9)),
          ),
        ],
      ),
    );
  }
  Widget _buildThemeCard() {
    return GestureDetector(
      onTap: () => Get.toNamed('/theme'),
      child: Container(
        height: 148.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18.w),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A1628), Color(0xFF0F0E1A)],
          ),
          border: Border.all(color: Colors.white.withOpacity(0.07), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18.w),
          child: Stack(
            children: [
              Positioned(
                bottom: -40,
                left: -30,
                child: _glowBlob(130, const Color(0xFFA78BFA).withOpacity(0.1)),
              ),
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: const Color(0xFF8B5CF6).withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10.w),
                        border: Border.all(
                          color: const Color(0xFF8B5CF6).withOpacity(0.2),
                        ),
                      ),
                      child: Icon(
                        Icons.tune_rounded,
                        color: const Color(0xFFA78BFA),
                        size: 20.w,
                      ),
                    ),
                    SizedBox(height: 10.h),
                    Text(
                      'Dial &\nWallpaper',
                      style: TextStyle(
                        color: lightColor,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w700,
                        height: 1.3,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Customize →',
                      style: TextStyle(
                        color: const Color(0xFFA78BFA).withOpacity(0.8),
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildSoundCard() {
    return GestureDetector(
      onTap: () => Get.toNamed('/sound'),
      child: Obx(() {
        final isPlaying = controller.isSoundPlaying.value;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18.w),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: isPlaying
                  ? [const Color(0xFF0F2420), const Color(0xFF0A1810)]
                  : [const Color(0xFF141C1A), const Color(0xFF0D1310)],
            ),
            border: Border.all(
              color: isPlaying
                  ? successColor.withOpacity(0.5)
                  : Colors.white.withOpacity(0.07),
              width: isPlaying ? 1.5 : 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: isPlaying
                    ? successColor.withOpacity(0.2)
                    : Colors.black.withOpacity(0.4),
                blurRadius: isPlaying ? 24 : 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18.w),
            child: Stack(
              children: [
                if (isPlaying)
                  Positioned(
                    right: -30,
                    top: -30,
                    child: _glowBlob(120, successColor.withOpacity(0.2)),
                  ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 16.h,
                  ),
                  child: Row(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: EdgeInsets.all(10.w),
                        decoration: BoxDecoration(
                          color: isPlaying
                              ? successColor.withOpacity(0.2)
                              : successColor.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(12.w),
                          border: Border.all(
                            color: isPlaying
                                ? successColor.withOpacity(0.5)
                                : successColor.withOpacity(0.15),
                          ),
                        ),
                        child: isPlaying
                            ? _buildSoundWaveIcon()
                            : Icon(
                                Icons.headphones_rounded,
                                color: successColor,
                                size: 22.w,
                              ),
                      ),
                      SizedBox(width: 16.w),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Sound Scene',
                            style: TextStyle(
                              color: lightColor,
                              fontSize: 15.sp,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            'Ambient noise for focus',
                            style: TextStyle(
                              color: isPlaying
                                  ? successColor.withOpacity(0.9)
                                  : secondaryColor,
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: isPlaying
                              ? successColor.withOpacity(0.2)
                              : Colors.white.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(8.w),
                          border: Border.all(
                            color: isPlaying
                                ? successColor.withOpacity(0.4)
                                : Colors.white.withOpacity(0.08),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.chevron_right_rounded,
                              color: isPlaying ? successColor : secondaryColor,
                              size: 16.w,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
  Widget _buildSoundWaveIcon() {
    final heights = [10.0, 16.0, 10.0, 16.0];
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: List.generate(
        4,
        (i) => Container(
          width: 3.w,
          height: heights[i].h,
          margin: EdgeInsets.symmetric(horizontal: 1.w),
          decoration: BoxDecoration(
            color: successColor,
            borderRadius: BorderRadius.circular(2.w),
          ),
        ),
      ),
    );
  }
  Widget _buildBottomBar() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 8.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18.w),
        color: Colors.white.withOpacity(0.04),
        border: Border.all(color: Colors.white.withOpacity(0.07)),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildBottomItem(
              Icons.alarm_rounded,
              'Hourly Chime',
              accentColor.withOpacity(0.8),
              accentColor.withOpacity(0.1),
              () => Get.toNamed('/chime'),
            ),
          ),
          Container(
            width: 1,
            height: 40.h,
            color: Colors.white.withOpacity(0.08),
          ),
          Expanded(
            child: _buildBottomItem(
              Icons.emoji_events_rounded,
              'Focus Stats',
              const Color(0xFFFBBF24),
              const Color(0xFFFBBF24).withOpacity(0.1),
              () => Get.toNamed('/stats'),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildBottomItem(
    IconData icon,
    String label,
    Color iconColor,
    Color bgColor,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 38.w,
              height: 38.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: bgColor,
                border: Border.all(color: iconColor.withOpacity(0.3)),
              ),
              child: Icon(icon, color: iconColor, size: 19.w),
            ),
            SizedBox(width: 10.w),
            Text(
              label,
              style: TextStyle(
                color: secondaryColor,
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildMusicProgressBar() {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF0F2420), Color(0xFF0A1810)],
        ),
        border: Border(
          top: BorderSide(color: successColor.withOpacity(0.3), width: 1.5),
        ),
        boxShadow: [
          BoxShadow(
            color: successColor.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(6.w),
                    decoration: BoxDecoration(
                      color: successColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8.w),
                      border: Border.all(color: successColor.withOpacity(0.4)),
                    ),
                    child: _buildSoundWaveIcon(),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Obx(
                          () => Text(
                            controller.currentSceneName.value,
                            style: TextStyle(
                              color: lightColor,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          'Now Playing',
                          style: TextStyle(
                            color: successColor.withOpacity(0.8),
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.stop_circle_outlined,
                      color: secondaryColor,
                      size: 26.w,
                    ),
                    onPressed: controller.onStopSound,
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Icon(
                    Icons.volume_down_rounded,
                    color: secondaryColor,
                    size: 18.w,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Obx(
                      () => SliderTheme(
                        data: SliderThemeData(
                          trackHeight: 3.h,
                          thumbShape: RoundSliderThumbShape(
                            enabledThumbRadius: 6.w,
                          ),
                          activeTrackColor: successColor,
                          inactiveTrackColor: secondaryColor.withOpacity(0.2),
                          thumbColor: successColor,
                          overlayShape: RoundSliderOverlayShape(
                            overlayRadius: 12.w,
                          ),
                        ),
                        child: Slider(
                          value: controller.volume.value,
                          onChanged: controller.onVolumeChanged,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Icon(
                    Icons.volume_up_rounded,
                    color: secondaryColor,
                    size: 18.w,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
