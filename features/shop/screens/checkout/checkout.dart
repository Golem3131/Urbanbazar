import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:urban_bazar/common/widgets/images/rounded_container.dart';
import 'package:urban_bazar/common/widgets/success_screen/success_screen.dart';
import 'package:urban_bazar/features/shop/screens/cart/widgets/urban_bazar_cart_items.dart';
import 'package:urban_bazar/features/shop/screens/checkout/widgets/billing_address_section.dart';
import 'package:urban_bazar/features/shop/screens/checkout/widgets/billing_amount_section.dart';
import 'package:urban_bazar/features/shop/screens/checkout/widgets/billing_payment_section.dart';
import 'package:urban_bazar/features/shop/screens/navigation_menu.dart';
import 'package:urban_bazar/utils/constants/colors.dart';
import 'package:urban_bazar/utils/constants/image_strings.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

import '../../../../common/widgets/appbar/appbar.dart';
import '../../../../common/widgets/products_cart/coupon_widgets.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: UrbanBazarAppBar(
        showBackArrow: true,
        title: Text(
          'Order Review',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(UrbanBazarSizes.defaultSpace),
          child: Column(
            children: [
              //Items in cart
              UrbanBazarCartItems(
                showAddRemoveButtons: false,
              ),
              const SizedBox(
                height: UrbanBazarSizes.spaceBtwSections,
              ),

              ///Coupon TextField
              UrbanBazarCouponCode(),
              const SizedBox(
                height: UrbanBazarSizes.spaceBtwSections,
              ),

              ///   Billing Section
              UrbanBazarRoundedContainer(
                showBorder: true,
                padding: EdgeInsets.all(UrbanBazarSizes.md),
                backGroundColor:
                    dark ? UrbanBazarColors.black : UrbanBazarColors.white,
                child: Column(
                  children: [
                    ///Pricing

                    UrbanBazarBillingAmountSection(),
                    const SizedBox(
                      height: UrbanBazarSizes.spaceBtwItems,
                    ),

                    ///Divider
                    const Divider(),
                    const SizedBox(
                      height: UrbanBazarSizes.spaceBtwItems,
                    ),

                    ///Payment Methods
                    UrbanBazarBillingPaymentSection(),
                    const SizedBox(
                      height: UrbanBazarSizes.spaceBtwItems,
                    ),

                    ///Address
                    UrbanBazarBillingAddressSection(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(UrbanBazarSizes.defaultSpace),
        child: ElevatedButton(onPressed: ()=> Get.to(()=>SuccessScreen(onPressed: ()=>Get.offAll(()=> const NavigationMenu()), image: UrbanBazarImages.receipt2, title: 'Payment Success!', subtitle: 'Your item will be shipped soon!',)), child: Text('Checkout \$43.98')),
      ),
    );
  }
}
