import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:harafi/core/theme/app_theme.dart';

class AppCircleIcon extends StatelessWidget {
  final IconData icon;
  final double iconSize;
  final double? circleSize; // if null, uses padding around icon
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor;
  final Color? iconColor;

  const AppCircleIcon({
    super.key,
    required this.icon,
    this.iconSize = 64,
    this.circleSize,
    this.padding,
    this.backgroundColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: circleSize?.r,
      height: circleSize?.r,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.primaryLight,
        shape: BoxShape.circle,
      ),
      padding: circleSize == null
          ? (padding ?? EdgeInsets.all((iconSize * 0.375).r))
          : null,
      alignment: circleSize != null ? Alignment.center : null,
      child: Icon(
        icon,
        size: iconSize.r,
        color: iconColor ?? AppColors.primary,
      ),
    );
  }
}
