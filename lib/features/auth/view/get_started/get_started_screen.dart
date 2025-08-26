import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:cloud_kitchen_app/controllers/owner_info_controller.dart';
import 'package:cloud_kitchen_app/widgets/screen_wrapper.dart';
import 'package:cloud_kitchen_app/widgets/textfeild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class GetstartedScreen extends StatelessWidget {
  GetstartedScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  final bool _autoValidate = false;

  @override
  Widget build(BuildContext context) {
    return ScreenWrapper(
      child: Consumer<OwnerInfoController>(
        builder: (context, value, child) => Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 70, bottom: 40),
                    child: SizedBox(
                        width: 183,
                        height: 80,
                        child: SvgPicture.asset('assets/Icon.svg')),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20, bottom: 10),
                      child: const Text(
                        'Get Started',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 30,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  Form(
                    key: _formKey,
                    autovalidateMode: _autoValidate
                        ? AutovalidateMode.onUserInteraction
                        : AutovalidateMode.disabled,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFeild(
                          label: "First name",
                          hint: "Enter first name",
                          controller: value.firstNameController,
                          isRequired: true,
                        ),
                        const SizedBox(height: 15),
                        CustomFeild(
                          label: "Last name",
                          hint: "Enter last name",
                          controller: value.lastNameController,
                        ),
                        const SizedBox(height: 15),
                        CustomFeild(
                          label: "Email",
                          hint: "Enter mail id",
                          controller: value.emailController,
                        ),
                        const SizedBox(height: 30),
                        _buildSubmitButton(context),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    // Accept context here
    return Consumer<OwnerInfoController>(
      builder: (context, value, child) => Container(
        width: double.infinity,
        height: 50,
        margin: const EdgeInsets.only(left: 17, right: 17, bottom: 30),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          child: ElevatedButton(
            onPressed: value.firstNameController.text.isNotEmpty
                ? () {
                    value.saveOwnerInfo();
                  }
                : () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: value.firstNameController.text.isNotEmpty
                  ? AppColors.primaryBlue
                  : const Color(0xFFE0E0E0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: Text(
              'Next',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: value.firstNameController.text.isNotEmpty
                    ? Colors.white
                    : Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
