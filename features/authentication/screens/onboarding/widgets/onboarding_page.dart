import 'package:flutter/material.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({
    super.key,
    this.image,
    this.title,
    this.subtitle,
  });

  final image, title, subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(UrbanBazarSizes.defaultSpace),
      child: Column(
        children: [
          Image(
            width: UrbanBazarHelperFunctions.screenWidth() * 0.8,
            height: UrbanBazarHelperFunctions.screenHeight() * 0.6,
            image: AssetImage(image),
          ),
          Text(
            title,
            style: Theme
                .of(context)
                .textTheme
                .headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: UrbanBazarSizes.spaceBtwItems),
          Text(
            subtitle,
            style: Theme
                .of(context)
                .textTheme
                .bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}