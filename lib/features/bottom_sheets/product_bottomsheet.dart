import 'dart:ui';
import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:cloud_kitchen_app/controllers/inventory_controller.dart';
import 'package:cloud_kitchen_app/controllers/profile_controller.dart';
import 'package:cloud_kitchen_app/features/my_inventory/widgets/food_radios.dart';
import 'package:cloud_kitchen_app/features/restaurant_registration/widgets/image_upload_widget.dart';
import 'package:cloud_kitchen_app/models/dish_model.dart';
import 'package:cloud_kitchen_app/widgets/textfeild.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProductBottomsheet extends StatelessWidget {
  final bool isEdit;
  final DishModel? dish;
  const ProductBottomsheet({super.key, required this.isEdit, this.dish});

  static Future<void> show(BuildContext context,
      {required bool isEdit, DishModel? dish}) async {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Stack(
        children: [
          InkWell(
            onTap: () {
              Navigator.pop(context);
              Provider.of<InventoryController>(context, listen: false)
                  .clearFeilds();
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
              dish: dish,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<InventoryController>(
      builder: (context, value, child) => Padding(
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
                  isEdit ? "Edit Product" : "Add New Product",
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
                image: value.imageFile,
                imageUrl: value.imageUrl,
                onImageSelected: (image) {
                  value.setImageFile(image);
                },
                onImageRemoved: () {
                  value.setImageUrl(null);
                },
              ),
              const SizedBox(height: 20),
              CustomFeild(
                controller: value.dishNameController,
                label: "Dish Name",
                hint: "Enter Dish Name",
                isRequired: true,
              ),
              const SizedBox(height: 20),
              CustomFeild(
                controller: value.dishPriceController,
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
              ),
              if (Provider.of<ProfileController>(context)
                      .restaurantInfo
                      ?.foodPreference ==
                  'Both')
                const SizedBox(height: 20),
              if (Provider.of<ProfileController>(context)
                      .restaurantInfo
                      ?.foodPreference ==
                  'Both')
                FoodRadios(
                  foodPreference: value.foodpreference,
                  onChange: (foodPref) {
                    value.setFoodPreference(foodPref);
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
                            Provider.of<InventoryController>(context,
                                    listen: false)
                                .clearFeilds();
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
                          color: value.isValid(context)
                              ? AppColors.primaryBlue
                              : Color(0xFFE0DEE1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: ElevatedButton(
                          onPressed: value.isValid(context)
                              ? isEdit
                                  ? () {
                                      value.updateDish(context, dish!);
                                    }
                                  : () {
                                      value.addDish(context);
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
                                  color: value.isValid(context)
                                      ? Colors.white
                                      : Colors.black),
                              const SizedBox(width: 5),
                              Text(
                                isEdit ? "Save Product" : "Add Product",
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: value.isValid(context)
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
      ),
    );
  }
}
