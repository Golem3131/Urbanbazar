import 'package:flutter/material.dart';
import 'package:urban_bazar/features/shop/screens/product_reviews/widgets/rating_progress_indicator.dart';

class UrbanBazarOverAllProductRating extends StatelessWidget {
  const UrbanBazarOverAllProductRating({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
            flex: 3,
            child: Text('4.7',style: Theme.of(context).textTheme.displayLarge,)),
        Expanded(
          flex: 7,
          child: Column(
            children: [
              UrbanBazarRatingProgressIndicator(text: '5', value: 1.0,),
              UrbanBazarRatingProgressIndicator(text: '4', value: 0.8,),
              UrbanBazarRatingProgressIndicator(text: '3', value: 0.6,),
              UrbanBazarRatingProgressIndicator(text: '2', value: 0.4,),
              UrbanBazarRatingProgressIndicator(text: '1', value: 0.2,),
            ],
          ),
        ),
      ],
    );
  }
}