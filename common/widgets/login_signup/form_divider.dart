import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/text_strings.dart';

class UrbanBazarFormDivider extends StatelessWidget {
  const UrbanBazarFormDivider({
    super.key,
    required this.dividerText,
  });

  // final bool dark;

  final String dividerText;

  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded( // Use Expanded instead of Flexible
          child: Divider(
            color:
            dark ? UrbanBazarColors.darkGrey : UrbanBazarColors.grey,
            thickness: 0.5,
            indent: 60,
            endIndent: 5,
          ),
        ),
        // Text(
        //   UrbanBazarText.orSignInWith.capitalize!,
        //   style: Theme.of(context).textTheme.labelMedium,
        // ),
        Text(dividerText, style:  Theme.of(context).textTheme.labelMedium,),
        Expanded( // Use Expanded instead of Flexible
          child: Divider(
            color:
            dark ? UrbanBazarColors.darkGrey : UrbanBazarColors.grey,
            thickness: 0.5,
            indent: 5,
            endIndent: 60,
          ),
        ),
      ],
    );
  }
}