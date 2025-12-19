import 'package:flutter/material.dart';

import '../../utils/constants/colors.dart';
import '../../utils/constants/enums.dart';
import '../../utils/constants/image_strings.dart';
import '../../utils/constants/sizes.dart';
import '../../utils/helpers/helper_functions.dart';
import '../widgets/images/rounded_container.dart';
import '../widgets/images/urban_bazar_ciruclar_image.dart';
import '../widgets/verified_brand/brand_title_with_verified_icon.dart';

class UrbanBazarBrandCard extends StatelessWidget {
  const UrbanBazarBrandCard({
    super.key,
    required this.showBorder,
    this.onTap,
  });

  final bool showBorder;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark =UrbanBazarHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      // again use on many places
      child: UrbanBazarRoundedContainer(
        padding: const EdgeInsets.all(UrbanBazarSizes.sm),
        showBorder: showBorder,
        backGroundColor: Colors.transparent,
        child: Row(
          children: [
            ///-Icon
            Flexible(
              child: UrbanBazarCircularImage(
                image: UrbanBazarImages.category1,
                isNetworkImage: false,
                backgroundColor: Colors.transparent,
                overlayColor: isDark
                    ? UrbanBazarColors.white
                    : UrbanBazarColors.black,
              ),
            ),
            const SizedBox(
              width: UrbanBazarSizes.spaceBtwItems / 2,
            ),

            ///Text
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UrbanBazarBrandTitleWithVerifiedIcon(
                    title: 'Outfitters',
                    brandTextSize: TextSizes.large,
                  ),
                  Text(
                    '256 Products',
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
