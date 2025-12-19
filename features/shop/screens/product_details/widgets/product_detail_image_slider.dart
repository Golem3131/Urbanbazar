import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../common/widgets/custom_shapes/curved_edges/curved_edges_widget.dart';
import '../../../../../common/widgets/icons/circular_icon.dart';
import '../../../../../common/widgets/images/urban_bazar_rounded-image.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';

class UrbanBazarProductImageSlider extends StatelessWidget {
  const UrbanBazarProductImageSlider({
    super.key,

  });



  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return UrbanBazarCurvedEdgeWidget(
      child: Container(
        color:
        dark ? UrbanBazarColors.darkerGray : UrbanBazarColors.light,
        child: Stack(
          children: [
            //main large image
            const SizedBox(
                height: 400,
                child: Padding(
                  padding: const EdgeInsets.all(
                      UrbanBazarSizes.productImageRadius * 4),
                  child: Center(
                      child: Image(
                          image: AssetImage(
                              UrbanBazarImages.productImage6))),
                )),

            ///Image Slider
            Positioned(
              right: 0,
              bottom: 60,
              left: UrbanBazarSizes.defaultSpace,
              child: SizedBox(
                height: 80,
                child: ListView.separated(
                  separatorBuilder: (_, __) => const SizedBox(
                    width: UrbanBazarSizes.spaceBtwItems,
                  ),
                  itemCount: 6,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemBuilder: (_, index) => UrbanBazarRoundedImage(
                      width: 80,
                      backgroundColor: dark
                          ? UrbanBazarColors.dark
                          : UrbanBazarColors.white,
                      border:
                      Border.all(color: UrbanBazarColors.primary),
                      padding: EdgeInsets.all(UrbanBazarSizes.sm),
                      imageUrl: UrbanBazarImages.productImage7),
                ),
              ),
            ),

            ///AppBar Icon
            UrbanBazarAppBar(
              showBackArrow: true,
              actions: [
                UrbanBazarCircularIcon(
                  icon: Iconsax.heart5,
                  color: Colors.red,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}