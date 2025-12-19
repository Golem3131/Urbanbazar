import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../../common/widgets/appbar/appbar.dart';
import '../../../../../common/widgets/products_cart/cart_menu_icon.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../cart/cart.dart';

class UrbanBazarHomeAppBar extends StatelessWidget {
  const UrbanBazarHomeAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return UrbanBazarAppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // SizedBox(height: UrbanBazarSizes.spaceBtwItems,),
          Text(
            UrbanBazarText.homeAppBarTitle,
            style: Theme.of(context)
                .textTheme
                .labelMedium!
                .apply(color: UrbanBazarColors.black),
          ),
          SizedBox(height: UrbanBazarSizes.spaceBtwItems,),
          Text(
            UrbanBazarText.homeAppBarSubTitle,
            style: Theme.of(context)
                .textTheme
                .headlineSmall!
                .apply(color: UrbanBazarColors.white),
          ),
        ],
      ),
      actions: [
        UrbanBazarCartCounterIcon(onPressed: ()=>Get.to(()=>const CartScreen()), iconColor: UrbanBazarColors.black,),
      ],
    );
  }
}