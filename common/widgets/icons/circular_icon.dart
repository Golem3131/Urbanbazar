import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

import '../../../utils/constants/colors.dart';

///Container [width], [height] , [backgroundColor]
///Icon  [size], [color] and [onPressed]

class UrbanBazarCircularIcon extends StatelessWidget {
  const UrbanBazarCircularIcon({
    super.key,
    // required this.dark,
    this.width,
    this.height,
    this.size = UrbanBazarSizes.lg,
    required this.icon,
    this.color,
    this.backgroundColor,
    this.onPressed,
  });

  // final bool dark;
  final double? width, height, size;
  final IconData icon;
  final Color? color;
  final Color? backgroundColor;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: backgroundColor != null
            ? backgroundColor!
            : UrbanBazarHelperFunctions.isDarkMode(context)
                ? UrbanBazarColors.black.withAlpha((0.9 * 255).toInt())
                : UrbanBazarColors.white.withAlpha((0.9 * 255).toInt()),
      ),
      child: IconButton(
          onPressed: onPressed,
          icon: Icon(
            icon,
            color: color,
            size: size,
          )),
    );
  }
}
