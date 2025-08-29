import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:cloud_kitchen_app/controllers/restaurant_registration_controller.dart';
import 'package:cloud_kitchen_app/features/restaurant_registration/widgets/avg_time_dropdown.dart';
import 'package:cloud_kitchen_app/features/restaurant_registration/widgets/food_preference_radios.dart';
import 'package:cloud_kitchen_app/features/restaurant_registration/widgets/image_upload_widget.dart';
import 'package:cloud_kitchen_app/features/restaurant_registration/widgets/time_picker_widget.dart';
import 'package:cloud_kitchen_app/widgets/screen_wrapper.dart';
import 'package:cloud_kitchen_app/widgets/textfeild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class RestaurantRegistrationScreen extends StatelessWidget {
  const RestaurantRegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<RestaurantRegistrationController>(
      builder: (context, value, child) => ScreenWrapper(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 17),
                    child: SizedBox(
                      width: 183,
                      height: 80,
                      child: SvgPicture.asset('assets/Icon.svg'),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 17),
                    child: FittedBox(
                      child: Text(
                        "Restaurant Registration",
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  CustomFeild(
                    label: "Restaurant Name",
                    hint: "Enter restaurant",
                    isRequired: true,
                    controller: value.restaurantNameController,
                  ),
                  const SizedBox(height: 15),
                  FoodPreferenceRadios(
                    foodPreference: value.foodPreference,
                    onChange: (preference) {
                      value.setFoodPreference(preference);
                    },
                  ),
                  const SizedBox(height: 20),
                  CustomFeild(
                    label: "Restaurant Number",
                    hint: "Enter phone number",
                    isRequired: true,
                    isNumeric: true,
                    maxLength: 10,
                    controller: value.phoneController,
                  ),
                  const SizedBox(height: 15),
                  ImageUploadWidget(
                    label: 'Upload Restaurant Photo*',
                    image: value.restaurantImage,
                    onImageSelected: (image) {
                      value.setRestaurantImage(image);
                    },
                  ),
                  const SizedBox(height: 20),
                  AvgTimeDropdownWidget(
                    label: "Average Time Take Deliver The Food",
                    isRequired: true,
                    value: value.avgTime,
                    onChanged: (time) {
                      value.setAvgTime(time);
                    },
                  ),
                  const SizedBox(height: 15),
                  TimePickerWidget(
                    lable: "Restaurant Open Time",
                    hint: value.openTime != null
                        ? "${value.openTime!.hour}:${value.openTime!.minute}"
                        : null,
                    isRequired: true,
                    onTimeSelected: (time) {
                      value.setOpenTime(time);
                    },
                  ),
                  const SizedBox(height: 15),
                  TimePickerWidget(
                    lable: "Restaurant Close Time",
                    hint: value.closeTime != null
                        ? "${value.closeTime!.hour}:${value.closeTime!.minute}"
                        : null,
                    isRequired: true,
                    onTimeSelected: (time) {
                      value.setCloseTime(time);
                    },
                  ),
                  const SizedBox(height: 15),
                  CustomFeild(
                    label: "Fetch Your Latitude and Longitude",
                    isRequired: true,
                    readOnly: true,
                    hint: value.isLoadingLocation
                        ? "Fetching...."
                        : value.latLong != null
                            ? "${value.latLong!.latitude.toStringAsFixed(4)}° N  ${value.latLong!.longitude.toStringAsFixed(4)}° E"
                            : "Tap here to fetch your Latitude & Longitude",
                    hintColor: value.latLong != null ? Colors.black : null,
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(14),
                      child: SvgPicture.asset(
                        "assets/fullscreen_exit.svg",
                      ),
                    ),
                    onTap: value.saveLocation,
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 17),
                    child: Text(
                      "Make sure your at restaurant location",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF475467),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  CustomFeild(
                    label: "Pin code",
                    hint: "Enter pin code",
                    isRequired: true,
                    maxLength: 6,
                    isNumeric: true,
                    controller: value.pincodeController,
                  ),
                  const SizedBox(height: 15),
                  CustomFeild(
                    label: "Google Map Location URL",
                    hint: "Paste your google map url here",
                    isRequired: true,
                    controller: value.googleMapLinkController,
                  ),
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 17),
                    child: Text(
                      "Copy from google map and paste here",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF475467),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  CustomFeild(
                    label: "Restaurant Policy",
                    hint: "Enter policy",
                    isRequired: true,
                    maxLines: 6,
                    controller: value.restaurantPolicyController,
                  ),
                  const SizedBox(height: 15),
                  Container(
                    width: double.infinity,
                    height: 50,
                    margin: const EdgeInsets.symmetric(horizontal: 17),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      child: ElevatedButton(
                        onPressed: value.isValid()
                            ? () {
                                value.saveRestaurantDetails();
                              }
                            : () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: value.isValid()
                              ? AppColors.primaryBlue
                              : const Color(0xFFE0E0E0),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          'Submit For Verification',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w400,
                            color:
                                value.isValid() ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
