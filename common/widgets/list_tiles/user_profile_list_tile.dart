import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import '../../../utils/constants/colors.dart';
import '../../../utils/constants/image_strings.dart';
import '../images/urban_bazar_ciruclar_image.dart';

class UrbanBazarUserProfileTile extends StatelessWidget {
  const UrbanBazarUserProfileTile({
    super.key, required this.onPressed,
  });
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: ClipOval(
        child: UrbanBazarCircularImage(
          image: UrbanBazarImages.mySelfAsad,
          width: 45,
          height: 45,
          padding: 0,),

      ),
      title: Text('Muhammad Asad Maqbool', style: Theme
          .of(context)
          .textTheme
          .headlineSmall!
          .apply(color: UrbanBazarColors.white),),
      subtitle: Text('tsluciferyt@gmail.com', style: Theme
          .of(context)
          .textTheme
          .bodyMedium!
          .apply(color: UrbanBazarColors.white),),
      trailing: IconButton(onPressed: onPressed, icon: const Icon(Iconsax.edit, color: UrbanBazarColors.white,),),
    );
  }
}