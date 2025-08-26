import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:cloud_kitchen_app/controllers/auth_controller.dart';
import 'package:cloud_kitchen_app/widgets/screen_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  bool _hasPhoneNumber = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));
    Future.delayed(const Duration(milliseconds: 200), () {
      _animationController.forward();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authController =
          Provider.of<AuthController>(context, listen: false);
      authController.phoneController.addListener(() {
        if (mounted) {
          setState(() {
            _hasPhoneNumber = authController.phoneController.text.length == 10;
          });
        }
      });
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScreenWrapper(
      child: Consumer<AuthController>(
        builder: (context, value, child) => Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 27),
                      child: SingleChildScrollView(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: MediaQuery.of(context).size.height -
                                MediaQuery.of(context).padding.top -
                                MediaQuery.of(context).padding.bottom,
                          ),
                          child: IntrinsicHeight(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                const SizedBox(height: 70),
                                Container(
                                  width: 70,
                                  height: 70,
                                  decoration: BoxDecoration(
                                    color:
                                        AppColors.primaryBlue.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.lock,
                                    size: 36,
                                    color: AppColors.primaryBlue,
                                  ),
                                ),
                                const SizedBox(height: 26),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: const [
                                    Text(
                                      'Login \u{1F512}',
                                      style: TextStyle(
                                        fontSize: 33,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  "You're logging in with mobile number",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 30),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: TextField(
                                        controller: value.phoneController,
                                        keyboardType: TextInputType.phone,
                                        inputFormatters: [
                                          FilteringTextInputFormatter
                                              .digitsOnly,
                                          LengthLimitingTextInputFormatter(10),
                                        ],
                                        decoration: InputDecoration(
                                          labelText: 'Phone number',
                                          hintText: _hasPhoneNumber
                                              ? ''
                                              : '+91  Enter Phone Number',
                                          labelStyle: TextStyle(
                                              color: AppColors.primaryBlue),
                                          prefixText:
                                              _hasPhoneNumber ? '+91  ' : null,
                                          prefixStyle: const TextStyle(
                                            color: AppColors.primaryBlue,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: !_hasPhoneNumber
                                                      ? Colors.black
                                                      : AppColors.primaryBlue)),
                                          border: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                  color: Colors.black)),
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 16,
                                          ),
                                        ),
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: _hasPhoneNumber
                                              ? AppColors.primaryBlue
                                              : Colors.black,
                                          fontWeight: _hasPhoneNumber
                                              ? FontWeight.w500
                                              : FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 4.0),
                                      child: Text(
                                        '    This will create an account if you don\'t have one.',
                                        style: TextStyle(
                                            fontSize: 12,
                                            color: !_hasPhoneNumber
                                                ? Colors.black
                                                : AppColors.primaryBlue),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 32),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Transform.scale(
                                      scale: 1.0,
                                      child: Checkbox(
                                        materialTapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                        visualDensity: VisualDensity.compact,
                                        value: value.isTermsAccepted,
                                        onChanged: (values) {
                                          value.toggleTermsAccepted(values);
                                        },
                                        activeColor: AppColors.primaryBlue,
                                        checkColor: Colors.white,
                                        side: BorderSide(
                                          color: value.isTermsAccepted
                                              ? AppColors.primaryBlue
                                              : Colors.black,
                                          width: 2,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 3),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.only(top: 4),
                                        child: Text(
                                          maxLines: 2,
                                          "I'm hear-by accepting the terms and conditions of \nApp Name to use this app",
                                          style: TextStyle(fontSize: 12),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          bottomNavigationBar: Container(
            padding: const EdgeInsets.symmetric(horizontal: 27.0),
            width: double.infinity,
            height: 50,
            margin: const EdgeInsets.only(bottom: 30),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              child: ElevatedButton(
                onPressed: (_hasPhoneNumber && value.isTermsAccepted)
                    ? () {
                        value.sendOtp(context);
                      }
                    : () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: (_hasPhoneNumber && value.isTermsAccepted)
                      ? AppColors.primaryBlue
                      : const Color(0xFFE0DEE1),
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
                    color: (_hasPhoneNumber && value.isTermsAccepted)
                        ? Colors.white
                        : Colors.black,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
