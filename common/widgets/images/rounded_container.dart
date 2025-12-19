import 'package:flutter/material.dart';
import 'package:urban_bazar/utils/constants/colors.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';

class UrbanBazarRoundedContainer extends StatelessWidget {
  const UrbanBazarRoundedContainer(
      {super.key,
      this.width,
      this.height,
      this.radius = UrbanBazarSizes.cardRadiusLg,
      this.child,
      this.showBorder = false,
      this.borderColor = UrbanBazarColors.borderPrimary,
      this.backGroundColor = UrbanBazarColors.white,
      this.padding,
      this.margin});

  final double? width;
  final double? height;
  final double radius;
  final Widget? child;
  final bool showBorder;
  final Color borderColor;
  final Color backGroundColor;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        color: backGroundColor,
        borderRadius: BorderRadius.circular(radius),
        border: showBorder ? Border.all(color: borderColor) : null,
      ),
      child: child,
    );
  }
}
