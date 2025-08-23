import 'package:cloud_kitchen_app/constants/app_colors.dart';
import 'package:cloud_kitchen_app/gates/auth_gate.dart';
import 'package:cloud_kitchen_app/widgets/screen_wrapper.dart';
import 'package:cloud_kitchen_app/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late AnimationController _buttonController;

  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _buttonScaleAnimation;

  final List<OnboardingData> _onboardingData = [
    OnboardingData(
      illustration: 'assets/onboarding_1.svg',
      title: 'Lorem ipsum',
      subtitle: 'dolor sit amet,',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis elit magna, consectetur eu ut non.',
    ),
    OnboardingData(
      illustration: 'assets/onboarding_2.svg',
      title: 'Lorem ipsum',
      subtitle: 'dolor sit amet,',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis elit magna, consectetur eu ut non.',
    ),
    OnboardingData(
      illustration: 'assets/onboarding_3.svg',
      title: 'Lorem ipsum',
      subtitle: 'dolor sit amet,',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis elit magna, consectetur eu ut non.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _buttonController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    ));

    _buttonScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95,
    ).animate(CurvedAnimation(
      parent: _buttonController,
      curve: Curves.easeInOut,
    ));
    _startPageAnimations();
  }

  void _startPageAnimations() {
    _fadeController.reset();
    _slideController.reset();
    _scaleController.reset();

    Future.delayed(const Duration(milliseconds: 100), () {
      _scaleController.forward();
    });

    Future.delayed(const Duration(milliseconds: 200), () {
      _fadeController.forward();
    });

    Future.delayed(const Duration(milliseconds: 300), () {
      _slideController.forward();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ScreenWrapper(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Column(
            children: [
              _buildPageView(),
              _buildNavigationButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPageView() {
    return Expanded(
      child: PageView.builder(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentPage = index;
          });
          _startPageAnimations();
        },
        itemCount: _onboardingData.length,
        itemBuilder: (context, index) {
          return AnimatedOnboardingPage(
            data: _onboardingData[index],
            fadeAnimation: _fadeAnimation,
            slideAnimation: _slideAnimation,
            scaleAnimation: _scaleAnimation,
            onboardingData: _onboardingData,
            currentPage: _currentPage,
          );
        },
      ),
    );
  }

  Widget _buildNavigationButton() {
    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return AnimatedOpacity(
          opacity: _fadeAnimation.value,
          duration: const Duration(milliseconds: 500),
          child: Container(
            alignment: AlignmentDirectional.bottomEnd,
            padding: const EdgeInsets.only(right: 30, bottom: 20),
            child: OnboardingNavigationButton(
              currentPage: _currentPage,
              totalPages: _onboardingData.length,
              buttonScaleAnimation: _buttonScaleAnimation,
              onPressed: _handleNavigationButtonPress,
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleNavigationButtonPress() async {
    _buttonController.forward().then((_) {
      _buttonController.reverse();
    });

    await Future.delayed(const Duration(milliseconds: 100));

    if (_currentPage < _onboardingData.length - 1) {
      _pageController.animateToPage(
        _currentPage + 1,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
      );
    } else {
      _fadeController.reverse().then((_) async {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('onboarding_done', true);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => AuthGate()),
        );
      });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    _buttonController.dispose();
    super.dispose();
  }
}

/// Navigation button widget for onboarding screens
class OnboardingNavigationButton extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final Animation<double> buttonScaleAnimation;
  final VoidCallback onPressed;

  const OnboardingNavigationButton({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.buttonScaleAnimation,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: buttonScaleAnimation,
      child: SizedBox(
        width: 57,
        height: 56,
        child: IconButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
            elevation: 0,
            shadowColor: Colors.transparent,
          ),
          icon: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Icon(
              Icons.arrow_forward_rounded,
              key: ValueKey(currentPage),
              color: Colors.white,
              size: 29,
            ),
          ),
        ),
      ),
    );
  }
}

/// Individual onboarding page with animations
class AnimatedOnboardingPage extends StatelessWidget {
  final OnboardingData data;
  final Animation<double> fadeAnimation;
  final Animation<Offset> slideAnimation;
  final Animation<double> scaleAnimation;
  final List<OnboardingData> onboardingData;
  final int currentPage;

  const AnimatedOnboardingPage({
    super.key,
    required this.data,
    required this.fadeAnimation,
    required this.slideAnimation,
    required this.scaleAnimation,
    required this.onboardingData,
    required this.currentPage,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Spacer(),
          _buildIllustration(),
          const Spacer(),
          _buildTitle(context),
          const SizedBox(height: 20),
          _buildDescription(context),
          const SizedBox(height: 30),
          _buildPageIndicators(),
          const Spacer(),
        ],
      ),
    );
  }

  Widget _buildPageIndicators() {
    return AnimatedBuilder(
      animation: fadeAnimation,
      builder: (context, child) {
        return AnimatedOpacity(
          opacity: fadeAnimation.value,
          duration: const Duration(milliseconds: 500),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                onboardingData.length,
                (index) => _buildPageIndicator(index),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPageIndicator(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: currentPage == index ? 30 : 8,
      decoration: BoxDecoration(
        color: currentPage == index
            ? AppColors.primaryBlue
            : AppColors.primaryBlue.withOpacity(0.2),
        border: Border.all(color: AppColors.primaryBlue),
        borderRadius: BorderRadius.circular(
          4,
        ),
      ),
    );
  }

  Widget _buildIllustration() {
    return AnimatedBuilder(
      animation: scaleAnimation,
      builder: (context, child) {
        return ScaleTransition(
          scale: scaleAnimation,
          child: FadeTransition(
            opacity: fadeAnimation,
            child: SizedBox(
              height: 280,
              child: Center(
                child: OnboardingIllustration(
                  assetPath: data.illustration,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTitle(BuildContext context) {
    return SlideTransition(
      position: slideAnimation,
      child: FadeTransition(
        opacity: fadeAnimation,
        child: OnboardingTitle(
          title: data.title,
          subtitle: data.subtitle,
        ),
      ),
    );
  }

  Widget _buildDescription(BuildContext context) {
    return SlideTransition(
      position: Tween<Offset>(
        begin: const Offset(0, 0.5),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: fadeAnimation is CurvedAnimation
            ? (fadeAnimation as CurvedAnimation).parent
            : AlwaysStoppedAnimation(1.0),
        curve: const Interval(0.5, 1.0, curve: Curves.easeInOut),
      )),
      child: FadeTransition(
        opacity: Tween<double>(
          begin: 0.0,
          end: 1.0,
        ).animate(CurvedAnimation(
          parent: fadeAnimation is CurvedAnimation
              ? (fadeAnimation as CurvedAnimation).parent
              : AlwaysStoppedAnimation(1.0),
          curve: const Interval(0.5, 1.0, curve: Curves.easeInOut),
        )),
        child: Text(
          data.description,
          textAlign: TextAlign.start,
          style: Theme.of(context)
              .textTheme
              .onboardingDescription
              .copyWith(color: Color(0xff141313), fontSize: 16),
        ),
      ),
    );
  }
}

/// Illustration widget with hero animation and placeholder
class OnboardingIllustration extends StatelessWidget {
  final String assetPath;

  const OnboardingIllustration({
    super.key,
    required this.assetPath,
  });

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'illustration_$assetPath',
      child: SvgPicture.asset(
        assetPath,
        fit: BoxFit.cover,
        height: 235,
        placeholderBuilder: (context) {
          return Container(
            width: 160,
            height: 190,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.image,
              size: 100,
              color: Colors.grey,
            ),
          );
        },
      ),
    );
  }
}

/// Title widget with rich text styling
class OnboardingTitle extends StatelessWidget {
  final String title;
  final String subtitle;

  const OnboardingTitle({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.start,
      text: TextSpan(
        style: Theme.of(context).textTheme.onboardingTitle,
        children: [
          TextSpan(
            text: title,
            style: const TextStyle(color: Colors.black, fontSize: 40),
          ),
          const TextSpan(text: '\n'),
          TextSpan(
            text: subtitle,
            style: const TextStyle(color: AppColors.primaryBlue, fontSize: 40),
          ),
          const TextSpan(text: '\n'),
          const TextSpan(
            text: 'consectetur',
            style: TextStyle(color: Colors.black, fontSize: 40),
          ),
        ],
      ),
    );
  }
}

/// Data model for onboarding content
class OnboardingData {
  final String illustration;
  final String title;
  final String subtitle;
  final String description;

  OnboardingData({
    required this.illustration,
    required this.title,
    required this.subtitle,
    required this.description,
  });
}
