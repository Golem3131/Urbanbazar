import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/features/personalization/screens/settings/settings.dart';
import 'package:urban_bazar/features/shop/screens/home/home.dart';
import 'package:urban_bazar/features/shop/screens/store/store.dart';
import 'package:urban_bazar/features/shop/screens/wishlist/wishlist.dart';
import 'package:urban_bazar/utils/constants/colors.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());
    final darkMode = UrbanBazarHelperFunctions.isDarkMode(context);
    return Scaffold(
      bottomNavigationBar: Obx(
        () => NavigationBar(
          height: 80,
          elevation: 0,
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected: (index) =>
              controller.selectedIndex.value = index,
          backgroundColor: darkMode ? UrbanBazarColors.black : Colors.white,
          indicatorColor: darkMode
              ? UrbanBazarColors.white.withAlpha((0.1 * 255).toInt())
              : UrbanBazarColors.black.withAlpha((0.1 * 255).toInt()),

          destinations: const [
            NavigationDestination(icon: Icon(Iconsax.home), label: 'Home'),
            NavigationDestination(icon: Icon(Iconsax.shop), label: 'Store'),
            NavigationDestination(icon: Icon(Iconsax.heart), label: 'Wishlist'),
            NavigationDestination(icon: Icon(Iconsax.user), label: 'Profile'),
          ],
        ),
      ),
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  final screens = [
    const HomeScreen(),
    const StoreScreen(),
    const WishListScreen(),
    const SettingsScreen(),



  ];
}
