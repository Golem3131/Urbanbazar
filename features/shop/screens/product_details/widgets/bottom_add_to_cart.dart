import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/common/widgets/icons/circular_icon.dart';
import 'package:urban_bazar/utils/constants/colors.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

class UrbanBazarBottomAddToCart extends StatelessWidget {
  const UrbanBazarBottomAddToCart({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: UrbanBazarSizes.defaultSpace,
          vertical: UrbanBazarSizes.defaultSpace / 2),
      decoration: BoxDecoration(
        color: dark ? UrbanBazarColors.darkerGray : UrbanBazarColors.light,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(UrbanBazarSizes.cardRadiusLg),
          topRight: Radius.circular(UrbanBazarSizes.cardRadiusLg),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const UrbanBazarCircularIcon(
                icon: Iconsax.minus,
                backgroundColor: UrbanBazarColors.darkerGray,
                width: 40,
                height: 40,
                color: UrbanBazarColors.white,
              ),
              const SizedBox(
                width: UrbanBazarSizes.spaceBtwItems,
              ),
              Text(
                '2',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(
                width: UrbanBazarSizes.spaceBtwItems,
              ),
              const UrbanBazarCircularIcon(
                icon: Iconsax.add,
                backgroundColor: UrbanBazarColors.black,
                width: 40,
                height: 40,
                color: UrbanBazarColors.white,
              ),
            ],
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.all(UrbanBazarSizes.md),
              backgroundColor: UrbanBazarColors.black,
              side: const BorderSide(color: UrbanBazarColors.black),
            ),
            child: const Text('Add to Cart'),
          ),
        ],
      ),
    );
  }
}
