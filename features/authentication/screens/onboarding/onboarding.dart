import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:urban_bazar/features/authentication/controllers/controllers_onboarding/onboarding_controller.dart';
import 'package:urban_bazar/features/authentication/screens/onboarding/widgets/onboarding_dot_navigation.dart';
import 'package:urban_bazar/features/authentication/screens/onboarding/widgets/onboarding_next_button.dart';
import 'package:urban_bazar/features/authentication/screens/onboarding/widgets/onboarding_page.dart';
import 'package:urban_bazar/features/authentication/screens/onboarding/widgets/onboarding_skip.dart';
import 'package:urban_bazar/utils/constants/image_strings.dart';
import 'package:urban_bazar/utils/constants/text_strings.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());
    return Scaffold(
      body: Stack(
        children: [
          // Horizontal Scrollpage
          PageView(
            controller: controller.pageController ,
            onPageChanged: controller.updatePageIndicator,
            children: const [
              OnBoardingPage(
                image: UrbanBazarImages.onBoardingImage1,
                title: UrbanBazarText.onBoardingTitle1,
                subtitle: UrbanBazarText.onBoardingSubTitle1,
              ),
              OnBoardingPage(
                image: UrbanBazarImages.onBoardingImage2,
                title: UrbanBazarText.onBoardingTitle2,
                subtitle: UrbanBazarText.onBoardingSubTitle2,
              ),
              OnBoardingPage(
                image: UrbanBazarImages.onBoardingImage3,
                title: UrbanBazarText.onBoardingTitle3,
                subtitle: UrbanBazarText.onBoardingSubTitle3,
              ),
            ],
          ),

          // Skip Button
          const OnBoardingSkip(),

          //dont Navigation SmoothIndicators
          const OnBoardingDotNavigation(),

          //Circular Button
          const OnBoardingNextButton()
        ],
      ),
    );
  }
}


