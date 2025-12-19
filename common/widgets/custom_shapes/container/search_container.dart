import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/device/device_utility.dart';
import '../../../../utils/helpers/helper_functions.dart';

class UrbanBazarSearchContainer extends StatelessWidget {
  const UrbanBazarSearchContainer({
    super.key,
    required this.text,
    this.icon = Iconsax.search_normal,
    this.showBackground = true,
    this.showBorder = true,
    this.onTap,
    this.padding = const EdgeInsets.symmetric(
    horizontal: UrbanBazarSizes.defaultSpace),
  });

  final String text;
  final IconData? icon;
  final bool showBackground, showBorder;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: padding,
        child: Container(
          width: UrbanBazarDeviceUtility.getScreenWidth(context),
          padding: const EdgeInsets.all(UrbanBazarSizes.md),
          decoration: BoxDecoration(
            color: showBackground
                ? dark
                    ? UrbanBazarColors.dark
                    : UrbanBazarColors.light
                : Colors.transparent,
            borderRadius: BorderRadius.circular(UrbanBazarSizes.cardRadiusLg),
            border: showBorder ? Border.all(color: (UrbanBazarHelperFunctions.isDarkMode(context)
                ? UrbanBazarColors.white
                : UrbanBazarColors.black),) : null,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: UrbanBazarColors.darkGrey,
              ),
              const SizedBox(
                width: UrbanBazarSizes.spaceBtwItems,
              ),
              Text(
                text,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
