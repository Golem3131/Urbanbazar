import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:urban_bazar/features/authentication/controllers/signup/signup_controller.dart';
import '../../../../../common/widgets/login_signup/form_divider.dart';
import '../../../../../common/widgets/login_signup/social_buttons.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../utils/constants/text_strings.dart';
import '../../../../../utils/validators/validation.dart';

class UrbanBazarSignupForm extends StatelessWidget {
  const UrbanBazarSignupForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignupController());
    return Form(
      key: controller.signupFormKey,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: controller.firstName,
                  validator: (value) => UrbanBazarValidator.validateEmptyText('First name', value),
                  expands: false,
                  decoration: const InputDecoration(
                      labelText: UrbanBazarText.firstName,
                      prefixIcon: Icon(Iconsax.user)),
                ),
              ),
              const SizedBox(
                width: UrbanBazarSizes.spaceBtwInputFields,
              ),
              Expanded(
                child: TextFormField(
                  controller: controller.lastName,
                  validator: (value) => UrbanBazarValidator.validateEmptyText('Last name', value),
                  expands: false,
                  decoration: const InputDecoration(
                      labelText: UrbanBazarText.lastName,
                      prefixIcon: Icon(Iconsax.user)),
                ),
              ),
            ],
          ),

          const SizedBox(
            height: UrbanBazarSizes.spaceBtwInputFields,
          ),

          /// Username
          TextFormField(
            controller: controller.username,
            validator: (value) => UrbanBazarValidator.validateEmptyText('username', value),
            expands: false,
            decoration: const InputDecoration(
                labelText: UrbanBazarText.userName,
                prefixIcon: Icon(Iconsax.user_edit)),
          ),
          const SizedBox(
            height: UrbanBazarSizes.spaceBtwInputFields,
          ),

          /// Email
          TextFormField(
            controller: controller.email,
            validator: (value) => UrbanBazarValidator.validateEmail( value),
            expands: false,
            decoration: const InputDecoration(
                labelText: UrbanBazarText.email,
                prefixIcon: Icon(Iconsax.direct)),
          ),
          const SizedBox(
            height: UrbanBazarSizes.spaceBtwInputFields,
          ),

          /// Phone number
          TextFormField(
            controller: controller.phoneNumber,
            validator: (value) => UrbanBazarValidator.validatePhoneNumber( value),
            expands: false,
            decoration: const InputDecoration(
                labelText: UrbanBazarText.phoneNo,
                prefixIcon: Icon(Iconsax.call)),
          ),
          const SizedBox(
            height: UrbanBazarSizes.spaceBtwInputFields,
          ),

          /// password
          Obx(
            ()=> TextFormField(
              controller: controller.password,
              validator: (value) => UrbanBazarValidator.validatePassword( value),
              // expands: false,
              obscureText: controller.hidePassword.value,
              decoration: InputDecoration(
                labelText: UrbanBazarText.password,
                prefixIcon: const Icon(Iconsax.password_check),
                suffixIcon: IconButton(
                  onPressed: ()=>controller.hidePassword.value=!controller.hidePassword.value,
                  icon:  Icon(controller.hidePassword.value ? Iconsax.eye_slash : Iconsax.eye),
                ),
              ),
            ),
          ),
          const SizedBox(
            height: UrbanBazarSizes.spaceBtwInputFields,
          ),

          /// terms&conditions
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: Obx(
                  ()=> Checkbox(
                    value: controller.privacyPolicy.value,
                    onChanged: (value)=> controller.privacyPolicy.value = !controller.privacyPolicy.value,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'I agree to the ',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      TextSpan(
                        text: 'Privacy Policy',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(
                          color: Theme.of(context).brightness ==
                              Brightness.dark
                              ? Colors.white
                              : Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      TextSpan(
                        text: ' and ',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      TextSpan(
                        text: 'Terms of Use',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall!
                            .copyWith(
                          color: Theme.of(context).brightness ==
                              Brightness.dark
                              ? Colors.white
                              : Colors.blue,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: UrbanBazarSizes.spaceBtwItems),
          const SizedBox(height: UrbanBazarSizes.spaceBtwItems),

          /// Signupbutton
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              // onPressed: () => Get.to(()=>VerifyEmailScreen()),
              onPressed: ()=> controller.signup(),
              child: const Text(UrbanBazarText.createAccount),
            ),
          ),

          const SizedBox(height: UrbanBazarSizes.spaceBtwItems),

          /// Divider
          UrbanBazarFormDivider(
              dividerText: UrbanBazarText.orSignUpWith.capitalize!),
          const SizedBox(height: UrbanBazarSizes.spaceBtwItems),

          ///Social Buttons
          const  UrbanBazarSocialButtons(),
          const SizedBox(height: UrbanBazarSizes.spaceBtwItems),
        ],
      ),
    );
  }
}