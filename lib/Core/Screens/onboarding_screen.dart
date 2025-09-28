import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meals_app/Core/Styles/app_assets.dart';
import 'package:meals_app/Core/Styles/app_colors.dart';
import 'package:meals_app/Core/Widgets/CarouselSliderwidget.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppAssets.onboarding),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            bottom: 40.h,
            right: 32.w,
            child: Container(
              height: 400.h,
              width: 311.w,
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withOpacity(0.9),
                borderRadius: BorderRadius.circular(48.r),
              ),
              child: Carouselsliderwidget(),
            ),
          ),
        ],
      ),
    );
  }
}
