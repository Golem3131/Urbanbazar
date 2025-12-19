import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/utils/constants/colors.dart';
import 'package:urban_bazar/utils/device/device_utility.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

import '../../../utils/constants/sizes.dart';

class UrbanBazarTabBar extends StatelessWidget implements PreferredSizeWidget {
  const UrbanBazarTabBar({
    super.key, required this.tabs,

  });


  final List<Widget> tabs;


  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return Material(
      color: dark ? UrbanBazarColors.black : UrbanBazarColors.white,
      child: TabBar(
          tabs: tabs,
        isScrollable: true,
        indicatorColor: UrbanBazarColors.primary,
        labelColor: UrbanBazarHelperFunctions.isDarkMode(context) ? UrbanBazarColors.white : UrbanBazarColors.primary,
        unselectedLabelColor: UrbanBazarColors.darkerGray,
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize =>
      Size.fromHeight(UrbanBazarDeviceUtility.getAppBarHeight());
}
