import 'package:flutter/material.dart';
import 'screen_wrapper.dart';

/// A helper widget that combines ScreenWrapper with a Scaffold to provide
/// a consistent base for all screens with global background image.
///
/// This widget wraps a Scaffold inside a ScreenWrapper and provides
/// common Scaffold parameters while ensuring the background is visible
/// by setting backgroundColor to transparent.
class BaseScreen extends StatelessWidget {
  /// The primary content of the scaffold
  final Widget? child;

  /// An app bar to display at the top of the screen
  final PreferredSizeWidget? appBar;

  /// A floating action button to display
  final Widget? floatingActionButton;

  /// Where to position the floating action button
  final FloatingActionButtonLocation? floatingActionButtonLocation;

  /// A bottom navigation bar to display
  final Widget? bottomNavigationBar;

  /// A bottom sheet to display
  final Widget? bottomSheet;

  /// A drawer to display
  final Widget? drawer;

  /// An end drawer to display
  final Widget? endDrawer;

  /// Whether to resize the body when the keyboard appears
  final bool? resizeToAvoidBottomInset;

  /// Whether the body extends behind the app bar
  final bool extendBodyBehindAppBar;

  /// Whether the body extends behind the bottom navigation bar
  final bool extendBody;

  /// Custom background image path (optional)
  final String? backgroundImagePath;

  const BaseScreen({
    super.key,
    this.child,
    this.appBar,
    this.floatingActionButton,
    this.floatingActionButtonLocation,
    this.bottomNavigationBar,
    this.bottomSheet,
    this.drawer,
    this.endDrawer,
    this.resizeToAvoidBottomInset,
    this.extendBodyBehindAppBar = false,
    this.extendBody = false,
    this.backgroundImagePath,
  });

  @override
  Widget build(BuildContext context) {
    return ScreenWrapper(
      child: Scaffold(
        // Transparent background to show the global background image
        backgroundColor: Colors.transparent,
        appBar: appBar,
        body: child,
        floatingActionButton: floatingActionButton,
        floatingActionButtonLocation: floatingActionButtonLocation,
        bottomNavigationBar: bottomNavigationBar,
        bottomSheet: bottomSheet,
        drawer: drawer,
        endDrawer: endDrawer,
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        extendBodyBehindAppBar: extendBodyBehindAppBar,
        extendBody: extendBody,
      ),
    );
  }
}
