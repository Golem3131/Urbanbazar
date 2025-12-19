import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/common/widgets/appbar/appbar.dart';
import 'package:urban_bazar/common/widgets/layouts/grid_layout.dart';
import 'package:urban_bazar/common/widgets/products_cart/product_cart_vertical.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';

import '../../../../common/widgets/products_cart/sortable/sortable_products.dart';

class AllProducts extends StatelessWidget {
  const AllProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UrbanBazarAppBar(
        title: Text('Popular Products'),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(UrbanBazarSizes.defaultSpace),
          child: UrbanBazarSortableProducts(),
        ),
      ),
    );
  }
}


