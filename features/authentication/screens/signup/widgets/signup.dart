import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/common/widgets/login_signup/form_divider.dart';
import 'package:urban_bazar/common/widgets/login_signup/social_buttons.dart';
import 'package:urban_bazar/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:urban_bazar/features/authentication/screens/signup/widgets/verify_email.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';
import 'package:urban_bazar/utils/constants/text_strings.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(UrbanBazarSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Title
              Text(UrbanBazarText.signupTitle,
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(
                height: UrbanBazarSizes.spaceBtwSections,
              ),

              /// Form

              UrbanBazarSignupForm(),
            ],
          ),
        ),
      ),
    );
  }
}


