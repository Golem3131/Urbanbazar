import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:urban_bazar/common/styles/spacing_styles.dart';
import 'package:urban_bazar/features/authentication/screens/login/widgets/login_form.dart';
import 'package:urban_bazar/features/authentication/screens/login/widgets/login_header.dart';
import 'package:urban_bazar/utils/constants/text_strings.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';
import '../../../../common/widgets/login_signup/form_divider.dart';
import '../../../../common/widgets/login_signup/social_buttons.dart';
import '../../../../utils/constants/sizes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = UrbanBazarHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: UrbanBazarSpacingStyle.paddingWithAppBarHeight,
          child: Column(
            mainAxisSize: MainAxisSize.min, // Ensure Column adjusts its height based on children
            children: [
              // Logo, Title and SubTitle
              const UrbanBazarLoginHeader(),

              // Form
              const UrbanBazarLoginForm(),

              // Divider
              UrbanBazarFormDivider( dividerText: UrbanBazarText.orSignInWith.capitalize!,),
              const SizedBox(height: UrbanBazarSizes.spaceBtwSections),

              // Footer
              const UrbanBazarSocialButtons(),
            ],
          ),
        ),
      ),
    );
  }
}








