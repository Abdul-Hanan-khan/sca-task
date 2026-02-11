import 'dart:io';
import 'package:word_up/core/extensions/opacity_color_extension.dart';
import 'package:word_up/core/extensions/responsive_size_extension.dart';
import 'package:word_up/core/utills/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ImageViewer extends StatelessWidget {
  final String url;
  final double? height;
  final double? width;
  final double? scale;
  final double borderRadius;
  final Color? color;
  final BoxFit? fit;

  const ImageViewer({
    Key? key,
    required this.url,
    this.height,
    this.width,
    this.scale,
    this.borderRadius = 0.0,
    this.color,
    this.fit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Widget imageWidget;

    if (url.endsWith('.svg') && (url.startsWith('http') || url.startsWith('https'))) {
      imageWidget = SvgPicture.network(
        url,
        height: height,
        width: width,
        fit: fit ?? BoxFit.contain,
        colorFilter: color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
        placeholderBuilder: (context) => SizedBox(
          height: height,
          width: width,
          child: const Center(child: CircularProgressIndicator()),
        ),
      );
    } else if (url.endsWith('.svg')) {
      imageWidget = SvgPicture.asset(
        url,
        height: height,
        width: width,
        fit: fit ?? BoxFit.contain,
        colorFilter: color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
      );
    } else if (url.startsWith('http') || url.startsWith('https')) {
      imageWidget = Image.network(
        url,
        height: height,
        width: width,
        scale: scale ?? 1.0,
        fit: fit ?? BoxFit.cover,
        color: color,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return SizedBox(
            height: height,
            width: width,
            child: const Center(child: CupertinoActivityIndicator()),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return SizedBox(
              height: height,
              width: width,
              child: Icon(Icons.info_outline, color: AppColors.error));
        },
      );
    } else if (File(url).existsSync()) {
      imageWidget = Image.file(
        File(url),
        height: height,
        width: width,
        scale: scale ?? 1.0,
        fit: fit ?? BoxFit.cover,
        color: color,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: height,
            width: width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5.r),
              color: AppColors.primary.setOpacity(0.1),
            ),
            child: Icon(Icons.info_outline, color: AppColors.error),
          );
        },
      );
    } else {
      imageWidget = Image.asset(
        url,
        height: height,
        width: width,
        scale: scale ?? 1.0,
        fit: fit ?? BoxFit.cover,
        color: color,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: height,
            width: width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5.r),
              color: AppColors.primary.setOpacity(0.1),
            ),
            child: Icon(Icons.info_outline, color: AppColors.error),
          );
        },
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: imageWidget,
    );
  }
}
