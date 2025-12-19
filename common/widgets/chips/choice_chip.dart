import 'package:flutter/material.dart';
import 'package:urban_bazar/common/widgets/images/rounded_container.dart';
import 'package:urban_bazar/utils/helpers/helper_functions.dart';

import '../../../utils/constants/colors.dart';

class UrbanBazarChoiceChip extends StatelessWidget {
  const UrbanBazarChoiceChip({
    super.key,
    required this.text,
    required this.selected,
    this.onSelected,
  });

  final String text;
  final bool selected;
  final void Function(bool)? onSelected;

  @override
  Widget build(BuildContext context) {
    final isColor = UrbanBazarHelperFunctions.getColor(text)!=null;
    return Theme(
      data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
      child: ChoiceChip(
        label: isColor ? const SizedBox() : Text(text),
        selected: selected,
        onSelected: onSelected,
        labelStyle: TextStyle(color: selected ? UrbanBazarColors.black : Colors.red),
        avatar: isColor ? UrbanBazarRoundedContainer(width: 50,height: 50,backGroundColor: UrbanBazarHelperFunctions.getColor(text)!) : null ,
        shape: isColor ? CircleBorder() : null,
        labelPadding: isColor ? const EdgeInsets.all(0) : null,
        padding: isColor ? const EdgeInsets.all(0): null,
        // selectedColor: Colors.grey,
        backgroundColor: isColor ? UrbanBazarHelperFunctions.getColor(text)! : null,
      ),
    );
  }
}
