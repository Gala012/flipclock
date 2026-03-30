import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../main.dart';
import 'focus_flip_clock_dial_preview.dart';
import 'focus_flip_clock_theme_logic.dart';
class FocusFlipClockThemeView extends GetView<FocusFlipClockThemeLogic> {
  const FocusFlipClockThemeView({super.key});
  static const List<String> _dialNames = [
    'Flip Clock',
    'Digital',
    'Minimal',
    'Retro',
    'Neon',
    'Matrix',
    'Bold Block',
    'Segmented',
  ];
  static const List<String> _wallpaperCategories = [
    'All',
    'Space',
    'Landscape',
    'Art',
    'Illustration',
  ];
  static const List<Map<String, String>> _wallpapers = [
    {
      'path': 'assets/images/wallpaper/zen.png',
      'name': 'Zen',
      'category': 'Art',
    },
    {
      'path': 'assets/images/wallpaper/mountains_sunrise.jpg',
      'name': 'Sunrise',
      'category': 'Landscape',
    },
    {
      'path': 'assets/images/wallpaper/flowers.webp',
      'name': 'Flowers',
      'category': 'Art',
    },
    {
      'path': 'assets/images/wallpaper/koi_pond.webp',
      'name': 'Koi Pond',
      'category': 'Landscape',
    },
    {
      'path': 'assets/images/wallpaper/moon.webp',
      'name': 'Moon',
      'category': 'Space',
    },
    {
      'path': 'assets/images/wallpaper/ai_space.jpg',
      'name': 'Space',
      'category': 'Space',
    },
    {
      'path': 'assets/images/wallpaper/ai_nebula.jpg',
      'name': 'Nebula',
      'category': 'Space',
    },
    {
      'path': 'assets/images/wallpaper/ai_mountains.jpg',
      'name': 'Mountains',
      'category': 'Space',
    },
    {
      'path': 'assets/images/wallpaper/abstract.webp',
      'name': 'Abstract',
      'category': 'Art',
    },
    {
      'path': 'assets/images/wallpaper/camp.webp',
      'name': 'Camp',
      'category': 'Landscape',
    },
    {
      'path': 'assets/images/wallpaper/christmas.jpg',
      'name': 'Christmas',
      'category': 'Illustration',
    },
    {
      'path': 'assets/images/wallpaper/japan.webp',
      'name': 'Japan',
      'category': 'Illustration',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        automaticallyImplyLeading: false,
        title: Obx(() => _buildTabBar()),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: lightColor,
            size: 20.w,
          ),
          onPressed: () => Get.back(),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.close, color: lightColor, size: 22.w),
            onPressed: () => Get.back(),
          ),
        ],
      ),
      body: Obx(
        () => controller.currentTab.value == 0
            ? _buildDialTab()
            : _buildWallpaperTab(),
      ),
    );
  }
  Widget _buildTabBar() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(24.w),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [_buildTab('Dial', 0), _buildTab('Wallpaper', 1)],
      ),
    );
  }
  Widget _buildTab(String label, int idx) {
    final selected = controller.currentTab.value == idx;
    return GestureDetector(
      onTap: () => controller.currentTab.value = idx,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: selected ? accentColor : Colors.transparent,
          borderRadius: BorderRadius.circular(20.w),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: accentColor.withOpacity(0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? primaryColor : secondaryColor,
            fontSize: 14.sp,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
  Widget _buildDialTab() {
    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      itemCount: _dialNames.length,
      itemBuilder: (_, i) => Padding(
        padding: EdgeInsets.only(bottom: 20.h),
        child: _buildDialCard(i),
      ),
    );
  }
  Widget _buildDialCard(int idx) {
    return Obx(() {
      final selected = controller.selectedDial.value == idx;
      return GestureDetector(
        onTap: () => controller.selectedDial.value = idx,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          height: 220.h,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: selected
                  ? [cardColor.withOpacity(0.95), const Color(0xFF1A2332)]
                  : [cardColor.withOpacity(0.7), const Color(0xFF151D28)],
            ),
            borderRadius: BorderRadius.circular(20.w),
            border: Border.all(
              color: selected ? accentColor : Colors.white.withOpacity(0.05),
              width: selected ? 2.5 : 1.5,
            ),
            boxShadow: [
              if (selected)
                BoxShadow(
                  color: accentColor.withOpacity(0.3),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                  spreadRadius: 2,
                ),
              BoxShadow(
                color: Colors.black.withOpacity(selected ? 0.4 : 0.3),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Stack(
            children: [
              if (selected)
                Positioned(
                  top: -50.h,
                  right: -50.w,
                  child: Container(
                    width: 150.w,
                    height: 150.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          accentColor.withOpacity(0.15),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: EdgeInsets.all(20.w),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Container(
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(16.w),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.03),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.4),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Transform.scale(
                            scale: 1.8,
                            child: DialPreview(idx: idx),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 20.w),
                    Expanded(
                      flex: 2,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 6.h,
                            ),
                            decoration: BoxDecoration(
                              color: selected
                                  ? accentColor.withOpacity(0.15)
                                  : secondaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8.w),
                              border: Border.all(
                                color: selected
                                    ? accentColor.withOpacity(0.3)
                                    : Colors.white.withOpacity(0.05),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              '#${idx + 1}',
                              style: TextStyle(
                                color: selected ? accentColor : secondaryColor,
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            _dialNames[idx],
                            style: TextStyle(
                              color: lightColor,
                              fontSize: 18.sp,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                            ),
                            maxLines: 2,
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            _getDialDescription(idx),
                            style: TextStyle(
                              color: secondaryColor,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w400,
                              height: 1.4,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 16.h),
                          if (selected)
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 6.h,
                              ),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    successColor,
                                    successColor.withOpacity(0.8),
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(20.w),
                                boxShadow: [
                                  BoxShadow(
                                    color: successColor.withOpacity(0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.check_circle,
                                    color: Colors.white,
                                    size: 14.w,
                                  ),
                                  SizedBox(width: 4.w),
                                  Text(
                                    'Selected',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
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
            ],
          ),
        ),
      );
    });
  }
  String _getDialDescription(int idx) {
    return switch (idx) {
      0 => 'Classic flip animation with 3D effect',
      1 => 'Modern digital style with glow effect',
      2 => 'Clean minimal design for focus',
      3 => 'Vintage retro display with warm tone',
      4 => 'Vibrant neon lights effect',
      5 => 'Hacker-style matrix green display',
      6 => 'Bold colorful block design',
      7 => 'Segmented LED display style',
      _ => 'Elegant clock design',
    };
  }
  Widget _buildWallpaperTab() {
    return Column(
      children: [
        _buildCategoryBar(),
        Expanded(child: _buildWallpaperGrid()),
      ],
    );
  }
  Widget _buildCategoryBar() {
    return Container(
      margin: EdgeInsets.only(top: 12.h, bottom: 4.h),
      height: 30.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Expanded(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _wallpaperCategories.length,
              separatorBuilder: (context, i) => SizedBox(width: 8.w),
              itemBuilder: (_, i) => Obx(() {
                final selected =
                    controller.wallpaperCategory.value ==
                    _wallpaperCategories[i];
                return GestureDetector(
                  onTap: () => controller.wallpaperCategory.value =
                      _wallpaperCategories[i],
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: selected ? accentColor : cardColor,
                      borderRadius: BorderRadius.circular(20.w),
                    ),
                    child: Text(
                      _wallpaperCategories[i],
                      style: TextStyle(
                        color: selected ? primaryColor : secondaryColor,
                        fontSize: 13.sp,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildWallpaperGrid() {
    return Obx(() {
      final category = controller.wallpaperCategory.value;
      final items = category == 'All'
          ? _wallpapers
          : _wallpapers.where((w) => w['category'] == category).toList();
      return GridView.builder(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8.w,
          mainAxisSpacing: 8.h,
          childAspectRatio: 0.65,
        ),
        itemCount: items.length,
        itemBuilder: (_, i) => _buildWallpaperCard(items[i]),
      );
    });
  }
  Widget _buildWallpaperCard(Map<String, String> wallpaper) {
    return Obx(() {
      final selected = controller.selectedWallpaper.value == wallpaper['path'];
      return GestureDetector(
        onTap: () => controller.selectedWallpaper.value = wallpaper['path']!,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10.w),
              child: Image.asset(
                wallpaper['path']!,
                fit: BoxFit.cover,
                errorBuilder: (_, e, s) => Container(
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(10.w),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.image_not_supported,
                      color: secondaryColor,
                      size: 20.w,
                    ),
                  ),
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.w),
                border: Border.all(
                  color: selected ? successColor : Colors.transparent,
                  width: 2,
                ),
              ),
            ),
            if (selected)
              Positioned(
                bottom: 6.h,
                right: 6.w,
                child: Container(
                  width: 20.w,
                  height: 20.w,
                  decoration: BoxDecoration(
                    color: successColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check, color: Colors.white, size: 12.w),
                ),
              ),
          ],
        ),
      );
    });
  }
}
