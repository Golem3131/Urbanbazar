import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:urban_bazar/common/widgets/success_screen/success_screen.dart';
import 'package:urban_bazar/features/authentication/controllers/signup/verify_email_controller.dart';
import 'package:urban_bazar/features/authentication/screens/login/login.dart';
import 'package:urban_bazar/utils/constants/image_strings.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';
import 'package:urban_bazar/utils/constants/text_strings.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

import '../../../../../data/repositories/authentication_repository.dart';

class VerifyEmailScreen extends StatelessWidget {
  const VerifyEmailScreen({super.key, this.email});
final String? email;
  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VerifyEmailController());
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
              onPressed: () => AuthenticationRepository.instance.logout(),
                  // Get.offAll(() => const LoginScreen()),
              icon: const Icon(CupertinoIcons.clear)),
        ],
      ),
      body: SingleChildScrollView(
        //Padding to give equal space on all sides
        child: Padding(
          padding: EdgeInsets.all(UrbanBazarSizes.defaultSpace),
          child: Column(
            children: [
              ///Image
              Image(
                image: AssetImage(UrbanBazarImages.verifyYourEmail),
                width: UrbanBazarHelperFunctions.screenWidth() * 0.6,
              ),
              const SizedBox(height: UrbanBazarSizes.spaceBtwSections),

              ///Title & Sub title
              Text(
                UrbanBazarText.confirmEmial,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: UrbanBazarSizes.spaceBtwItems),
              Text(
                email?? '',
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: UrbanBazarSizes.spaceBtwItems),
              Text(
                UrbanBazarText.confirmEmailSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: UrbanBazarSizes.spaceBtwSections),

              ///Buttons
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: ()=> controller.checkEmailVerificationStatus(),
                  child: const Text(UrbanBazarText.continueButton),
                ),
              ),
              const SizedBox(height: UrbanBazarSizes.spaceBtwSections),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () =>controller.sendEmailVerification(),
                  child: const Text(UrbanBazarText.resendEmail),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
