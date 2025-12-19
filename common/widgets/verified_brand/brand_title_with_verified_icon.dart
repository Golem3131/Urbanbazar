import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/common/widgets/verified_brand/urban_bazar_brand_title_text.dart';
import 'package:urban_bazar/utils/constants/enums.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';

class UrbanBazarBrandTitleWithVerifiedIcon extends StatelessWidget {
  const UrbanBazarBrandTitleWithVerifiedIcon({
    super.key,
    required this.title,
    this.maxLines = 1,
    this.textColor,
    this.iconColor = UrbanBazarColors.primary,
    this.textAlign = TextAlign.center,
    this.brandTextSize = TextSizes.small,
  });

  final String title;
  final int maxLines;
  final Color? textColor, iconColor;
  final TextAlign? textAlign;
  final TextSizes brandTextSize;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Flexible(child: UrbanBazarBrandTitleText(
            title: title,
            color: textColor,
            maxLines: maxLines,
            textAlign: textAlign,
            brandTextSize: brandTextSize
        ),),
        // Text(
        //   'Outfitters',
        //   overflow: TextOverflow.ellipsis,
        //   maxLines: 1,
        //   style: Theme.of(context).textTheme.labelMedium,
        // ),
        const SizedBox(
          width: UrbanBazarSizes.xs,
        ),
        Icon(
          Iconsax.verify5,
          color: iconColor,
          size: UrbanBazarSizes.iconXs,
        )
      ],
    );
  }
}
