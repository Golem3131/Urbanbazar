import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:urban_bazar/features/shop/controllers/home_controller.dart';

import '../../../../../common/widgets/custom_shapes/container/circular_container.dart';
import '../../../../../common/widgets/images/urban_bazar_rounded-image.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/image_strings.dart';
import '../../../../../utils/constants/sizes.dart';

class UrbanBazarPromoSlider extends StatelessWidget {
  const UrbanBazarPromoSlider({
    super.key, required this.banners,
  });

  final List<String> banners;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
              viewportFraction: 1,
              onPageChanged: (index, _) => controller.updatePageIndicator(
                  index) //check this on emulator also and change values according to it.
              ),
          items: banners.map((url) => UrbanBazarRoundedImage(
          imageUrl: url,
            // applyImageRadius: true,
          )).toList(),
        ),
        const SizedBox(
          height: UrbanBazarSizes.spaceBtwItems,
        ),
        Center(
          child: Obx(
            () => Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < banners.length; i++)
                  UrbanBazarCircularContainer(
                    width: 20,
                    height: 4,
                    margin: const EdgeInsets.only(right: 10),
                    backgroundColor: controller.carousalCurrentIndex.value == i
                        ? UrbanBazarColors.primary
                        : UrbanBazarColors.grey,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
