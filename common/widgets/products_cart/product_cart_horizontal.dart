import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/common/widgets/images/rounded_container.dart';
import 'package:urban_bazar/common/widgets/images/urban_bazar_rounded-image.dart';
import 'package:urban_bazar/common/widgets/texts/product_price_text.dart';
import 'package:urban_bazar/common/widgets/texts/product_title_text.dart';
import 'package:urban_bazar/common/widgets/verified_brand/brand_title_with_verified_icon.dart';
import 'package:urban_bazar/utils/constants/image_strings.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../styles/shadows.dart';
import '../icons/circular_icon.dart';

class UrbanBazarProductCartHorizontal extends StatelessWidget {
  const UrbanBazarProductCartHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return Container(
      width: 310,
      padding: EdgeInsets.all(1),
      decoration: BoxDecoration(
        // boxShadow: [UrbanBazarShadowStyle.verticalProductShadow],
        borderRadius: BorderRadius.circular(UrbanBazarSizes.productImageRadius),
        color: dark ? UrbanBazarColors.darkerGray : UrbanBazarColors.lightContainer,
      ),
      child: Row(
        children: [
          ///Thumbnail
          UrbanBazarRoundedContainer(
            height: 120,
            padding: EdgeInsets.all(UrbanBazarSizes.sm),
            backGroundColor:
                dark ? UrbanBazarColors.dark : UrbanBazarColors.light,
            child: Stack(
              children: [
                SizedBox(
                    width: 120,
                    height: 120,
                    child: UrbanBazarRoundedImage(
                      imageUrl: UrbanBazarImages.productImage6,
                      applyImageRadius: true,
                    )),

                //Sale Tag
                Positioned(
                  top: 12,
                  child: UrbanBazarRoundedContainer(
                    radius: UrbanBazarSizes.sm,
                    // backGroundColor: UrbanBazarColors.secondary.withOpacity(0.8),
                    backGroundColor:
                        UrbanBazarColors.primary.withAlpha((0.8 * 255).toInt()),
                    padding: const EdgeInsets.symmetric(
                        horizontal: UrbanBazarSizes.sm,
                        vertical: UrbanBazarSizes.xs),
                    child: Text(
                      '25%',
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge!
                          .apply(color: UrbanBazarColors.black),
                    ),
                  ),
                ),

                //Fav Icon Button
                Positioned(
                    top: 7,
                    right: 0,
                    child: const UrbanBazarCircularIcon(
                      icon: Iconsax.heart5,
                      color: Colors.red,
                    )),
              ],
            ),
          ),

          ///Details
          SizedBox(
            width: 172,
            child: Padding(

              padding: const EdgeInsets.only(top: UrbanBazarSizes.sm,left: UrbanBazarSizes.sm),
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      UrbanBazarProductTitleText(title: 'Light Grey T-shirt for Men', smallSize: true,),
                      SizedBox(height: UrbanBazarSizes.spaceBtwItems / 2,),
                      UrbanBazarBrandTitleWithVerifiedIcon(title: 'Outfitters'),
                    ],
                  ),
                  Spacer(),


                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ///Pricing
                      Flexible(child: UrbanBazarProductPriceText(price: '21.99')),

                      ///Add to cart
                      Container(
                        decoration: const BoxDecoration(
                          color: UrbanBazarColors.dark,
                          borderRadius: BorderRadius.only(
                            topLeft:
                            Radius.circular(UrbanBazarSizes.cardRadiusMd),
                            bottomRight: Radius.circular(
                                UrbanBazarSizes.productImageRadius),
                          ),
                        ),
                        child: const SizedBox(
                            width: UrbanBazarSizes.iconLg * 1.2,
                            height: UrbanBazarSizes.iconLg * 1.2,
                            child: Center(
                              child: const Icon(
                                Iconsax.add,
                                color: UrbanBazarColors.white,
                              ),
                            )),
                      ),

                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
