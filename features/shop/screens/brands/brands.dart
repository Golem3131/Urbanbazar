import 'package:flutter/material.dart';
import 'package:urban_bazar/common/brands/brand_card.dart';
import 'package:urban_bazar/common/widgets/appbar/appbar.dart';
import 'package:urban_bazar/common/widgets/products_cart/sortable/sortable_products.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';

class BrandProducts extends StatelessWidget {
  const BrandProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UrbanBazarAppBar(title: Text('Outfitters'),showBackArrow: true,),
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(UrbanBazarSizes.defaultSpace),
        child: Column(
          children: [
            UrbanBazarBrandCard(showBorder: true),
            SizedBox(height: UrbanBazarSizes.spaceBtwSections,),


            UrbanBazarSortableProducts(),
          ],
        ),),
      ),
    );
  }
}
