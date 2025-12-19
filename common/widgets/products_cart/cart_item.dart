import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../images/urban_bazar_rounded-image.dart';
import '../texts/product_title_text.dart';
import '../verified_brand/brand_title_with_verified_icon.dart';

class UrbanBazarCartItem extends StatelessWidget {
  const UrbanBazarCartItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //Image
        UrbanBazarRoundedImage(
          imageUrl: UrbanBazarImages.productImage6,
          width: 60,
          height: 60,
          padding: const EdgeInsets.all(UrbanBazarSizes.sm),
          backgroundColor: UrbanBazarHelperFunctions.isDarkMode(context) ? UrbanBazarColors.darkerGray : UrbanBazarColors.light,
        ),
        const SizedBox(width: UrbanBazarSizes.spaceBtwItems),

        //Title , Price and Size
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              UrbanBazarBrandTitleWithVerifiedIcon(title: 'Outfitters'),
              Flexible(child: UrbanBazarProductTitleText(title: 'Men Light Grey T-Shirt',maxLines: 1,)),
              //Attributes
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: 'Color :', style: Theme.of(context).textTheme.bodySmall),
                    TextSpan(text: 'Grey', style: Theme.of(context).textTheme.bodyLarge),
                    TextSpan(text: 'Size : ', style: Theme.of(context).textTheme.bodySmall),
                    TextSpan(text: 'L', style: Theme.of(context).textTheme.bodyLarge),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}