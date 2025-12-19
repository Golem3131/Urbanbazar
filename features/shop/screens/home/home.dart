import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:urban_bazar/common/widgets/products_cart/product_cart_vertical.dart';
import 'package:urban_bazar/features/shop/screens/all_products/all_products.dart';
import 'package:urban_bazar/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:urban_bazar/features/shop/screens/home/widgets/home_categories.dart';
import 'package:urban_bazar/features/shop/screens/home/widgets/promo_slider.dart';
import 'package:urban_bazar/utils/constants/colors.dart';
import 'package:urban_bazar/utils/constants/image_strings.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';

import '../../../../common/widgets/custom_shapes/container/primary_header_container.dart';
import '../../../../common/widgets/custom_shapes/container/search_container.dart';
import '../../../../common/widgets/layouts/grid_layout.dart';
import '../../../../common/widgets/texts/section_heading.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            UrbanBazarPrimaryHeaderContainer(
              child: Column(
                children: [
                  const UrbanBazarHomeAppBar(),
                  const SizedBox(
                    height: UrbanBazarSizes.spaceBtwSections,
                  ),

                  ///Search Bar
                  const UrbanBazarSearchContainer(
                    text: 'Search in Store',
                  ),
                  const SizedBox(
                    height: UrbanBazarSizes.spaceBtwItems,
                  ),

                  ///Categories
                  Padding(
                    padding:
                        EdgeInsets.only(left: UrbanBazarSizes.defaultSpace),
                    child: Column(
                      children: [
                        //heading
                        UrbanBazarSectionHeading(
                          title: 'Popular Categories',
                          onPressed: (){},
                          showActionButton: false,
                          textColor: UrbanBazarColors.white,
                        ),
                        const SizedBox(
                          height: UrbanBazarSizes.spaceBtwItems,
                        ),
                        //category
                        UrbanBazarHomeCategories(),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            ///body
            Padding(
              padding: const EdgeInsets.all(UrbanBazarSizes.defaultSpace),
              child: Column(
                children: [
                  const UrbanBazarPromoSlider(
                    banners: [
                      UrbanBazarImages.promoBanner1,
                      UrbanBazarImages.promoBanner2,
                      UrbanBazarImages.promoBanner3,
                    ],
                  ),
                  const SizedBox(
                    height: UrbanBazarSizes.spaceBtwSections,
                  ),

                  ///Heading
                  UrbanBazarSectionHeading(title: 'Popular Products', onPressed: ()=>Get.to(()=>AllProducts()),),
                  const SizedBox(
                    height: UrbanBazarSizes.spaceBtwItems,
                  ),


                  ///Popular Products Section
                  UrbanBazarGridLayout(itemCount: 4, itemBuilder: (_ , index ) => const UrbanBazarProductCartVertical(),),
                  // UrbanBazarProductCartVertical(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


