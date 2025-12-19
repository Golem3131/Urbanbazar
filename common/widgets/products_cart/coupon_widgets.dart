import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';
import '../images/rounded_container.dart';

class UrbanBazarCouponCode extends StatelessWidget {
  const UrbanBazarCouponCode({
    super.key,
  });



  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return UrbanBazarRoundedContainer(
      showBorder: true,
      backGroundColor:
      dark ? UrbanBazarColors.dark : UrbanBazarColors.light,
      padding: EdgeInsets.only(
          top: UrbanBazarSizes.sm,
          bottom: UrbanBazarSizes.sm,
          right: UrbanBazarSizes.sm,
          left: UrbanBazarSizes.md),
      child: Row(
        children: [
          Flexible(
            child: TextFormField(
              decoration: InputDecoration(
                hintText: 'Have a promo code? Enter here!',
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
              ),
            ),
          ),

          //Button
          SizedBox(
              width: 80,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  foregroundColor: dark
                      ? UrbanBazarColors.white
                      .withAlpha((0.5 * 255).toInt())
                      : UrbanBazarColors.dark
                      .withAlpha((0.5 * 255).toInt()),
                  backgroundColor: UrbanBazarColors.grey
                      .withAlpha((0.2 * 255).toInt()),
                  side: BorderSide(
                    color: UrbanBazarColors.grey
                        .withAlpha((0.2 * 255).toInt()),
                  ),
                ),
                child: Text('Apply'),
              )),
        ],
      ),
    );
  }
}