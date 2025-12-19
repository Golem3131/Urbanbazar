import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/common/widgets/appbar/appbar.dart';
import 'package:urban_bazar/common/widgets/images/rounded_container.dart';
import 'package:urban_bazar/features/personalization/screens/address/add_new_address.dart';
import 'package:urban_bazar/features/personalization/screens/address/widgets/single_address.dart';
import 'package:urban_bazar/utils/constants/colors.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';

class UserAddressScreen extends StatelessWidget {
  const UserAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => const AddNewAddressScreen()),
        backgroundColor: UrbanBazarColors.secondary,
        child: Icon(
          Iconsax.add,
          color: Colors.white,
        ),
      ),
      appBar: UrbanBazarAppBar(
        title: Text(
          'Addresses',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(UrbanBazarSizes.defaultSpace),
          child: Column(
            children: [
              UrbanBazarSingleAddress(selectedAddress: true),
              UrbanBazarSingleAddress(selectedAddress: false),
            ],
          ),
        ),
      ),
    );
  }
}
