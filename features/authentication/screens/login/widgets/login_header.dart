import 'package:flutter/material.dart';

import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class UrbanBazarLoginHeader extends StatelessWidget {
  const UrbanBazarLoginHeader({
    super.key,
    // required this.dark,
  });

  // final bool dark;

  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return Column(
      // mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image(

          height: 150,
          image: AssetImage(
            dark
                ? UrbanBazarImages.lightAppLogo
                : UrbanBazarImages.darkAppLogo,
          ),
        ),
        Text(
          UrbanBazarText.loginTitle,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: UrbanBazarSizes.sm),
        Text(
          UrbanBazarText.loginSubTitle,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}