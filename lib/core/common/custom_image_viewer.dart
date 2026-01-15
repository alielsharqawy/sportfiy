import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:score/core/constant/app_colors.dart';

class CustomImageView extends StatelessWidget {
  const CustomImageView({
    super.key,
    required this.imagePath,
    this.isEnabled,
    this.width,
    this.height,
    this.color,
    this.fit,
    this.onTap,
  });

  final String imagePath;
  final bool? isEnabled;
  final double? width;
  final double? height;
  final Color? color;
  final BoxFit? fit;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    // Use regular width/height if ScreenUtil is not initialized, otherwise use extensions
    double? imageWidth = width;
    double? imageHeight = height;

    try {
      // Try to use ScreenUtil extensions, fall back to regular values if not initialized
      if (width != null) {
        imageWidth = width!.w;
      }
      if (height != null) {
        imageHeight = height!.h;
      }
    } catch (e) {
      // ScreenUtil not initialized, use regular values
      imageWidth = width;
      imageHeight = height;
    }

    Widget imageWidget;

    // Check if it's an SVG file
    if (imagePath.toLowerCase().endsWith('.svg')) {
      imageWidget = SvgPicture.asset(
        imagePath,
        width: imageWidth,
        height: imageHeight,
        fit: fit ?? BoxFit.contain,
        colorFilter: color != null
            ? ColorFilter.mode(color!, BlendMode.srcIn)
            : (isEnabled != null
                  ? ColorFilter.mode(
                      (isEnabled ?? false)
                          ? AppColors.lightGreen
                          : AppColors.grey,
                      BlendMode.srcIn,
                    )
                  : null),
      );
    } else {
      // Handle regular image files (PNG, JPG, etc.)
      imageWidget = Image.asset(
        imagePath,
        width: imageWidth,
        height: imageHeight,
        fit: fit ?? BoxFit.contain,
        color:
            color ??
            ((isEnabled != null)
                ? ((isEnabled ?? false) ? AppColors.lightGreen : AppColors.grey)
                : null),
        colorBlendMode: (color != null || isEnabled != null)
            ? BlendMode.srcIn
            : null,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: imageWidth,
            height: imageHeight,
            color: Colors.grey[300],
            decoration: BoxDecoration(),
            child: Icon(
              Icons.image_not_supported,
              color: Colors.grey[600],
              size: (imageWidth != null && imageHeight != null)
                  ? (imageWidth < imageHeight ? imageWidth : imageHeight) * 0.3
                  : 24,
            ),
          );
        },
      );
    }

    // Wrap with GestureDetector if onTap is provided
    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: imageWidget);
    }

    return imageWidget;
  }
}
