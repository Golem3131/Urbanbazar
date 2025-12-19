import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../../../common/widgets/texts/section_heading.dart';
import '../../../../../utils/constants/sizes.dart';

class UrbanBazarBillingAddressSection extends StatelessWidget {
  const UrbanBazarBillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        UrbanBazarSectionHeading(
          title: 'Shipping Address',
          buttonTitle: 'Change',
          onPressed: () {},
        ),
        Text('Asad Ch' ,style: Theme.of(context).textTheme.bodyLarge,),
        const SizedBox(
          height: UrbanBazarSizes.spaceBtwItems / 2,
        ),
        Row(
          children: [
            const Icon(Icons.phone, color: Colors.grey , size: 16,),
            const SizedBox(
              width: UrbanBazarSizes.spaceBtwItems ,
            ),
            Text('+923098717743', style: Theme.of(context).textTheme.bodyMedium,),
          ],
        ),
        const SizedBox(
          height: UrbanBazarSizes.spaceBtwItems / 2,
        ),
        Row(
          children: [
            const Icon(Icons.location_history, color: Colors.grey , size: 16,),
            const SizedBox(
              width: UrbanBazarSizes.spaceBtwItems ,
            ),
            Expanded(child: Text('House no 872, Arifwala District Pakpattan, Punjab, Pakistan', style: Theme.of(context).textTheme.bodyMedium,)),
          ],
        ),
      ],
    );
  }
}
