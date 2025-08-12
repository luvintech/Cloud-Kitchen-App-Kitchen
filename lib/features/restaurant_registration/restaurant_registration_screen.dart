import 'package:cloud_kitchen_app/features/restaurant_registration/widgets/food_preference_radios.dart';
import 'package:cloud_kitchen_app/features/restaurant_registration/widgets/image_upload_widget.dart';
import 'package:cloud_kitchen_app/features/restaurant_registration/widgets/time_picker_widget.dart';
import 'package:cloud_kitchen_app/widgets/screen_wrapper.dart';
import 'package:cloud_kitchen_app/widgets/textfeild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class RestaurantRegistrationScreen extends StatelessWidget {
  const RestaurantRegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenWrapper(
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
                ),
                const SizedBox(height: 15),
                foodPreferenceRadios(),
                const SizedBox(height: 20),
                CustomFeild(
                  label: "Restaurant Number",
                  hint: "Enter phone number",
                  isRequired: true,
                ),
                const SizedBox(height: 15),
                imageUploadWidget(),
                const SizedBox(height: 20),
                TimePickerWidget(
                  lable: "Average Time Take Deliver The Food",
                  isRequired: true,
                ),
                const SizedBox(height: 15),
                TimePickerWidget(
                  lable: "Restaurant Open Time",
                  isRequired: true,
                ),
                const SizedBox(height: 15),
                TimePickerWidget(
                  lable: "Restaurant Close Time",
                  isRequired: true,
                ),
                const SizedBox(height: 15),
                CustomFeild(
                  label: "Fitch Your Latitude and Longitude",
                  isRequired: true,
                  readOnly: true,
                  hint: "Tap here to fitch your Latitude & Longitude",
                  suffixIcon: Image.asset(
                    'assets/fullscreen_exit.png',
                  ),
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
                const SizedBox(height: 20),
                CustomFeild(
                  label: "Pin code",
                  hint: "Enter pin code",
                  isRequired: true,
                  maxLength: 6,
                  isNumeric: true,
                ),
                const SizedBox(height: 15),
                CustomFeild(
                  label: "Google Map Location URL",
                  hint: "Paste your google map url here",
                  isRequired: true,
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
                ),
                const SizedBox(height: 15),
                Container(
                  width: double.infinity,
                  height: 50,
                  margin: const EdgeInsets.symmetric(horizontal: 17),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                RestaurantRegistrationScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE0E0E0),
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
                          color: Colors.black,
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
    );
  }
}
