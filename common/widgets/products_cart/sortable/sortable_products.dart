import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../utils/constants/sizes.dart';
import '../../layouts/grid_layout.dart';
import '../product_cart_vertical.dart';

class UrbanBazarSortableProducts extends StatelessWidget {
  const UrbanBazarSortableProducts({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ///DropDown
        DropdownButtonFormField(
          decoration: InputDecoration(
            prefixIcon: Icon(Iconsax.sort),
          ),
          items: [
            'Name',
            'Higher Price',
            'Lower Price',
            'Sale',
            'Newest',
            'Popularity',
          ]
              .map((option) =>
              DropdownMenuItem(value: option, child: Text(option)))
              .toList(),
          onChanged: (value) {},
        ),
        SizedBox(height: UrbanBazarSizes.spaceBtwSections,),
        ///Products
        UrbanBazarGridLayout(itemCount: 8, itemBuilder: (_,index)=>UrbanBazarProductCartVertical()),
      ],
    );
  }
}