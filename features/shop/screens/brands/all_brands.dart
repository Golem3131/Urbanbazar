import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:urban_bazar/common/brands/brand_card.dart';
import 'package:urban_bazar/common/widgets/appbar/appbar.dart';
import 'package:urban_bazar/common/widgets/layouts/grid_layout.dart';
import 'package:urban_bazar/common/widgets/texts/section_heading.dart';
import 'package:urban_bazar/features/shop/screens/brands/brands.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';

import '../../../../common/widgets/products_cart/sortable/sortable_products.dart';

class AllBrands extends StatelessWidget {
  const AllBrands({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UrbanBazarAppBar(
        title: Text('Brands'),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(UrbanBazarSizes.defaultSpace),
          child: Column(
            children: [
              ///Heading
              UrbanBazarSectionHeading(title: 'Brands', showActionButton: false,),
              SizedBox(height: UrbanBazarSizes.spaceBtwItems,),
              ///Brands
              UrbanBazarGridLayout(itemCount: 10,mainAxisExtent: 80, itemBuilder: (context, index)=>UrbanBazarBrandCard(showBorder: true,onTap: ()=>Get.to(()=>BrandProducts()),),),
            ],
          ),
        ),
      ),
    );
  }
}
