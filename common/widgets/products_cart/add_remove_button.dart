import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../icons/circular_icon.dart';
class UrbanBazarProductQuantityWithAddRemove extends StatelessWidget {
  const UrbanBazarProductQuantityWithAddRemove({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        UrbanBazarCircularIcon(icon: Iconsax.minus,
          width: 32,
          height: 32,
          size: UrbanBazarSizes.md,
          color: UrbanBazarHelperFunctions.isDarkMode(context) ? UrbanBazarColors.white : UrbanBazarColors.black,
          backgroundColor: UrbanBazarHelperFunctions.isDarkMode(context) ? UrbanBazarColors.darkGrey : UrbanBazarColors.light,
        ),
        const SizedBox(width: UrbanBazarSizes.spaceBtwItems),
        Text('2',style: Theme.of(context).textTheme.titleSmall,),
        const SizedBox(width: UrbanBazarSizes.spaceBtwItems),
        UrbanBazarCircularIcon(icon: Iconsax.add,
          width: 32,
          height: 32,
          size: UrbanBazarSizes.md,
          color: UrbanBazarHelperFunctions.isDarkMode(context) ? UrbanBazarColors.white : UrbanBazarColors.black,
          backgroundColor: UrbanBazarColors.primary,
        ),
      ],
    );
  }
}
