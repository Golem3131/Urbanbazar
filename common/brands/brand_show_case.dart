import 'package:flutter/material.dart';

import '../../utils/constants/colors.dart';
import '../../utils/constants/image_strings.dart';
import '../../utils/constants/sizes.dart';
import '../../utils/helpers/helper_functions.dart';
import '../widgets/images/rounded_container.dart';
import 'brand_card.dart';
class UrbanBazarBrandShowCase extends StatelessWidget {
  const UrbanBazarBrandShowCase({
    super.key,
    required this.images,
  });

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return UrbanBazarRoundedContainer(
      showBorder: true,
      borderColor: UrbanBazarColors.darkerGray,
      backGroundColor: Colors.transparent,
      margin: const EdgeInsets.only(bottom: UrbanBazarSizes.spaceBtwItems),
      child: Column(
        children: [
          //Brands with product count
          const UrbanBazarBrandCard(
            showBorder: false,
          ),
          const SizedBox(height: UrbanBazarSizes.spaceBtwItems,),
          Row(
            children: images
                .map((image) => brandTopProductImageWidget(image, context))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget brandTopProductImageWidget(String image, context) {
    return Expanded(
      child: UrbanBazarRoundedContainer(
        height: 100,
        backGroundColor: UrbanBazarHelperFunctions.isDarkMode(context)
            ? UrbanBazarColors.darkerGray
            : UrbanBazarColors.light,
        margin: const EdgeInsets.only(right: UrbanBazarSizes.sm),
        padding: const EdgeInsets.all(UrbanBazarSizes.md),
        child:  Image(image: AssetImage(image)),
      ),
    );
  }
}