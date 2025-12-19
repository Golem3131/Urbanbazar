import 'package:flutter/material.dart';
import 'package:urban_bazar/common/widgets/images/rounded_container.dart';
import 'package:urban_bazar/common/widgets/texts/section_heading.dart';
import 'package:urban_bazar/utils/constants/colors.dart';
import 'package:urban_bazar/utils/constants/image_strings.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

import '../../../../../utils/constants/sizes.dart';

class UrbanBazarBillingPaymentSection extends StatelessWidget {
  const UrbanBazarBillingPaymentSection({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        UrbanBazarSectionHeading(
          title: 'Payment Method',
          buttonTitle: 'Change',
          onPressed: () {},
        ),
        const SizedBox(
          height: UrbanBazarSizes.spaceBtwItems / 2,
        ),
        Row(
          children: [
            UrbanBazarRoundedContainer(
              width: 60,
              height: 35,
              backGroundColor: dark ? UrbanBazarColors.light : UrbanBazarColors
                  .white,
              padding: EdgeInsets.all(UrbanBazarSizes.sm),
              child: Image(image: AssetImage(UrbanBazarImages.payPal),
                fit: BoxFit.contain,),

            ),
            const SizedBox(
              height: UrbanBazarSizes.spaceBtwItems / 2,
            ),
            Text('Paypal' , style: Theme.of(context).textTheme.bodyLarge,),

          ],
        ),
      ],
    );
  }
}
