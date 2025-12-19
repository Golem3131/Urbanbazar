import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/common/widgets/appbar/appbar.dart';
import 'package:urban_bazar/common/widgets/texts/section_heading.dart';
import 'package:urban_bazar/features/personalization/screens/profile/widget/profile_menu.dart';
import 'package:urban_bazar/utils/constants/image_strings.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';

import '../../../../common/widgets/images/urban_bazar_ciruclar_image.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      ///Appbar
      appBar: const UrbanBazarAppBar(
        showBackArrow: true,
        title: Text('Profile'),
      ),

      ///body
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(UrbanBazarSizes.defaultSpace),
          child: Column(
            children: [
              ///Profile Picture
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    const UrbanBazarCircularImage(
                      image: UrbanBazarImages.mySelfAsad,
                      width: 80,
                      height: 80,
                      padding: 0,
                    ),
                    TextButton(
                        onPressed: () {},
                        child: const Text('Change Profile Picture')),
                  ],
                ),
              ),

              ///Details
              const SizedBox(
                height: UrbanBazarSizes.spaceBtwItems /1.5,
              ),
              const Divider(),
              const SizedBox(
                height: UrbanBazarSizes.spaceBtwItems,
              ),
              UrbanBazarSectionHeading(
                title: 'Profile Information',
                showActionButton: false,
              ),
              const SizedBox(
                height: UrbanBazarSizes.spaceBtwItems,
              ),
              UrbanBazarProfileMenu(
                onPressed: () {},
                title: 'Name',
                value: 'Muhammad Asad Maqbool',
              ),
              UrbanBazarProfileMenu(
                onPressed: () {},
                title: 'UserName',
                value: 'asadch__01',
              ),

              const SizedBox(
                height: UrbanBazarSizes.spaceBtwItems,
              ),
              const Divider(),
              const SizedBox(
                height: UrbanBazarSizes.spaceBtwItems,
              ),

              //Personal info
              UrbanBazarSectionHeading(
                title: 'Personal Information',
                showActionButton: false,
              ),
              const SizedBox(
                height: UrbanBazarSizes.spaceBtwItems,
              ),
              UrbanBazarProfileMenu(
                onPressed: () {},
                title: 'UserId',
                value: '15894',
                icon: Iconsax.copy,
              ),
              UrbanBazarProfileMenu(
                onPressed: () {},
                title: 'Email',
                value: 'tsluciferyt@gmail.com',
              ),
              UrbanBazarProfileMenu(
                onPressed: () {},
                title: 'Phone Number',
                value: '+92-309-8717743',
              ),
              UrbanBazarProfileMenu(
                onPressed: () {},
                title: 'Gender',
                value: 'Male',
              ),
              UrbanBazarProfileMenu(
                onPressed: () {},
                title: 'Date of Birth',
                value: 'Sep 22,2003',
              ),
              const SizedBox(
                height: UrbanBazarSizes.spaceBtwItems /1.5,
              ),
              const Divider(),
              const SizedBox(
                height: UrbanBazarSizes.spaceBtwItems,
              ),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text('Close Account',style: TextStyle(color: Colors.redAccent)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
