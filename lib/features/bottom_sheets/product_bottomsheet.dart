import 'dart:io';
import 'dart:ui';

import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:cloud_kitchen_app/features/bottom_sheets/added_successfully_bottomsheet.dart';
import 'package:cloud_kitchen_app/features/restaurant_registration/widgets/image_upload_widget.dart';
import 'package:cloud_kitchen_app/widgets/textfeild.dart';
import 'package:flutter/material.dart';

class ProductBottomsheet extends StatefulWidget {
  final bool isEdit;
  const ProductBottomsheet({super.key, required this.isEdit});

  static Future<void> show(BuildContext context, {required bool isEdit}) async {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Stack(
        children: [
          InkWell(
            onTap: () {
              Navigator.pop(context);
            },
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: ProductBottomsheet(
              isEdit: isEdit,
            ),
          ),
        ],
      ),
    );
  }

  @override
  State<ProductBottomsheet> createState() => _ProductBottomsheetState();
}

class _ProductBottomsheetState extends State<ProductBottomsheet> {
  File? image;
  final TextEditingController dishNameController = TextEditingController();
  final TextEditingController dishPriceController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 35),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 17),
              child: Text(
                widget.isEdit ? "Edit Product" : "Add New Product",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1D2939),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ImageUploadWidget(
              label: "Upload Dish Photo*",
              image: image,
              onImageSelected: (image) {
                setState(() {
                  this.image = image;
                });
              },
            ),
            const SizedBox(height: 20),
            CustomFeild(
              label: "Dish Name",
              hint: "Enter Dish Name",
              isRequired: true,
              onChanged: (value) {
                setState(() {
                  dishNameController.text = value;
                });
              },
            ),
            const SizedBox(height: 20),
            CustomFeild(
              label: "Dish Price",
              hint: "Enter Dish Price",
              prefixIcon: Padding(
                padding: const EdgeInsetsDirectional.only(start: 20, top: 12),
                child: Text(
                  "£",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
              ),
              isNumeric: true,
              isRequired: true,
              onChanged: (value) {
                setState(() {
                  dishPriceController.text = value;
                });
              },
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 17),
              child: Row(
                children: [
                  Flexible(
                    child: Container(
                      height: 40,
                      width: 65,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Color(0xFFD0D5DD),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.all(0),
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          "Back",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF717680),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Container(
                      height: 40,
                      width: 150,
                      decoration: BoxDecoration(
                        color: (image != null &&
                                dishNameController.text.isNotEmpty &&
                                dishPriceController.text.isNotEmpty)
                            ? AppColors.primaryBlue
                            : Color(0xFFE0DEE1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ElevatedButton(
                        onPressed: (image != null &&
                                dishNameController.text.isNotEmpty &&
                                dishPriceController.text.isNotEmpty)
                            ? () {
                                Navigator.pop(context);
                                if (widget.isEdit == false) {
                                  AddedSuccessfullyBottomsheet().show(context);
                                }
                              }
                            : () {},
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.all(0),
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.check,
                                color: (image != null &&
                                        dishNameController.text.isNotEmpty &&
                                        dishPriceController.text.isNotEmpty)
                                    ? Colors.white
                                    : Colors.black),
                            const SizedBox(width: 5),
                            Text(
                              widget.isEdit ? "Save Product" : "Add Product",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: (image != null &&
                                        dishNameController.text.isNotEmpty &&
                                        dishPriceController.text.isNotEmpty)
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}
