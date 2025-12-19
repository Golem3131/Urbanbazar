import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:urban_bazar/common/widgets/appbar/appbar.dart';
import 'package:urban_bazar/features/shop/screens/cart/widgets/urban_bazar_cart_items.dart';
import 'package:urban_bazar/features/shop/screens/checkout/checkout.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';


class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UrbanBazarAppBar(
        showBackArrow: true,
        title: Text(
          'Cart',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(UrbanBazarSizes.defaultSpace),
        child: UrbanBazarCartItems(),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(UrbanBazarSizes.defaultSpace),
        child: ElevatedButton(onPressed: ()=> Get.to(()=>const CheckoutScreen()), child: Text('Checkout \$43.98')),
      ),
    );
  }
}






