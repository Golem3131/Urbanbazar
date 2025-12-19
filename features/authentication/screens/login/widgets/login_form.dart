import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/features/authentication/screens/password_configuration/forget_password.dart';
import 'package:urban_bazar/features/authentication/screens/signup/widgets/signup.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';
import 'package:urban_bazar/utils/validators/validation.dart';

import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../shop/screens/navigation_menu.dart';
import '../../../controllers/login/login_controller.dart';

class UrbanBazarLoginForm extends StatelessWidget {
  const UrbanBazarLoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
    return Form(
      key: controller.loginFormKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: UrbanBazarSizes.spaceBtwSections,
        ),
        child: Column(
          children: [
            // Email
            TextFormField(
              controller: controller.email,
              validator: (value) => UrbanBazarValidator.validateEmail(value),
              decoration: const InputDecoration(
                prefixIcon: Icon(Iconsax.direct_right),
                labelText: UrbanBazarText.email,
              ),
            ),
            const SizedBox(
              height: UrbanBazarSizes.spaceBtwInputFields,
            ),

            /// password
            Obx(
              () => TextFormField(
                controller: controller.password,
                validator: (value) =>
                    UrbanBazarValidator.validatePassword(value),
                // expands: false,
                obscureText: controller.hidePassword.value,
                decoration: InputDecoration(
                  labelText: UrbanBazarText.password,
                  prefixIcon: const Icon(Iconsax.password_check),
                  suffixIcon: IconButton(
                    onPressed: () => controller.hidePassword.value =
                        !controller.hidePassword.value,
                    icon: Icon(controller.hidePassword.value
                        ? Iconsax.eye_slash
                        : Iconsax.eye),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: UrbanBazarSizes.spaceBtwInputFields / 2,
            ),

            // Remember me & Forgot password
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Obx(
                      () => Checkbox(
                          value: controller.rememberMe.value,
                          onChanged: (value) => controller.rememberMe.value =
                              !controller.rememberMe.value),
                    ),
                    const Text(UrbanBazarText.rememberMe),
                  ],
                ),
                TextButton(
                  onPressed: () => Get.to(() => const ForgetPassword()),
                  child: const Text(UrbanBazarText.forgetPassword),
                ),
              ],
            ),

            const SizedBox(height: UrbanBazarSizes.spaceBtwSections),

            // SignIn Button (Fixed)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => controller.emailAndPasswordSignIn(),
                child: Text(UrbanBazarText.signIn),
              ),
            ),

            const SizedBox(height: UrbanBazarSizes.spaceBtwItems),

            // Create Account Button (Fixed)
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Get.to(() => const SignupScreen()),
                child: Text(UrbanBazarText.createAccount),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
