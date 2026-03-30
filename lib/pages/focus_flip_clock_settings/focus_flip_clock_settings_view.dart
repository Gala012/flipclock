import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../main.dart';
import 'focus_flip_clock_settings_logic.dart';
class FocusFlipClockSettingsView extends GetView<FocusFlipClockSettingsLogic> {
  const FocusFlipClockSettingsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: const Text('Settings'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: lightColor, size: 20.w),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildGroupHeader('Clock'),
            _buildGroup([
              _buildToggleItem('24-Hour Format', 'Show time in 24h mode', Icons.access_time_rounded, controller.use24h, controller.onUse24hChanged),
            ]),
            SizedBox(height: 20.h),
            _buildGroupHeader('Focus'),
            _buildGroup([
              _buildToggleItem('Keep Screen On', 'Screen stays on during focus', Icons.screen_lock_portrait_outlined, controller.keepScreenOn, controller.onKeepScreenOnChanged),
            ]),
            SizedBox(height: 20.h),
            _buildGroupHeader('Daily Quote'),
            _buildGroup([
              _buildToggleItem('Show Quote', 'Display motivational quote', Icons.format_quote_outlined, controller.showQuote, controller.onShowQuoteChanged),
              Obx(() => _buildNavItem(
                'Custom Quote',
                controller.customQuote.value.isEmpty ? 'Set your own quote' : 'Using custom quote',
                Icons.edit_outlined,
                () => _showQuoteDialog()
              )),
              _buildNavItem('Browse Quotes', 'Choose from built-in quotes', Icons.library_books_outlined, () => _showQuotesListDialog()),
            ]),
            SizedBox(height: 20.h),
            _buildGroupHeader('About'),
            _buildGroup([
              _buildInfoItem('Version', 'v1.0.0'),
            ]),
            SizedBox(height: 32.h),
          ],
        ),
      ),
    );
  }
  Widget _buildGroupHeader(String title) {
    return Padding(
      padding: EdgeInsets.only(left: 4.w, bottom: 8.h),
      child: Text(
        title,
        style: TextStyle(
          color: secondaryColor,
          fontSize: 13.sp,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
  Widget _buildGroup(List<Widget> items) {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14.w),
      ),
      child: Column(
        children: List.generate(items.length, (i) {
          return Column(
            children: [
              items[i],
              if (i < items.length - 1)
                Divider(height: 1, indent: 52.w, color: secondaryColor.withOpacity(0.1)),
            ],
          );
        }),
      ),
    );
  }
  Widget _buildToggleItem(String title, String subtitle, IconData icon, RxBool value, ValueChanged<bool> onChanged) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        children: [
          Container(
            width: 36.w,
            height: 36.w,
            decoration: BoxDecoration(color: primaryColor, borderRadius: BorderRadius.circular(8.w)),
            child: Icon(icon, color: secondaryColor, size: 20.w),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: lightColor, fontSize: 14.sp)),
                if (subtitle.isNotEmpty)
                  Text(subtitle, style: TextStyle(color: secondaryColor, fontSize: 11.sp)),
              ],
            ),
          ),
          Obx(() => Switch(
            value: value.value,
            onChanged: onChanged,
            activeColor: accentColor,
            activeTrackColor: accentColor.withOpacity(0.3),
            inactiveThumbColor: secondaryColor,
            inactiveTrackColor: primaryColor,
          )),
        ],
      ),
    );
  }
  Widget _buildNavItem(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Row(
          children: [
            Container(
              width: 36.w,
              height: 36.w,
              decoration: BoxDecoration(color: primaryColor, borderRadius: BorderRadius.circular(8.w)),
              child: Icon(icon, color: secondaryColor, size: 20.w),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(color: lightColor, fontSize: 14.sp)),
                  if (subtitle.isNotEmpty)
                    Text(subtitle, style: TextStyle(color: secondaryColor, fontSize: 11.sp)),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: secondaryColor, size: 20.w),
          ],
        ),
      ),
    );
  }
  Widget _buildInfoItem(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Row(
        children: [
          Container(
            width: 36.w,
            height: 36.w,
            decoration: BoxDecoration(color: primaryColor, borderRadius: BorderRadius.circular(8.w)),
            child: Icon(Icons.info_outline_rounded, color: secondaryColor, size: 20.w),
          ),
          SizedBox(width: 12.w),
          Text(label, style: TextStyle(color: lightColor, fontSize: 14.sp)),
          const Spacer(),
          Text(value, style: TextStyle(color: secondaryColor, fontSize: 13.sp)),
        ],
      ),
    );
  }
  void _showQuoteDialog() {
    final ctrl = TextEditingController(text: controller.customQuote.value);
    Get.dialog(
      Dialog(
        backgroundColor: cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.w)),
        child: Padding(
          padding: EdgeInsets.all(20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.edit_outlined, color: accentColor, size: 20.w),
                  SizedBox(width: 8.w),
                  Text('Custom Quote', style: TextStyle(color: lightColor, fontSize: 16.sp, fontWeight: FontWeight.w600)),
                ],
              ),
              SizedBox(height: 12.h),
              TextField(
                controller: ctrl,
                maxLength: 150,
                maxLines: 4,
                minLines: 3,
                autofocus: true,
                style: TextStyle(color: lightColor, fontSize: 14.sp),
                decoration: InputDecoration(
                  hintText: 'Enter your motivational quote...',
                  hintStyle: TextStyle(color: secondaryColor, fontSize: 13.sp),
                  filled: true,
                  fillColor: primaryColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10.w),
                    borderSide: BorderSide.none,
                  ),
                  counterStyle: TextStyle(color: secondaryColor, fontSize: 11.sp),
                ),
              ),
              if (controller.customQuote.value.isNotEmpty) ...[
                SizedBox(height: 8.h),
                Text(
                  'Currently using custom quote. Clear to use daily quotes.',
                  style: TextStyle(color: secondaryColor.withOpacity(0.8), fontSize: 11.sp, fontStyle: FontStyle.italic),
                ),
              ],
              SizedBox(height: 12.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (controller.customQuote.value.isNotEmpty)
                    GestureDetector(
                      onTap: () {
                        controller.onClearCustomQuote();
                        Get.back();
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                        decoration: BoxDecoration(
                          color: primaryColor,
                          borderRadius: BorderRadius.circular(8.w),
                          border: Border.all(color: secondaryColor.withOpacity(0.3)),
                        ),
                        child: Text('Clear', style: TextStyle(color: secondaryColor, fontSize: 14.sp)),
                      ),
                    )
                  else
                    const SizedBox(),
                  Row(
                    children: [
                      TextButton(
                        onPressed: () => Get.back(),
                        child: Text('Cancel', style: TextStyle(color: secondaryColor, fontSize: 14.sp)),
                      ),
                      SizedBox(width: 8.w),
                      GestureDetector(
                        onTap: () {
                          final text = ctrl.text.trim();
                          if (text.isEmpty) {
                            controller.onClearCustomQuote();
                          } else {
                            controller.onSaveCustomQuote(text);
                          }
                          Get.back();
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
                          decoration: BoxDecoration(
                            color: accentColor,
                            borderRadius: BorderRadius.circular(8.w),
                          ),
                          child: Text('Save', style: TextStyle(color: primaryColor, fontSize: 14.sp, fontWeight: FontWeight.w600)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  void _showQuotesListDialog() {
    final quotes = controller.getQuotesList();
    Get.dialog(
      Dialog(
        backgroundColor: cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.w)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.all(20.w),
              child: Row(
                children: [
                  Icon(Icons.library_books_outlined, color: accentColor, size: 22.w),
                  SizedBox(width: 12.w),
                  Text(
                    'Browse Quotes',
                    style: TextStyle(
                      color: lightColor,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Icon(Icons.close, color: secondaryColor, size: 20.w),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                'Tap any quote to set as your custom quote',
                style: TextStyle(
                  color: secondaryColor.withOpacity(0.8),
                  fontSize: 11.sp,
                ),
              ),
            ),
            SizedBox(height: 8.h),
            Divider(color: secondaryColor.withOpacity(0.2), height: 1),
            SizedBox(
              height: 400.h,
              child: Obx(() {
                final currentQuote = controller.customQuote.value;
                return ListView.builder(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  itemCount: quotes.length,
                  itemBuilder: (context, index) {
                    final quote = quotes[index];
                    final quoteText = quote['text'] ?? '';
                    final isSelected = currentQuote == quoteText;
                    return GestureDetector(
                      onTap: () {
                        controller.onSelectQuote(quoteText);
                        Get.back();
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? accentColor.withOpacity(0.15)
                              : primaryColor.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(10.w),
                          border: isSelected
                              ? Border.all(color: accentColor.withOpacity(0.4), width: 1.5)
                              : null,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.format_quote,
                                  color: isSelected ? accentColor : accentColor.withOpacity(0.4),
                                  size: 16.w,
                                ),
                                SizedBox(width: 8.w),
                                Expanded(
                                  child: Text(
                                    quoteText,
                                    style: TextStyle(
                                      color: isSelected ? lightColor : lightColor.withOpacity(0.9),
                                      fontSize: 12.sp,
                                      fontStyle: FontStyle.italic,
                                      height: 1.3,
                                      fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  Icon(Icons.check_circle, color: accentColor, size: 18.w),
                              ],
                            ),
                            if (quote['author'] != 'Anonymous') ...[
                              SizedBox(height: 6.h),
                              Padding(
                                padding: EdgeInsets.only(left: 24.w),
                                child: Text(
                                  '— ${quote['author']}',
                                  style: TextStyle(
                                    color: isSelected ? accentColor : accentColor.withOpacity(0.7),
                                    fontSize: 10.sp,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
            Divider(color: secondaryColor.withOpacity(0.2), height: 1),
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Text(
                '${quotes.length} quotes available',
                style: TextStyle(
                  color: secondaryColor,
                  fontSize: 11.sp,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
