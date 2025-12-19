import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/features/authentication/controllers/controllers_onboarding/onboarding_controller.dart';
import 'package:urban_bazar/utils/constants/colors.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/device/device_utility.dart';
class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return Positioned(
        right: UrbanBazarSizes.defaultSpace,
        bottom: UrbanBazarDeviceUtility.getBottomNavigationBarHeight(),
        child: ElevatedButton(
            onPressed: () =>OnBoardingController.instance.nextPage(),
            style: ElevatedButton.styleFrom(shape: CircleBorder(), backgroundColor: dark? UrbanBazarColors.primary : Colors.black),
            child: const Icon(Iconsax.arrow_right_3)));
  }
}