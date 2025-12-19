import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';
import 'package:urban_bazar/common/widgets/texts/section_heading.dart';
import 'package:urban_bazar/features/shop/screens/product_details/widgets/bottom_add_to_cart.dart';
import 'package:urban_bazar/features/shop/screens/product_details/widgets/product_attributes.dart';
import 'package:urban_bazar/features/shop/screens/product_details/widgets/product_detail_image_slider.dart';
import 'package:urban_bazar/features/shop/screens/product_details/widgets/product_meta_data.dart';
import 'package:urban_bazar/features/shop/screens/product_details/widgets/rating_and_share.dart';
import 'package:urban_bazar/features/shop/screens/product_reviews/product_reviews.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return Scaffold(
      bottomNavigationBar: UrbanBazarBottomAddToCart(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ///Product Image Slider
            UrbanBazarProductImageSlider(),

            ///Product Details
            Padding(
              padding: EdgeInsets.only(
                right: UrbanBazarSizes.defaultSpace,
                left: UrbanBazarSizes.defaultSpace,
                bottom: UrbanBazarSizes.defaultSpace,
              ),
              child: Column(
                children: [
                  /// - Rating and shar
                  const UrbanBazarRatingAndShare(),

                  /// - Price, title ,stock, brand
                  UrbanBazarProductMetaData(),

                  /// -- Attributes
                  UrbanBazarProductAttributes(),
                  const SizedBox(height: UrbanBazarSizes.spaceBtwSections,),

                  /// -- Checkout button
                  SizedBox(
                    width: double.infinity,
                      child: ElevatedButton(
                          onPressed: () {}, child: Text('Checkout'))),
                  const SizedBox(height: UrbanBazarSizes.spaceBtwSections,),

                  /// - Description
                  const UrbanBazarSectionHeading(title: 'Description',showActionButton: false,),
                  const SizedBox(height: UrbanBazarSizes.spaceBtwItems,),
                  ReadMoreText('This is the product description for the grey T-shirt from the brand Outfitters in Pakistan. There are more things that can be added but i am ',
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: 'Show more',
                    trimExpandedText: 'Less',
                    moreStyle: const TextStyle(fontSize: 14,fontWeight: FontWeight.w800),
                    lessStyle: const TextStyle(fontSize: 14,fontWeight: FontWeight.w800),
                  ),
                  /// - Reviews
                  const Divider(),
                  const SizedBox(height: UrbanBazarSizes.spaceBtwItems,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      UrbanBazarSectionHeading(title: 'Reviews(199)', showActionButton: false,),
                      IconButton(onPressed: ()=>Get.to(()=> const ProductReviewsScreen()), icon: const Icon(Iconsax.arrow_right_3,size: 18,))
                    ],
                  ),
                  const SizedBox(height: UrbanBazarSizes.spaceBtwSections,),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
