import 'package:flutter/cupertino.dart';
import 'package:urban_bazar/utils/constants/colors.dart';

class UrbanBazarShadowStyle {
  static final verticalProductShadow = BoxShadow(
    color: UrbanBazarColors.darkGrey.withAlpha(25),
    blurRadius: 50,
    spreadRadius: 7,
    offset: const Offset(0, 2),
  );


  static final horizontalProductShadow = BoxShadow(
    color: UrbanBazarColors.darkGrey.withAlpha(25),
    blurRadius: 50,
    spreadRadius: 7,
    offset: const Offset(0, 2),
  );
}