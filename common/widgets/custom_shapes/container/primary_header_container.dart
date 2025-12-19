import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../utils/constants/colors.dart';
import '../curved_edges/curved_edges_widget.dart';
import 'circular_container.dart';

class UrbanBazarPrimaryHeaderContainer extends StatelessWidget {
  const UrbanBazarPrimaryHeaderContainer({
    super.key,
    required this.child, this.height=400,
  });

  final Widget child;
  final double height;
  @override
  Widget build(BuildContext context) {
    return UrbanBazarCurvedEdgeWidget(
      child: Container(
        color: UrbanBazarColors.primary,
        padding: const EdgeInsets.all(0),
        child: SizedBox(
          height: height,
          child: Stack(
            children: [
              Positioned(
                top: -150,
                right: -250,
                child: UrbanBazarCircularContainer(
                  backgroundColor: UrbanBazarColors.textWhite
                      .withAlpha((0.1 * 255).toInt()),
                ),
              ),
              Positioned(
                top: 100,
                right: -300,
                child: UrbanBazarCircularContainer(
                  backgroundColor: UrbanBazarColors.textWhite
                      .withAlpha((0.1 * 255).toInt()),
                ),
              ),

              /// ✅ Your content goes here
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: child,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
