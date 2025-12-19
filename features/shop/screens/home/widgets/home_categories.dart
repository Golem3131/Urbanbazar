import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:urban_bazar/features/shop/screens/sub_category/sub_categories.dart';

import '../../../../../common/widgets/image_text_widget/vertical_text_image.dart';
import '../../../../../utils/constants/image_strings.dart';
class UrbanBazarHomeCategories extends StatelessWidget {
  const UrbanBazarHomeCategories({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: 7,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, index) {
          return UrbanBazarVerticalImageText(
            image: UrbanBazarImages.category1,
            title: 'Cloths',
            onTap: () =>Get.to(()=>SubCategoriesScreen()),
          );
        },
      ),
    );
  }
}