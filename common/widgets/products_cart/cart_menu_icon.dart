import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/features/shop/screens/cart/cart.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/helpers/helper_functions.dart';

class UrbanBazarCartCounterIcon extends StatelessWidget {
  const UrbanBazarCartCounterIcon({
    super.key, required this.onPressed,  this.iconColor ,
  });

  final VoidCallback onPressed;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    // final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return Stack(
      children: [
        IconButton(
            onPressed: onPressed,
            icon: Icon(
              Iconsax.shopping_bag,
              color: iconColor ?? (Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black),
              // color: iconColor,
            )),
        Positioned(
          right: 0,
          child: Container(
            width: 18,
            height: 18,
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.dark
                  ? UrbanBazarColors.white
                  : UrbanBazarColors.black,
              // color: UrbanBazarColors.black,
              borderRadius: BorderRadius.circular(100),


            ),
            child: Center(
              child: Text('2', style: Theme.of(context).textTheme.labelLarge!.apply(color: Theme.of(context).brightness == Brightness.dark
                  ? UrbanBazarColors.black
                  : UrbanBazarColors.white , fontSizeFactor: 0.8),),
            ),
          ),
        ),
      ],
    );
  }
}

