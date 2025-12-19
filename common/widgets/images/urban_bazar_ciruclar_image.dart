import 'package:flutter/material.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../../../utils/constants/sizes.dart';
import '../../../utils/helpers/helper_functions.dart';

class UrbanBazarCircularImage extends StatelessWidget {
  const UrbanBazarCircularImage({
    super.key,
    this.fit = BoxFit.cover,
    required this.image,
    this.isNetworkImage = false,
    this.overlayColor,
    this.backgroundColor,
    this.width = 56,
    this.height= 56,
    this.padding = UrbanBazarSizes.sm,
  });

  final BoxFit? fit;
  final String image;
  final bool isNetworkImage;
  final Color? overlayColor;
  final Color? backgroundColor;
  final double width, height, padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding:  EdgeInsets.all(padding),
      decoration: BoxDecoration(
        color: backgroundColor ??
            (UrbanBazarHelperFunctions.isDarkMode(context)
                ? UrbanBazarColors.black
                : UrbanBazarColors.white),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Center(
        child: ClipOval(
          child: Image(
            fit: fit,
            image: isNetworkImage
                ? NetworkImage(image)
                : AssetImage(image) as ImageProvider,
            color: overlayColor,
            // color: UrbanBazarHelperFunctions.isDarkMode(
            //     context)
            //     ? UrbanBazarColors.white
            //     : UrbanBazarColors.black ,
          ),
        ),
      ),
    );
  }
}
