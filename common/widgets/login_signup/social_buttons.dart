import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:urban_bazar/features/authentication/controllers/login/login_controller.dart';

import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/sizes.dart';


class UrbanBazarSocialButtons extends StatelessWidget {
  const UrbanBazarSocialButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          decoration: BoxDecoration(
            // border: Border.all(color: UrbanBazarColors.grey),
            borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(
            onPressed: () =>controller.googleSignIn(),
            icon: const Image(
              width: UrbanBazarSizes.iconMd,
              height: UrbanBazarSizes.iconMd,
              image: AssetImage(UrbanBazarImages.google),
            ),
          ),
        ),
        const SizedBox(height: UrbanBazarSizes.spaceBtwItems),
        Container(
          decoration: BoxDecoration(
            // border: Border.all(color: UrbanBazarColors.grey),
            borderRadius: BorderRadius.circular(100),
          ),
          child: IconButton(
            onPressed: () {},
            icon: const Image(
              width: UrbanBazarSizes.iconMd,
              height: UrbanBazarSizes.iconMd,
              image: AssetImage(UrbanBazarImages.facebook),
            ),
          ),
        ),
      ],
    );
  }
}