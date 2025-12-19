import 'package:flutter/material.dart';

import '../../../../../common/widgets/products_cart/add_remove_button.dart';
import '../../../../../common/widgets/products_cart/cart_item.dart';
import '../../../../../common/widgets/texts/product_price_text.dart';
import '../../../../../utils/constants/sizes.dart';

class UrbanBazarCartItems extends StatelessWidget {
  const UrbanBazarCartItems({
    super.key, this.showAddRemoveButtons = true,
  });
final bool showAddRemoveButtons;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      // physics: NeverScrollableScrollPhysics(),
      separatorBuilder: (_, __) => const SizedBox(
        height: UrbanBazarSizes.spaceBtwSections,
      ),
      itemCount: 2,
      itemBuilder: (_, index) => Column(
        children: [
          UrbanBazarCartItem(),
          if(showAddRemoveButtons) const SizedBox(height: UrbanBazarSizes.spaceBtwItems),
          if(showAddRemoveButtons)
            const Row(
            // mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  //Extra Space
                  const SizedBox(width: 70,),
                  //Add, Remove Button
                  UrbanBazarProductQuantityWithAddRemove(),
                ],
              ),

              UrbanBazarProductPriceText(price: '43.98'),

            ],

          ),
        ],
      ),
    );
  }
}