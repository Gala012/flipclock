import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../main.dart';
import 'focus_flip_clock_sound_logic.dart';
class FocusFlipClockSoundView extends GetView<FocusFlipClockSoundLogic> {
  const FocusFlipClockSoundView({super.key});
  static const List<Map<String, dynamic>> _scenes = [
    {
      'name': 'Rain',
      'icon': Icons.water_drop_outlined,
      'color': Color(0xFF3B82F6),
      'id': 'rain',
      'image': 'assets/images/sounds/rain.png',
    },
    {
      'name': 'Forest',
      'icon': Icons.forest_outlined,
      'color': Color(0xFF22C55E),
      'id': 'forest',
      'image': 'assets/images/sounds/forest.jpg',
    },
    {
      'name': 'Ocean',
      'icon': Icons.waves_outlined,
      'color': Color(0xFF0EA5E9),
      'id': 'ocean',
      'image': 'assets/images/sounds/ocean.jpg',
    },
    {
      'name': 'Whale',
      'icon': Icons.water_outlined,
      'color': Color(0xFF1D4ED8),
      'id': 'whale',
      'image': 'assets/images/sounds/whale.jpg',
    },
    {
      'name': 'Cave',
      'icon': Icons.landscape_outlined,
      'color': Color(0xFF78716C),
      'id': 'cave',
      'image': 'assets/images/sounds/cave.jpg',
    },
    {
      'name': 'Library',
      'icon': Icons.menu_book_outlined,
      'color': Color(0xFFB45309),
      'id': 'library',
      'image': 'assets/images/sounds/library.jpg',
    },
    {
      'name': 'Birds',
      'icon': Icons.flutter_dash_outlined,
      'color': Color(0xFF84CC16),
      'id': 'birds',
      'image': 'assets/images/sounds/birds.jpg',
    },
    {
      'name': 'Waterfall',
      'icon': Icons.water_damage_outlined,
      'color': Color(0xFF06B6D4),
      'id': 'waterfall',
      'image': 'assets/images/sounds/waterfall.jpg',
    },
    {
      'name': 'Seaside',
      'icon': Icons.beach_access_outlined,
      'color': Color(0xFF14B8A6),
      'id': 'seaside',
      'image': 'assets/images/sounds/seaside.jpg',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text('Sound Scene'),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: lightColor,
            size: 20.w,
          ),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          Expanded(child: _buildGrid()),
          Obx(
            () => controller.playingIndex.value >= 0
                ? _buildVolumeBar()
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
  Widget _buildGrid() {
    return GridView.builder(
      padding: EdgeInsets.all(16.w),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 12.h,
        childAspectRatio: 0.85,
      ),
      itemCount: _scenes.length,
      itemBuilder: (_, i) => _buildSceneCard(i),
    );
  }
  Widget _buildSceneCard(int idx) {
    return Obx(() {
      final isPlaying = controller.playingIndex.value == idx;
      final scene = _scenes[idx];
      return GestureDetector(
        onTap: () {
          controller.onSceneTap(idx);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.w),
            border: Border.all(
              color: isPlaying ? successColor : Colors.white.withOpacity(0.1),
              width: isPlaying ? 3 : 1.5,
            ),
            boxShadow: isPlaying
                ? [
                    BoxShadow(
                      color: successColor.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ]
                : [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16.w),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(scene['image'] as String, fit: BoxFit.cover),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withOpacity(0.3),
                        Colors.black.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),
                if (isPlaying)
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          successColor.withOpacity(0.2),
                          successColor.withOpacity(0.05),
                        ],
                      ),
                    ),
                  ),
                Positioned(
                  top: 12.h,
                  right: 12.w,
                  child: isPlaying
                      ? Container(
                          padding: EdgeInsets.all(8.w),
                          decoration: BoxDecoration(
                            color: successColor.withOpacity(0.9),
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: successColor.withOpacity(0.5),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: _buildWaveIcon(Colors.white),
                        )
                      : const SizedBox.shrink(),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 14.h,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.8),
                        ],
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          scene['name'] as String,
                          style: TextStyle(
                            color: lightColor,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5,
                          ),
                        ),
                        if (isPlaying) ...[
                          SizedBox(height: 4.h),
                          Row(
                            children: [
                              Container(
                                width: 6.w,
                                height: 6.w,
                                decoration: BoxDecoration(
                                  color: successColor,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              SizedBox(width: 6.w),
                              Text(
                                'Now Playing',
                                style: TextStyle(
                                  color: successColor,
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
  Widget _buildWaveIcon(Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (i) {
        final heights = [8.0, 12.0, 8.0];
        return Container(
          width: 2.5.w,
          height: heights[i].h,
          margin: EdgeInsets.symmetric(horizontal: 1.w),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2.w),
          ),
        );
      }),
    );
  }
  Widget _buildVolumeBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: cardColor,
        border: Border(
          top: BorderSide(color: secondaryColor.withOpacity(0.15)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Icon(Icons.volume_down_rounded, color: secondaryColor, size: 20.w),
            SizedBox(width: 10.w),
            Expanded(
              child: Obx(
                () => SliderTheme(
                  data: SliderThemeData(
                    trackHeight: 4.h,
                    thumbShape: RoundSliderThumbShape(enabledThumbRadius: 8.w),
                    activeTrackColor: accentColor,
                    inactiveTrackColor: primaryColor,
                    thumbColor: accentColor,
                  ),
                  child: Slider(
                    value: controller.volume.value,
                    onChanged: controller.onVolumeChanged,
                  ),
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Icon(Icons.volume_up_rounded, color: secondaryColor, size: 20.w),
          ],
        ),
      ),
    );
  }
}
