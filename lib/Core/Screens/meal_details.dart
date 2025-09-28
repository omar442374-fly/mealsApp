import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:meals_app/Core/Styles/app_colors.dart';
import 'package:meals_app/Core/Styles/app_styles.dart';
import 'package:meals_app/Database/DB/Models/meal_model.dart';

class MealDetails extends StatelessWidget {
  final Meal meal;
  const MealDetails({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child: CachedNetworkImage(
                        imageUrl: meal.photoLocation!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 327.h,
                      ),
                    ),
                    Positioned(
                      left: 12.w,
                      top: 12.h,
                      child: InkWell(
                        onTap: () {
                          GoRouter.of(context).pop();
                        },
                        child: Container(
                          alignment: Alignment.center,
                          padding: EdgeInsets.all(12.sp),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.white, width: 2),
                            color: Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.arrow_back,
                            color: AppColors.backgroundColor,
                            size: 16.sp,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(meal.mealName, style: AppStyles.mealNameStyle),
                  SizedBox(height: 13.h),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xffFE8C00).withOpacity(0.06),
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        children: [
                          Icon(
                            Icons.timelapse_rounded,
                            size: 18,
                            color: AppColors.primaryColor,
                          ),
                          SizedBox(width: 4.w),
                          Text(meal.time, style: AppStyles.descriptionStyle),
                          Spacer(),
                          Icon(
                            Icons.star,
                            size: 16,
                            color: AppColors.primaryColor,
                          ),
                          SizedBox(width: 4.w),
                          Text(meal.rate, style: AppStyles.descriptionStyle),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 27.h),
                  Divider(thickness: 2.sp, color: AppColors.greyColor),
                  SizedBox(height: 24.h),
                  Text("Description", style: AppStyles.subHeadlinesStyle),
                  SizedBox(height: 8.h),
                  Text(meal.description, style: AppStyles.descriptionStyle),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
