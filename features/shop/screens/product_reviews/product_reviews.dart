import 'package:flutter/material.dart';
import 'package:urban_bazar/common/widgets/appbar/appbar.dart';
import 'package:urban_bazar/features/shop/screens/product_reviews/widgets/over_all_product_rating.dart';
import 'package:urban_bazar/features/shop/screens/product_reviews/widgets/user_review_card.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';

import '../../../../common/widgets/rating_bar/rating_bar_Indicator.dart';

class ProductReviewsScreen extends StatelessWidget {
  const ProductReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: UrbanBazarAppBar(
        title: Text('Reviews & Ratings'),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(UrbanBazarSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  'Ratings & Reviews are Verified and are from the people who use the same type of device that you use.'),
              const SizedBox(
                height: UrbanBazarSizes.spaceBtwItems,
              ),

              ///OverAll Product Rating
              const UrbanBazarOverAllProductRating(),
              const UrbanBazarRatingBarIndicator(rating: 4.7,),
              Text('179',style: Theme.of(context).textTheme.bodySmall,),
              const SizedBox(
                height: UrbanBazarSizes.spaceBtwSections,
              ),


              ///User Review List
              const UserReviewCard(),
              const UserReviewCard(),
              const UserReviewCard(),
              const UserReviewCard(),
              const UserReviewCard(),
            ],
          ),
        ),
      ),
    );
  }
}


