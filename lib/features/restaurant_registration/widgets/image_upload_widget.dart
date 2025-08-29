import 'dart:io';

import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';

class ImageUploadWidget extends StatelessWidget {
  final String label;
  final File? image;
  final String? imageUrl;
  final Function(File?)? onImageSelected;
  final Function()? onImageRemoved;
  ImageUploadWidget(
      {super.key,
      this.image,
      this.imageUrl,
      this.onImageSelected,
      this.onImageRemoved,
      required this.label});

  final picker = ImagePicker();

  Future imagePicker() async {
    final pickerImage = await picker.pickImage(source: ImageSource.gallery);

    if (pickerImage != null) {
      onImageSelected?.call(File(pickerImage.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 17),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textGrey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 7),
          if (image == null && imageUrl == null)
            InkWell(
              borderRadius: BorderRadius.circular(4),
              onTap: imagePicker,
              child: DottedBorder(
                color: Color(0xFFD0D5DD),
                strokeWidth: 1,
                dashPattern: [7, 6],
                borderType: BorderType.RRect,
                radius: const Radius.circular(4),
                child: Container(
                  height: 70,
                  width: 70,
                  color: Colors.transparent,
                  child: Icon(
                    Icons.add,
                    color: AppColors.textGrey,
                  ),
                ),
              ),
            ),
          if (image != null || imageUrl != null)
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  height: 70,
                  width: 175,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: image != null
                          ? FileImage(image!)
                          : NetworkImage(imageUrl!),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(4),
                  onTap: () {
                    onImageSelected?.call(null);
                    onImageRemoved?.call();
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: SvgPicture.asset("assets/deleteacc.svg"),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
