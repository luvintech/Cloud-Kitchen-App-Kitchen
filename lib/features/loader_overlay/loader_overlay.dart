import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_overlay_manager/controller/overlay_entry_control.dart';
import 'package:flutter_overlay_manager/flutter_overlay_manager.dart';

class LoaderOverlay {
  static OverlayEntryControl? _loader;

  /// Show Loader
  static void show() {
    try {
      if (_loader != null) return; // Prevent multiple loaders

      _loader = FlutterOverlayManager.I.showLoading(
        builder: (context) => Center(
          child: CircularProgressIndicator(
            color: AppColors.primaryBlue,
          ),
        ),
      );
    } catch (e) {
      // Silently handle overlay errors to prevent crashes
      print('Error showing loader overlay: $e');
    }
  }

  /// Hide Loader
  static void hide() {
    try {
      _loader?.dismiss();
      _loader = null;
    } catch (e) {
      // Silently handle overlay errors to prevent crashes
      print('Error hiding loader overlay: $e');
      _loader = null;
    }
  }
}
