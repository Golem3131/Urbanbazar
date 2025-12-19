import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/common/widgets/appbar/appbar.dart';
import 'package:urban_bazar/common/widgets/custom_shapes/container/primary_header_container.dart';
import 'package:urban_bazar/common/widgets/list_tiles/settings_menu_tile.dart';
import 'package:urban_bazar/common/widgets/texts/section_heading.dart';
import 'package:urban_bazar/features/personalization/screens/profile/profile.dart';
import 'package:urban_bazar/features/shop/screens/order/order.dart';
import 'package:urban_bazar/utils/constants/colors.dart';


import 'package:urban_bazar/utils/constants/sizes.dart';

import '../../../../common/widgets/list_tiles/user_profile_list_tile.dart';
import '../address/address.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            //---Header
            UrbanBazarPrimaryHeaderContainer(
              height: 200,
              child: Column(
                children: [
                  // const SizedBox(
                  //   height: UrbanBazarSizes.spaceBtwItems,
                  // ),
                  //appbar
                  UrbanBazarAppBar(
                    title: Text(
                      'Accounts ',
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium!
                          .apply(color: UrbanBazarColors.white),
                    ),
                  ),
                  //User Profile Card
                  UrbanBazarUserProfileTile(onPressed: () =>Get.to(()=> const ProfileScreen())  ,),
                  const SizedBox(
                    height: UrbanBazarSizes.spaceBtwSections,
                  ),

                  //Body
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(UrbanBazarSizes.defaultSpace),
              child: Column(
                children: [
                  //Account Settings
                  UrbanBazarSectionHeading(
                    title: 'Account Settings',
                    showActionButton: false,
                  ),
                  const SizedBox(
                    height: UrbanBazarSizes.spaceBtwItems,
                  ),
                  UrbanBazarSettingsMenuTile(
                    icon: Iconsax.safe_home,
                    title: 'My Addresses',
                    subTitle: 'Set Shopping Delivery Address',
                    onTap: () => Get.to(()=>const UserAddressScreen()),
                  ),
                  UrbanBazarSettingsMenuTile(
                    icon: Iconsax.shopping_cart,
                    title: 'My Cart',
                    subTitle: 'Add, remove products and move to checkout',
                    onTap: () {},
                  ),
                  UrbanBazarSettingsMenuTile(
                    icon: Iconsax.bag_tick,
                    title: 'My Orders',
                    subTitle: 'In-progress and completed orders',
                    onTap: () => Get.to(()=> const OrderScreen()),
                  ),
                  UrbanBazarSettingsMenuTile(
                    icon: Iconsax.bank,
                    title: 'Bank Account',
                    subTitle: 'Withdraw balance to registered bank account',
                    onTap: () {},
                  ),
                  UrbanBazarSettingsMenuTile(
                    icon: Iconsax.discount_shape,
                    title: 'My Coupons',
                    subTitle: 'List of all the discount coupons',
                    onTap: () {},
                  ),
                  UrbanBazarSettingsMenuTile(
                    icon: Iconsax.notification,
                    title: 'Notifications',
                    subTitle: 'Set any kind of notification message',
                    onTap: () {},
                  ),
                  UrbanBazarSettingsMenuTile(
                    icon: Iconsax.security_card,
                    title: 'Account Privacy',
                    subTitle: 'Manage data usage and connected accounts',
                    onTap: () {},
                  ),

                  //App Setting
                  const SizedBox(
                    height: UrbanBazarSizes.spaceBtwSections,
                  ),
                  UrbanBazarSectionHeading(
                    title: 'App Settings',
                    showActionButton: false,
                  ),
                  const SizedBox(
                    height: UrbanBazarSizes.spaceBtwItems,
                  ),
                  UrbanBazarSettingsMenuTile(
                    icon: Iconsax.document_upload,
                    title: 'Load Data',
                    subTitle: 'Upload Data to your Cloud Firebase',
                    onTap: () {},
                  ),
                  UrbanBazarSettingsMenuTile(
                    icon: Iconsax.location,
                    title: 'Geolocation',
                    subTitle: 'Set recommendation based on location',
                    onTap: () {},
                    trailing: Switch(value: true, onChanged: (value) {}),
                  ),
                  UrbanBazarSettingsMenuTile(
                    icon: Iconsax.security_user,
                    title: 'Safe Mode',
                    subTitle: 'Search result is safe for all ages',
                    onTap: () {},
                    trailing: Switch(value: false, onChanged: (value) {}),
                  ),
                  UrbanBazarSettingsMenuTile(
                    icon: Iconsax.image,
                    title: 'HD Image Quality',
                    subTitle: 'Set image Quality to seen.',
                    onTap: () {},
                    trailing: Switch(value: false, onChanged: (value) {}),
                  ),


                  //Logout Button
                  const SizedBox(
                    height: UrbanBazarSizes.spaceBtwSections,
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(onPressed: (){}, child: const Text('Logout')),
                  ),
                  const SizedBox(
                    height: UrbanBazarSizes.spaceBtwSections * 2.5,
                  ),
                ],
              ),
            ),
            //---Body
          ],
        ),
      ),
    );
  }
}
