import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:cloud_kitchen_app/controllers/profile_controller.dart';
import 'package:cloud_kitchen_app/features/profile/about_us/about_us.dart';
import 'package:cloud_kitchen_app/features/profile/cancellation_policy/cancellation_policy.dart';
import 'package:cloud_kitchen_app/features/profile/contact_us/contact_us.dart';
import 'package:cloud_kitchen_app/features/profile/faq/faq_screen.dart';
import 'package:cloud_kitchen_app/features/profile/privacy_policy/privacy_policy.dart';
import 'package:cloud_kitchen_app/features/profile/widgets/delete_dialog.dart';
import 'package:cloud_kitchen_app/features/profile/widgets/logout_dialog.dart';
import 'package:cloud_kitchen_app/services/auth_service.dart';
import 'package:cloud_kitchen_app/widgets/screen_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileController>(
      builder: (context, value, child) => ScreenWrapper(
        child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              leadingWidth: 5,
              leading: Container(),
              elevation: 0,
              title: Padding(
                padding: const EdgeInsets.only(left: 2.0),
                child: Text(
                  'My Profile',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              actions: [
                Container(
                    margin: const EdgeInsets.only(right: 16),
                    padding: const EdgeInsets.all(8),
                    child: Container(
                        width: 90,
                        height: 37,
                        child: SvgPicture.asset('assets/Icon.svg'))),
              ],
            ),
            body: SingleChildScrollView(
                physics: BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 17),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 12),
                        margin: const EdgeInsets.only(
                            left: 0, right: 0, bottom: 20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Color.fromARGB(255, 206, 201, 201),
                            width: 1,
                          ),
                          // boxShadow: [
                          //   BoxShadow(
                          //     color: const Color.fromARGB(255, 182, 179, 179)
                          //         .withOpacity(0.5),
                          //     blurRadius: 7,
                          //     offset: Offset(0, 3),
                          //   ),
                          // ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(children: [
                              Container(
                                width: 60,
                                height: 60,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.asset(
                                    'assets/profilee.png',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "${value.ownerInfo?.firstName ?? ''} ${value.ownerInfo?.lastName ?? ''}",
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xff101828),
                                    ),
                                  ),
                                  SizedBox(height: 2),
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.476,
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Text(
                                        value.ownerInfo?.email ??
                                            value.ownerInfo?.mobileNumber ??
                                            '',
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Color(0xff475467),
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ]),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                          border:
                              Border.all(color: Colors.grey[300]!, width: 1),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildSettingImageOption(
                              'About Us',
                              'assets/lock.svg',
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AboutUsScreen(),
                                  ),
                                );
                              },
                            ),
                            _buildDivider(),
                            _buildSettingImageOption(
                              'Contact Us',
                              'assets/lock.svg',
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ContactUsScreen(),
                                  ),
                                );
                              },
                            ),
                            _buildDivider(),
                            _buildSettingImageOption(
                              'Privacy Policy & Terms and Conditions',
                              'assets/lock.svg',
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PrivacyPolicyScreen(),
                                  ),
                                );
                              },
                            ),
                            _buildDivider(),
                            _buildSettingImageOption(
                              'Cancellation & Deletion Policy',
                              'assets/lock.svg',
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        CancellationPolicyScreen(),
                                  ),
                                );
                              },
                            ),
                            _buildDivider(),
                            _buildSettingImageOption(
                              'FAQ',
                              'assets/shield.svg',
                              onTap: () async {
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => FAQScreen(),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                      Column(
                        children: [
                          Container(
                            height: 48,
                            width: MediaQuery.of(context).size.width * 0.9,
                            child: ElevatedButton(
                              onPressed: () async {
                                final shouldLogout =
                                    await showLogoutDialog(context);
                                if (shouldLogout == true) {
                                  AuthService().signOut(context);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryBlue,
                                // padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.logout_rounded,
                                    color: Colors.white,
                                    size: 19,
                                  ),
                                  SizedBox(width: 10),
                                  Flexible(
                                    child: Text(
                                      'Logout',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Container(
                            height: 48,
                            width: MediaQuery.of(context).size.width * 0.9,
                            child: GestureDetector(
                              onTap: () async {
                                final shouldDelete =
                                    await showDeleteDialog(context);
                                if (shouldDelete == true) {
                                  if (context.mounted) {
                                    AuthService().deleteAccount(context);
                                  }
                                }
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    'assets/deleteacc.svg',
                                    width: 18,
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    'Delete Account',
                                    style: TextStyle(
                                      color: Color(0xffD92D20),
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15),
                    ]))),
      ),
    );
  }

  Widget _buildSettingImageOption(String title, String image,
      {required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 9.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 20,
                    width: 20,
                    child: SvgPicture.asset(
                      image,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff101828)),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.black,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      color: Colors.black,
      thickness: 0.2,
    );
  }
}
