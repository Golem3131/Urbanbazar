import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:urban_bazar/data/repositories/authentication_repository.dart';
import 'package:urban_bazar/data/repositories/user/user_repository.dart';
import 'package:urban_bazar/features/authentication/models/user/user_model.dart';
import 'package:urban_bazar/features/authentication/screens/signup/widgets/verify_email.dart';
import 'package:urban_bazar/utils/constants/image_strings.dart';

import '../../../../common/widgets/loader/urban_bazar_loaders.dart';
import '../../../../common/widgets/network/network_manager.dart';
import '../../../../utils/popups/full_screen_loader.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  ///Variables
  final email = TextEditingController();
  final lastName = TextEditingController();
  final username = TextEditingController();
  final password = TextEditingController();
  final firstName = TextEditingController();
  final phoneNumber = TextEditingController();
  final hidePassword = true.obs;
  final privacyPolicy = true.obs;
  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>();

  /// --Signup
  void signup() async {
    try {
      // Start Loading
      UrbanBazarFullScreenLoader.openLoadingDialog(
          'We are processing your information....',
          UrbanBazarImages.decorAnimation);
      // Check Internet Connectivity

      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected){
        // return;
      // {


        UrbanBazarFullScreenLoader.stopLoading();
        return;
      }
      // Form Validation
      if (!signupFormKey.currentState!.validate()){
        // return;
      // {
        UrbanBazarFullScreenLoader.stopLoading();
        return;
      }
      // Privacy Policy Check
      if (!privacyPolicy.value) {
        UrbanBazarLoaders.warningSnackBar(
            title: 'Accept Privacy Policy',
            message:
                'In order to create account, you must have to read and accept the Privacy Policy & Term of Use.');
        return;
      }
      // Register user in the firebase authentication & save user data in the firebase
      final userCredential = await AuthenticationRepository.instance
          .registerWithEmailAndPassword(
              email.text.trim(), password.text.trim());
      // Save Authenticated user data in the firebase fireStore
      final newUser = UserModel(
        id: userCredential.user!.uid,
        firstName: firstName.text.trim(),
        lastName: lastName.text.trim(),
        username: username.text.trim(),
        email: email.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        profilePicture: '',
      );
      final userRepository = Get.put(UserRepository());
      userRepository.saveUserRecord(newUser);

      // Remove  Loader
      UrbanBazarFullScreenLoader.stopLoading();
      // Show Success Message
      UrbanBazarLoaders.successSnackBar(title: 'Congratulations', message: 'Your account has been created! Verify E-mail to continue.');
      // Move to verify Email Screen
      Get.to(()=>  VerifyEmailScreen(email: email.text.trim(),));
    } catch (e) {
      // Remove  Loader
      UrbanBazarFullScreenLoader.stopLoading();
      // Show some Generic Error to the user
      UrbanBazarLoaders.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }
}
