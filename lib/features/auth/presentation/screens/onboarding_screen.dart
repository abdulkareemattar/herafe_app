import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:harafi/core/theme/app_theme.dart';
import 'package:harafi/core/localization/generated/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:harafi/core/enums/app_routes_enums.dart';
import 'package:harafi/shared/widgets/app_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:harafi/core/services/shared_prefs_service.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      ref.read(onboardingStatusProvider.notifier).markOnboardingAsSeen();
      context.go(AppRoutes.login.path);
    }
  }

  void _onSkip() {
    ref.read(onboardingStatusProvider.notifier).markOnboardingAsSeen();
    context.go(AppRoutes.login.path);
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    final List<OnboardingData> pages = [
      OnboardingData(
        title: loc.onboardingTitle1,
        description: loc.onboardingDesc1,
        icon: CupertinoIcons.search,
        backgroundColor: const Color(0xFFE1E8FD),
      ),
      OnboardingData(
        title: loc.onboardingTitle2,
        description: loc.onboardingDesc2,
        icon: CupertinoIcons.star_circle_fill,
        backgroundColor: const Color(0xFFF1F3FF),
      ),
      OnboardingData(
        title: loc.onboardingTitle3,
        description: loc.onboardingDesc3,
        icon: CupertinoIcons.car_detailed,
        backgroundColor: const Color(0xFFE8F0FE),
      ),
    ];

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.topEnd,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: TextButton(
                  onPressed: _onSkip,
                  child: Text(
                    loc.skip,
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: AppTheme.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final page = pages[index];
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 250.r,
                          height: 250.r,
                          decoration: BoxDecoration(
                            color: page.backgroundColor,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            page.icon,
                            size: 100.r,
                            color: AppTheme.primary,
                          ),
                        ),
                        SizedBox(height: 48.h),
                        Text(
                          page.title,
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppTheme.textPrimary,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          page.description,
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(
                                color: AppTheme.textSecondary,
                                height: 1.5,
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.all(24.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SmoothPageIndicator(
                    controller: _pageController,
                    count: pages.length,
                    effect: ExpandingDotsEffect(
                      dotHeight: 8.h,
                      dotWidth: 8.w,
                      activeDotColor: AppTheme.primary,
                      dotColor: AppTheme.primary.withValues(alpha: 0.2),
                    ),
                  ),
                  SizedBox(
                    width: 120.w,
                    child: _currentPage == pages.length - 1
                        ? AppButton(text: loc.startNow, onPressed: _onNext)
                        : AppButton(
                            text: loc.next,
                            onPressed: _onNext,
                            isSecondary: false,
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingData {
  final String title;
  final String description;
  final IconData icon;
  final Color backgroundColor;

  OnboardingData({
    required this.title,
    required this.description,
    required this.icon,
    required this.backgroundColor,
  });
}
