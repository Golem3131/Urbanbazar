import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/common/styles/shadows.dart';
import 'package:urban_bazar/common/widgets/images/rounded_container.dart';
import 'package:urban_bazar/common/widgets/images/urban_bazar_rounded-image.dart';
import 'package:urban_bazar/common/widgets/texts/product_price_text.dart';
import 'package:urban_bazar/common/widgets/texts/product_title_text.dart';
import 'package:urban_bazar/features/shop/screens/product_details/product_detail.dart';
import 'package:urban_bazar/utils/constants/colors.dart';
import 'package:urban_bazar/utils/constants/image_strings.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

import '../icons/circular_icon.dart';
import '../verified_brand/brand_title_with_verified_icon.dart';

class UrbanBazarProductCartVertical extends StatelessWidget {
  const UrbanBazarProductCartVertical({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: () => Get.to(()=> const ProductDetailScreen()),
      child: Container(
        width: 180,
        padding: EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [UrbanBazarShadowStyle.verticalProductShadow],
          borderRadius:
              BorderRadius.circular(UrbanBazarSizes.productImageRadius),
          color: dark ? UrbanBazarColors.darkerGray : UrbanBazarColors.white,
        ),
        child: Column(
          children: [
            ///Thumbnail,Wishlist,Tag
            UrbanBazarRoundedContainer(
              height: 180,
              padding: const EdgeInsets.all(UrbanBazarSizes.sm),
              backGroundColor:
                  dark ? UrbanBazarColors.dark : UrbanBazarColors.light,
              child: Stack(
                children: [
                  //Thumbnail img
                  const UrbanBazarRoundedImage(
                    imageUrl: UrbanBazarImages.productImage6,
                    applyImageRadius: true,
                    // width: double.infinity,
                    // height: 150,
                    // fit: BoxFit.cover,
                    // backgroundColor: Colors.redAccent,
                  ),

                  //Sale Tag
                  Positioned(
                    top: 12,
                    child: UrbanBazarRoundedContainer(
                      radius: UrbanBazarSizes.sm,
                      // backGroundColor: UrbanBazarColors.secondary.withOpacity(0.8),
                      backGroundColor: UrbanBazarColors.primary
                          .withAlpha((0.8 * 255).toInt()),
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
            const SizedBox(
              height: UrbanBazarSizes.spaceBtwItems / 2,
            ),

            ///Detail
            Padding(
              padding: const EdgeInsets.only(left: UrbanBazarSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const UrbanBazarProductTitleText(
                    title: 'Men Light Grey T-Shirt',
                    smallSize: true,
                  ),
                  const SizedBox(
                    height: UrbanBazarSizes.spaceBtwItems / 2,
                  ),
                  UrbanBazarBrandTitleWithVerifiedIcon(title: 'Outfitters',),

                  // Spacer(),

                ],
              ),

            ),
            Spacer(


            ),
            //Price
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                //Price
                Padding(
                  padding: const EdgeInsets.only(left: UrbanBazarSizes.sm),
                  child: UrbanBazarProductPriceText(price: '21.99'),
                ),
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
    );
  }
}


