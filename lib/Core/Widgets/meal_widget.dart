import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meals_app/Core/Styles/app_colors.dart';
import 'package:meals_app/Core/Styles/app_styles.dart';

class MealWidget extends StatelessWidget {
  String mealName;
  String photoLocation;
  String rate;
  String time;
  VoidCallback onTap;
  MealWidget({
    super.key,
    required this.mealName,
    required this.photoLocation,
    required this.rate,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Stack(
          children: [
            Container(
              height: 176.h,
              width: 165.w,
              decoration: BoxDecoration(
                color: AppColors.backgroundColor,
                borderRadius: BorderRadius.circular(8.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    offset: const Offset(6, 6),
                    blurRadius: 60.r,
                    spreadRadius: 0,
                  ),
                ],
              ),
            ),
            Positioned(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(16.r),
                  child: CachedNetworkImage(
                    imageUrl: photoLocation,
                    fit: BoxFit.cover,
                    width: 137.w,
                    height: 106.h,
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error, color: Colors.red),
                  ),
                ),
              ),
            ),
            Positioned(
              top: 122.h,
              right: 8.w,
              left: 8.w,
              child: SizedBox(
                width: 120.w,
                child: Text(
                  mealName,
                  maxLines: 1,
                  style: AppStyles.subHeadlinesStyle,
                ),
              ),
            ),
            Positioned(
              top: 140.h,
              bottom: 16.h,
              right: 8.w,
              left: 8.w,
              child: Row(
                children: [
                  Icon(Icons.star, size: 16, color: AppColors.primaryColor),
                  SizedBox(width: 4.w),
                  Text(rate, style: AppStyles.rateandtimeStyle),
                  SizedBox(width: 15.w),
                  Icon(
                    Icons.timelapse_rounded,
                    size: 18,
                    color: AppColors.primaryColor,
                  ),
                  SizedBox(width: 4.w),
                  Text(time, style: AppStyles.rateandtimeStyle),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
