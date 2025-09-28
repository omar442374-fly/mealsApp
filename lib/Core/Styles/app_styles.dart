import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:meals_app/Core/Styles/app_colors.dart';

class AppStyles {
  static TextStyle onBoardingStyle = GoogleFonts.inter(
    fontWeight: FontWeight.w600,
    fontSize: 32.sp,
    color: AppColors.backgroundColor,
  );
  static TextStyle onBoardingsubStyle = GoogleFonts.inter(
    fontWeight: FontWeight.w400,
    fontSize: 14.sp,
    color: AppColors.backgroundColor,
  );

  static TextStyle subHeadlinesStyle = GoogleFonts.inter(
    fontWeight: FontWeight.w500,
    fontSize: 16.sp,
    color: AppColors.blackColor,
  );
  static TextStyle rateandtimeStyle = GoogleFonts.inter(
    fontWeight: FontWeight.w500,
    fontSize: 12.sp,
    color: AppColors.blackColor,
  );

  static TextStyle mealNameStyle = GoogleFonts.inter(
    fontWeight: FontWeight.w400,
    fontSize: 24.sp,
    color: AppColors.blackColor,
  );
  static TextStyle descriptionStyle = GoogleFonts.inter(
    fontWeight: FontWeight.w600,
    fontSize: 14.sp,
    color: AppColors.greyColor,
  );
}
