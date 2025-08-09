import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// A reusable widget that provides a global background image for all screens.
///
/// This widget displays an SVG background image across the entire screen
/// using BoxFit.cover and wraps a child widget using a Stack to place
/// the background image behind the content.
class ScreenWrapper extends StatelessWidget {
  /// The child widget to be displayed on top of the background
  final Widget child;

  const ScreenWrapper({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background SVG image
        Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          color: Colors.white,
          child: SvgPicture.asset(
            'assets/bg.svg',
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          bottom: 0,
          child: Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height / 2,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/mask.png"),
                fit: BoxFit.fill,
              ),
            ),
            // child: SvgPicture.asset(
            //   'assets/mask.svg',
            //   fit: BoxFit.cover,
            // ),
          ),
        ),

        // Child content on top of background
        child,
      ],
    );
  }
}
