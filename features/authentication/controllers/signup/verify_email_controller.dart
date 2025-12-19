import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:urban_bazar/common/widgets/loader/urban_bazar_loaders.dart';
import 'package:urban_bazar/common/widgets/success_screen/success_screen.dart';
import 'package:urban_bazar/data/repositories/authentication_repository.dart';
import 'package:urban_bazar/utils/constants/image_strings.dart';
import 'package:urban_bazar/utils/constants/text_strings.dart';

class VerifyEmailController extends GetxController {
  static VerifyEmailController get instance => Get.find();

  ///Send email whenever verified screen appears and set timer for auto redirect.
  @override
  void onInit() {
    sendEmailVerification();
    setTimerForAutoRedirect();
    super.onInit();
  }

  ///Send Email verification link
  sendEmailVerification() async {
    try {
      await AuthenticationRepository.instance.sendEmailVerification();
      UrbanBazarLoaders.successSnackBar(
          title: 'Email Sent',
          message: 'Please check your inbox and verify your E-mail.');
    } catch (e) {
      UrbanBazarLoaders.errorSnackBar(title: 'Oh Snap', message: e.toString());
    }
  }

  ///timer to automatically redirect on email verification
  setTimerForAutoRedirect() {
    Timer.periodic(Duration(seconds: 1), (timer) async {
      await FirebaseAuth.instance.currentUser?.reload();
      final user = FirebaseAuth.instance.currentUser;
      if (user?.emailVerified ?? false) {
        timer.cancel();
        Get.off(
          () => SuccessScreen(
            image: UrbanBazarImages.emailIsVerified,
            title: UrbanBazarText.yourAccountCreatedTitle,
            subtitle: UrbanBazarText.yourAccountCreatedSubtitle,
            onPressed: () => AuthenticationRepository.instance.screenRedirect(),
          ),
        );
      }
    });
  }

  ///manually check if email verified
  checkEmailVerificationStatus() async {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser != null && currentUser.emailVerified) {
      Get.off(
        () => SuccessScreen(
          image: UrbanBazarImages.emailIsVerified,
          title: UrbanBazarText.yourAccountCreatedTitle,
          subtitle: UrbanBazarText.yourAccountCreatedSubtitle,
          onPressed: () => AuthenticationRepository.instance.screenRedirect(),
        ),
      );
    }
  }
}
