import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../main.dart';
class FocusFlipClockCard extends StatefulWidget {
  final String value;
  final String? badge;
  final bool isLandscape;
  const FocusFlipClockCard({
    super.key,
    required this.value,
    this.badge,
    this.isLandscape = false,
  });
  @override
  State<FocusFlipClockCard> createState() => _FocusFlipClockCardState();
}
class _FocusFlipClockCardState extends State<FocusFlipClockCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  String _currentValue = '';
  String _nextValue = '';
  bool _isFlipping = false;
  @override
  void initState() {
    super.initState();
    _currentValue = widget.value;
    _nextValue = widget.value;
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _currentValue = _nextValue;
          _isFlipping = false;
        });
        _controller.reset();
      }
    });
  }
  @override
  void didUpdateWidget(FocusFlipClockCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      setState(() {
        _nextValue = widget.value;
        _isFlipping = true;
      });
      _controller.forward();
    }
  }
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  double get _cardWidth => widget.isLandscape ? 106.w : 162.w;
  double get _cardHeight => widget.isLandscape ? 325.h : 190.h;
  double get _fontSize => widget.isLandscape ? 72.sp : 108.sp;
  double get _largeFontSize => widget.isLandscape ? 56.sp : 80.sp;
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        _buildStaticCard(),
        if (_isFlipping) _buildFlippingCard(),
        if (widget.badge != null) _buildBadge(),
      ],
    );
  }
  Widget _buildStaticCard() {
    return SizedBox(
      width: _cardWidth,
      height: _cardHeight,
      child: Stack(
        children: [
          _buildHalfCard(_currentValue, isTop: true),
          Positioned(
            bottom: 0,
            child: _buildHalfCard(_currentValue, isTop: false),
          ),
        ],
      ),
    );
  }
  Widget _buildFlippingCard() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final angle = _animation.value * math.pi;
        final isTop = angle < math.pi / 2;
        return SizedBox(
          width: _cardWidth,
          height: _cardHeight,
          child: Stack(
            children: [
              if (!isTop)
                Positioned(
                  bottom: 0,
                  child: _buildHalfCard(_nextValue, isTop: false),
                ),
              if (isTop)
                Positioned(
                  top: 0,
                  child: Transform(
                    alignment: Alignment.bottomCenter,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..rotateX(-angle),
                    child: _buildHalfCard(_currentValue, isTop: true),
                  ),
                )
              else
                Positioned(
                  bottom: 0,
                  child: Transform(
                    alignment: Alignment.topCenter,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.001)
                      ..rotateX(math.pi - angle),
                    child: _buildHalfCard(_nextValue, isTop: false),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
  Widget _buildHalfCard(String value, {required bool isTop}) {
    return ClipRect(
      child: Align(
        alignment: isTop ? Alignment.topCenter : Alignment.bottomCenter,
        heightFactor: 0.5,
        child: Container(
          width: _cardWidth,
          height: _cardHeight,
          decoration: BoxDecoration(
            borderRadius: isTop
                ? BorderRadius.vertical(top: Radius.circular(16.w))
                : BorderRadius.vertical(bottom: Radius.circular(16.w)),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isTop
                  ? [cardColor, const Color(0xFF1A2332)]
                  : [const Color(0xFF151D28), const Color(0xFF0F1620)],
            ),
            border: Border.all(
              color: Colors.white.withOpacity(0.05),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isTop ? 0.3 : 0.6),
                blurRadius: isTop ? 10 : 20,
                offset: Offset(0, isTop ? 2 : 10),
              ),
            ],
          ),
          child: Stack(
            children: [
              if (isTop)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 30.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.white.withOpacity(0.08),
                          Colors.transparent,
                        ],
                      ),
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16.w),
                      ),
                    ),
                  ),
                ),
              Center(
                child: Transform.translate(
                  offset: Offset(0, isTop ? 0 : 0),
                  child: Text(
                    value,
                    style: TextStyle(
                      fontSize:
                          (int.tryParse(value) != null &&
                              int.parse(value) > 100)
                          ? _largeFontSize
                          : _fontSize,
                      fontWeight: FontWeight.w800,
                      color: lightColor.withOpacity(isTop ? 0.98 : 0.92),
                      height: 1.0,
                      letterSpacing: 2,
                      shadows: [
                        Shadow(
                          color: Colors.black.withOpacity(0.6),
                          offset: const Offset(0, 4),
                          blurRadius: 8,
                        ),
                        if (isTop)
                          Shadow(
                            color: Colors.white.withOpacity(0.1),
                            offset: const Offset(0, -1),
                            blurRadius: 2,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              if (isTop)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 3.h,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.8),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                        BoxShadow(
                          color: Colors.white.withOpacity(0.03),
                          blurRadius: 1,
                          offset: const Offset(0, -1),
                        ),
                      ],
                    ),
                  ),
                )
              else
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 3.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [primaryColor, primaryColor.withOpacity(0.3)],
                      ),
                    ),
                  ),
                ),
              if (isTop)
                Positioned(
                  bottom: -3.h,
                  left: -2.w,
                  child: Container(
                    width: 6.w,
                    height: 10.h,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(4.w),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 3,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              if (isTop)
                Positioned(
                  bottom: -3.h,
                  right: -2.w,
                  child: Container(
                    width: 6.w,
                    height: 10.h,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(4.w),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 3,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              if (!isTop)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 20.h,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.2),
                          Colors.transparent,
                        ],
                      ),
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(16.w),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildBadge() {
    return Positioned(
      top: -10.h,
      right: -8.w,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
        decoration: BoxDecoration(
          color: accentColor,
          borderRadius: BorderRadius.circular(8.w),
          boxShadow: [
            BoxShadow(
              color: accentColor.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Text(
          widget.badge!,
          style: TextStyle(
            fontSize: 11.sp,
            fontWeight: FontWeight.w800,
            color: primaryColor,
          ),
        ),
      ),
    );
  }
}
