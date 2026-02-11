import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:word_up/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';
import 'package:get/get.dart';

class SimpleExpandableItem {
  final String title;
  final VoidCallback onPressed;

  SimpleExpandableItem({
    required this.title,
    required this.onPressed,
  });
}
// ignore: must_be_immutable
class CustomExpandableMenu extends StatefulWidget {
  final String headerTitle;
  final VoidCallback ?onTap;
  List<SimpleExpandableItem>? items;

  CustomExpandableMenu({
    super.key,
    required this.headerTitle,
    this.items,
    this.onTap
  });

  @override
  State<CustomExpandableMenu> createState() => _CustomExpandableMenuState();
}

class _CustomExpandableMenuState extends State<CustomExpandableMenu>
    with SingleTickerProviderStateMixin {
  bool expanded = false;

  @override
  Widget build(BuildContext context) {
    widget.items ??= <SimpleExpandableItem>[];
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [BoxShadow(color: expanded?  AppColors.grey.setOpacity(0.08):Colors.transparent,blurRadius: 5,spreadRadius: 5)]
      ),
      child: Column(
        children: [
          // Header
          GestureDetector(
            onTap: () {
              if (widget.items!.isNotEmpty) {
                setState(() => expanded = !expanded);
              }else {
                widget.onTap!();
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color:
                    expanded ? AppColors.grey.setOpacity(0.02) : Colors.white,
                borderRadius: expanded
                    ? BorderRadius.vertical(top: Radius.circular(8.r))
                    : BorderRadius.circular(8.r),
                border: Border.all(color: AppColors.grey.setOpacity(0.5)),
                // boxShadow: [
                //   BoxShadow(
                //     color: Colors.black.withOpacity(0.05),
                //     blurRadius: 6,
                //     // offset: const Offset(0, 2),
                //   )
                // ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.headerTitle,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                  AnimatedRotation(
                    duration: const Duration(milliseconds: 300),
                    turns: expanded ? 0.25 : 0.0,
                    child: const Icon(Icons.chevron_right, color: Colors.green),
                  ),
                ],
              ),
            ),
          ),

          // Expansion List
          if (widget.items!.isNotEmpty)
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: expanded
                  ? Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: const BorderRadius.vertical(
                            bottom: Radius.circular(12)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.setOpacity(0.05),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          )
                        ],
                      ),

                      child: ListView.separated(
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            return ListTile(
                              title: CustomText(
                                text: widget.items![index].title,
                                fontSize: 13.sp,
                              ),
                              onTap: widget.items![index].onPressed,
                              // contentPadding: const EdgeInsets.symmetric(
                              //     horizontal: 16, vertical: 4),
                            );
                          },
                          separatorBuilder: (context, index) {
                            return Container(
                              height: 1,
                              width: Get.width,
                              color: AppColors.grey.setOpacity(0.3),
                            );
                          },
                          itemCount: widget.items!.length),

                      // child: Column(
                      //   children: widget.items
                      //       .map(
                      //         (item) => ListTile(
                      //           title: Text(item.title),
                      //           onTap: item.onPressed,
                      //           contentPadding: const EdgeInsets.symmetric(
                      //               horizontal: 16, vertical: 4),
                      //         ),
                      //       )
                      //       .toList(),
                      // ),
                    )
                  : const SizedBox.shrink(),
            ),
        ],
      ),
    );
  }
}
