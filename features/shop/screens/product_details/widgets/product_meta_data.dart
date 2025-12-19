import 'package:flutter/material.dart';
import 'package:urban_bazar/common/widgets/images/urban_bazar_ciruclar_image.dart';
import 'package:urban_bazar/common/widgets/texts/product_price_text.dart';
import 'package:urban_bazar/common/widgets/texts/product_title_text.dart';
import 'package:urban_bazar/common/widgets/verified_brand/brand_title_with_verified_icon.dart';
import 'package:urban_bazar/utils/constants/enums.dart';
import 'package:urban_bazar/utils/constants/image_strings.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

import '../../../../../common/widgets/images/rounded_container.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';

class UrbanBazarProductMetaData extends StatelessWidget {
  const UrbanBazarProductMetaData({super.key});

  @override
  Widget build(BuildContext context) {
    final darkMode = UrbanBazarHelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ///Price & Sale Price
        Row(
          children: [
            ///Sale Tag
            UrbanBazarRoundedContainer(
              radius: UrbanBazarSizes.sm,
              backGroundColor:
                  UrbanBazarColors.primary.withAlpha((0.8 * 255).toInt()),
              padding: const EdgeInsets.symmetric(
                  horizontal: UrbanBazarSizes.sm, vertical: UrbanBazarSizes.xs),
              child: Text(
                '25%',
                style: Theme.of(context)
                    .textTheme
                    .labelLarge!
                    .apply(color: UrbanBazarColors.black),
              ),
            ),
            const SizedBox(width: UrbanBazarSizes.spaceBtwItems),

            ///Price
            Text(
              '\$25',
              style: Theme.of(context)
                  .textTheme
                  .titleSmall!
                  .apply(decoration: TextDecoration.lineThrough),
            ),
            const SizedBox(width: UrbanBazarSizes.spaceBtwItems),
            const UrbanBazarProductPriceText(
              price: '21.99',
              isLarge: true,
            ),
          ],
        ),
        const SizedBox(height: UrbanBazarSizes.spaceBtwItems / 1.5),

        ///Title
        UrbanBazarProductTitleText(title: 'Light Grey T-Shirt '),
        const SizedBox(height: UrbanBazarSizes.spaceBtwItems / 1.5),

        ///Stock Status
        Row(
          children: [
            UrbanBazarProductTitleText(title: 'Status:'),
            const SizedBox(height: UrbanBazarSizes.spaceBtwItems),
            Text(
              'In Stock',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),

        const SizedBox(height: UrbanBazarSizes.spaceBtwItems / 1.5),

        ///Brand
        Row(
          children: [
            UrbanBazarCircularImage(
              image: UrbanBazarImages.category1,
              width: 32,
              height: 32,
              overlayColor: darkMode ? UrbanBazarColors.white : UrbanBazarColors.black,
            ),
            const UrbanBazarBrandTitleWithVerifiedIcon(
              title: 'Outfitters',
              brandTextSize: TextSizes.medium,
            ),
          ],
        ),
      ],
    );
  }
}
