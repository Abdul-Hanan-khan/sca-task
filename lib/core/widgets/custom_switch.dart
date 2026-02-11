import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../utills/app_colors.dart';

class CustomSwitch extends StatelessWidget {
  final RxBool value;
  final double width;
  final double height;
  final Color activeColor;
  final Color inactiveColor;
  final Duration duration;
  final void Function(bool)? onChanged;

   CustomSwitch({
    Key? key,
    required this.value,
    this.width = 60,
    this.height = 32,
    Color? activeColor,
    this.inactiveColor = Colors.grey,
    this.duration = const Duration(milliseconds: 250),
    this.onChanged,
  }) : activeColor = activeColor??AppColors.greenAccent;

  @override
  Widget build(BuildContext context) {
    final double padding = 2.5;
    final double knobSize = height - (padding * 2);
    final double dragRange = width - knobSize - (padding * 2);

    return GestureDetector(
      onTap: () {
        value.value = !value.value;
        onChanged?.call(value.value);
      },
      onHorizontalDragUpdate: (details) {
        // Detect drag direction
        if (details.primaryDelta != null) {
          final bool draggingRight = details.primaryDelta! > 0;
          final bool draggingLeft = details.primaryDelta! < 0;
          if (draggingRight && !value.value) {
            value.value = true;
            onChanged?.call(true);
          } else if (draggingLeft && value.value) {
            value.value = false;
            onChanged?.call(false);
          }
        }
      },
      child: Obx(() => AnimatedContainer(
        duration: duration,
        width: width,
        height: height,
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          color: value.value ? activeColor : inactiveColor,
          borderRadius: BorderRadius.circular(height / 2),
        ),
        child: Stack(
          children: [
            AnimatedPositioned(
              duration: duration,
              curve: Curves.easeOut,
              left: value.value ? dragRange : 0,
              top: 0,
              bottom: 0,
              child: Container(
                width: knobSize,
                height: knobSize,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      )),
    );
  }
}
