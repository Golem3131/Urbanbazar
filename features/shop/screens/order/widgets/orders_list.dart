import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/common/widgets/images/rounded_container.dart';
import 'package:urban_bazar/utils/constants/colors.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

import '../../../../../utils/constants/sizes.dart';

class UrbanBazarOrderListItems extends StatelessWidget {
  const UrbanBazarOrderListItems({super.key});

  @override
  Widget build(BuildContext context) {
    final dark =  UrbanBazarHelperFunctions.isDarkMode(context);
    return ListView.separated(
      shrinkWrap: true,
      itemCount: 5,
      separatorBuilder: (_,__)=> const SizedBox(height: UrbanBazarSizes.spaceBtwItems,),
      itemBuilder:(_,index)=> UrbanBazarRoundedContainer(
        padding: EdgeInsets.all(UrbanBazarSizes.md),
        showBorder: true,
        backGroundColor: dark ? UrbanBazarColors.dark:UrbanBazarColors.light,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                /// 1-icon
                Icon(Iconsax.ship),
                SizedBox(
                  width: UrbanBazarSizes.spaceBtwItems /2,
                ),
      
                /// 2-Status & Date
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Processing', style: Theme.of(context).textTheme.bodyLarge!.apply(color: UrbanBazarColors.primary, fontWeightDelta: 1),),
                      Text('07-06-2025', style: Theme.of(context).textTheme.headlineSmall),
                    ],
                  ),
                ),
      
                /// 3 -IconButton
                IconButton(onPressed: (){}, icon: Icon(Iconsax.arrow_right_34, size: UrbanBazarSizes.iconSm,)),
              ],
            ),
            SizedBox(
              height: UrbanBazarSizes.spaceBtwItems,
            ),
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      /// 1-icon
                      Icon(Iconsax.tag),
                      SizedBox(
                        width: UrbanBazarSizes.spaceBtwItems /2,
                      ),
      
                      /// 2-Status & Date
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Order', style: Theme.of(context).textTheme.labelMedium),
                            Text('[X154F542]', style: Theme.of(context).textTheme.titleMedium),
                          ],
                        ),
                      ),
      
                    ],
                  ),
                ),
                Expanded(
                  child: Row(
                    children: [
                      /// 1-icon
                      Icon(Iconsax.calendar),
                      SizedBox(
                        width: UrbanBazarSizes.spaceBtwItems /2,
                      ),
      
                      /// 2-Status & Date
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Shipping Date', style: Theme.of(context).textTheme.labelMedium),
                            Text('10-06-2025', style: Theme.of(context).textTheme.titleMedium),
                          ],
                        ),
                      ),
      
      
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
