import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meals_app/Core/Styles/app_assets.dart';
import 'package:meals_app/Core/Styles/app_styles.dart';

class TopHomePage extends StatelessWidget {
  const TopHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Stack(
        children: [
          Image.asset(
            AppAssets.home,
            width: double.infinity,
            height: 230.h,
            fit: BoxFit.cover,
          ),
          Positioned(
            top: 20.h,
            left: 15.w,
            bottom: 20.h,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width: 195.w,
                height: 180.h,
                decoration: BoxDecoration(
                  color: Color(0xffFE8C00).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(48.r),
                ),
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Welcome Add A New Recipe",
                    style: AppStyles.onBoardingStyle,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
