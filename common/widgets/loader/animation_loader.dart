import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:urban_bazar/utils/constants/colors.dart';
import 'package:urban_bazar/utils/constants/sizes.dart';

class UrbanBazarAnimationLoaderWidget extends StatelessWidget {
  const UrbanBazarAnimationLoaderWidget({
    super.key, required this.text, required this.animation, this.showAction = false, this.actionText, this.onActionPressed,

  });

  final String text;
  final String animation;
  final bool showAction;
  final String? actionText;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(animation,
              // height: 200,
              width: MediaQuery
              .of(context)
              .size
              .width * 0.8),
          const SizedBox(height: UrbanBazarSizes.defaultSpace,),
          Text(text, style: Theme
              .of(context)
              .textTheme
              .bodyMedium, textAlign: TextAlign.center,),
          const SizedBox(height: UrbanBazarSizes.defaultSpace,),
          showAction
              ? SizedBox(
            width: 250,
            child: OutlinedButton(onPressed: onActionPressed,
                style: OutlinedButton.styleFrom(
                    backgroundColor: UrbanBazarColors.dark),
                child: Text( actionText!, style: Theme
                    .of(context)
                    .textTheme
                    .bodyMedium!
                    .apply(color: UrbanBazarColors.light),)),

          )
          : const SizedBox(),
        ],
      ),
    );
  }
}