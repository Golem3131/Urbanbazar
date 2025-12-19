import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/utils/constants/colors.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

import '../../../../../common/widgets/images/rounded_container.dart';

class UrbanBazarSingleAddress extends StatelessWidget {
  const UrbanBazarSingleAddress({super.key, required this.selectedAddress});

  final bool selectedAddress;

  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return UrbanBazarRoundedContainer(
      width: double.infinity,
      showBorder: true,
      padding: EdgeInsets.all(UrbanBazarSizes.md),
      backGroundColor: selectedAddress
          ? UrbanBazarColors.primary.withAlpha((0.5 * 255).toInt())
          : Colors.transparent,
      borderColor: selectedAddress
          ? Colors.transparent
          : dark
              ? UrbanBazarColors.darkerGray
              : UrbanBazarColors.lightGrey,
      margin: EdgeInsets.only(bottom: UrbanBazarSizes.spaceBtwItems),
      child: Stack(
        children: [
          Positioned(
            right: 5,
            top: 0,
            child: Icon(
              selectedAddress ? Iconsax.tick_circle5 : null,
              color: selectedAddress
                  ? dark
                      ? UrbanBazarColors.light
                      : UrbanBazarColors.dark
                  : null,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Asad Ch',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: UrbanBazarSizes.sm/2,),
              Text(
                '+923098717743',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,

              ),
              const SizedBox(height: UrbanBazarSizes.sm/2,),
              Text(
                'House no 872, Gulshan - e - Wahab Phase 1 ,Arifwala District Pakpattan, Punjab, Pakistan',
                softWrap: true,

              ),
            ],
          ),
        ],
      ),
    );
  }
}
