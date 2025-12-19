import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';
class UrbanBazarVerticalImageText extends StatelessWidget {
  const UrbanBazarVerticalImageText({
    super.key,
    required this.image,
    required this.title,
    this.textColor = UrbanBazarColors.white,
    this.backgroundColor = UrbanBazarColors.white,
    this.onTap,
  });

  final String image, title;
  final Color textColor;
  final Color? backgroundColor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(right: UrbanBazarSizes.spaceBtwItems),
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              padding: const EdgeInsets.all(UrbanBazarSizes.sm),
              decoration: BoxDecoration(
                color: backgroundColor ??
                    (dark ? UrbanBazarColors.black : UrbanBazarColors.white),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Center(
                child: Image(
                  image: AssetImage(image),
                  fit: BoxFit.cover,
                  color: UrbanBazarHelperFunctions.isDarkMode(context)
                      ? UrbanBazarColors.dark
                      : UrbanBazarColors.dark,
                ),
              ),
            ),
            const SizedBox(
              height: UrbanBazarSizes.spaceBtwItems / 2,
            ),
            SizedBox(
                width: 55,
                child: Text(
                  title,
                  style: Theme.of(context)
                      .textTheme
                      .labelMedium!
                      .apply(color: textColor),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ))
          ],
        ),
      ),
    );
  }
}