import 'package:flutter/material.dart';
import 'package:urban_bazar/common/widgets/images/rounded_container.dart';
import 'package:urban_bazar/common/widgets/texts/product_price_text.dart';
import 'package:urban_bazar/common/widgets/texts/product_title_text.dart';
import 'package:urban_bazar/common/widgets/texts/section_heading.dart';
import 'package:urban_bazar/utils/constants/colors.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';

import '../../../../../common/widgets/chips/choice_chip.dart';
import '../../../../../utils/helpers/helper_functions.dart';

class UrbanBazarProductAttributes extends StatelessWidget {
  const UrbanBazarProductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return Column(
      children: [
        ///Selected Attribute Pricing & Description
        UrbanBazarRoundedContainer(
          padding: const EdgeInsets.all(UrbanBazarSizes.md),
          backGroundColor:
              dark ? UrbanBazarColors.darkerGray : UrbanBazarColors.grey,
          child: Column(
            children: [
              ///Title , Price & Stock Status
              Row(
                children: [
                  UrbanBazarSectionHeading(
                    title: 'Variation',
                    showActionButton: false,
                  ),
                  const SizedBox(
                    width: UrbanBazarSizes.spaceBtwItems,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const UrbanBazarProductTitleText(
                            title: 'Price : ',
                            smallSize: true,
                          ),

                          ///Actual Price
                          Text(
                            '\$25',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall!
                                .apply(decoration: TextDecoration.lineThrough),
                          ),
                          const SizedBox(
                            width: UrbanBazarSizes.spaceBtwItems,
                          ),

                          ///Sale Price
                          UrbanBazarProductPriceText(price: '21.99'),
                        ],
                      ),

                      ///Stock
                      Row(
                        children: [
                          const UrbanBazarProductTitleText(
                            title: 'Stock : ',
                            smallSize: true,
                          ),
                          Text(
                            'In Stock',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              ///Variation Description
              const UrbanBazarProductTitleText(
                title:
                    'This is the Description of the product and can go up to max 4 lines.',
                smallSize: true,
                maxLines: 4,
              ),
            ],
          ),
        ),
        const SizedBox(height: UrbanBazarSizes.spaceBtwItems),

        ///Attributes
        Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UrbanBazarSectionHeading(
              title: 'Colors',
              showActionButton: false,
            ),
            SizedBox(height: UrbanBazarSizes.spaceBtwItems / 2),
            Wrap(
              spacing: 8,
              children: [
                UrbanBazarChoiceChip(
                  text: 'Grey',
                  selected: true,
                  onSelected: (value) {},
                ),
                UrbanBazarChoiceChip(
                  text: 'Red',
                  selected: false,
                  onSelected: (value) {},
                ),
                UrbanBazarChoiceChip(
                  text: 'Black',
                  selected: false,
                  onSelected: (value) {},
                ),
              ],
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UrbanBazarSectionHeading(
              title: 'Size',
              showActionButton: false,
            ),
            SizedBox(height: UrbanBazarSizes.spaceBtwItems / 2),
            Wrap(
              spacing: 8,
              children: [
                UrbanBazarChoiceChip(
                  text: 'S',
                  selected: false,
                  onSelected: (value) {},
                ),
                UrbanBazarChoiceChip(
                  text: 'L',
                  selected: true,
                  onSelected: (value) {},
                ),
                UrbanBazarChoiceChip(
                  text: 'XL',
                  selected: false,
                  onSelected: (value) {},
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
