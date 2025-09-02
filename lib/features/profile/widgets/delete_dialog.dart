import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:flutter/material.dart';

Future<bool?> showDeleteDialog(BuildContext context) {
  return showDialog<bool>(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Colors.white,
        title: Text(
          'Delete Account',
          style: TextStyle(color: AppColors.primaryBlue),
        ),
        content: Text(
            'Are you sure you want to delete your account? \nThis action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text('Cancel'),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.primaryBlue,
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.nonvegRed,
            ),
            child: Text('Delete'),
          ),
        ],
      );
    },
  );
}
