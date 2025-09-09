import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:cloud_kitchen_app/controllers/inventory_controller.dart';
import 'package:cloud_kitchen_app/controllers/profile_controller.dart';
import 'package:cloud_kitchen_app/features/bottom_sheets/product_bottomsheet.dart';
import 'package:cloud_kitchen_app/models/dish_model.dart';
import 'package:cloud_kitchen_app/widgets/shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class FoodDetailsCard extends StatelessWidget {
  final DishModel dish;
  const FoodDetailsCard({super.key, required this.dish});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Color(0xffD0D5DD),
            width: 0.5,
          ),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 137,
                  height: 72,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.grey[300],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      dish.dishPhotoURL!,
                      fit: BoxFit.cover,
                      width: 137,
                      height: 72,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) {
                          return child;
                        }
                        return SizedBox(
                          width: 137,
                          height: 72,
                          child: ShimmerLoading(),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 137,
                          height: 72,
                          color: Colors.grey[200],
                          child: Icon(
                            Icons.image_not_supported,
                            color: Colors.grey[400],
                            size: 24,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                SizedBox(
                  height: 72,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dish.dishName,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textGrey,
                        ),
                      ),
                      Text(
                        '£${dish.dishPrice}',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff1D2939),
                        ),
                      ),
                      if (dish.foodPreference != null &&
                          Provider.of<ProfileController>(context, listen: false)
                                  .restaurantInfo
                                  ?.foodPreference ==
                              'Both')
                        Row(
                          children: [
                            Icon(
                              Icons.circle,
                              size: 17,
                              color: dish.foodPreference == 'Veg'
                                  ? AppColors.vegGreen
                                  : AppColors.nonvegRed,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              dish.foodPreference!,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: dish.foodPreference == 'Veg'
                                    ? AppColors.vegGreen
                                    : AppColors.nonvegRed,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 13),
            Row(
              children: [
                Container(
                  height: 40,
                  width: 87,
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      Provider.of<InventoryController>(context, listen: false)
                          .loadData(dish);
                      ProductBottomsheet.show(
                        context,
                        isEdit: true,
                        dish: dish,
                      );
                    },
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
                        SvgPicture.asset("assets/edit_icon.svg"),
                        const SizedBox(width: 10),
                        Text(
                          "Edit",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  "Out Of Stock",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.nonvegRed,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Transform.scale(
                    scale: 0.8,
                    child: Switch(
                      value: dish.dishInStock,
                      onChanged: (value) {
                        Provider.of<InventoryController>(context, listen: false)
                            .updateStockStatus(dish.docID!, value);
                      },
                      inactiveThumbColor: Colors.white,
                      thumbIcon: WidgetStateProperty.resolveWith<Icon?>(
                        (Set<WidgetState> states) {
                          return const Icon(Icons.circle,
                              size: 16, color: Colors.white);
                        },
                      ),
                      inactiveTrackColor: AppColors.nonvegRed,
                      activeTrackColor: AppColors.vegGreen,
                      thumbColor: WidgetStateProperty.resolveWith<Color>(
                        (Set<WidgetState> states) {
                          if (states.contains(WidgetState.selected)) {
                            return Colors.white;
                          }
                          return Colors.white;
                        },
                      ),
                      trackOutlineColor:
                          WidgetStateProperty.all(Colors.transparent),
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ),
                Text(
                  "In Stock",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.vegGreen,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
