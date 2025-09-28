import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:meals_app/Core/Styles/app_colors.dart';
import 'package:meals_app/Core/Styles/app_styles.dart';
import 'package:meals_app/Core/Widgets/meal_widget.dart';
import 'package:meals_app/Core/Widgets/top_home_page.dart';
import 'package:meals_app/Database/DB/Models/db_helper.dart';
import 'package:meals_app/Database/DB/Models/meal_model.dart';
import 'package:meals_app/Routing/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    DbHelper helper = DbHelper.helper;
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopHomePage(),
          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Text("Your Food", style: AppStyles.subHeadlinesStyle),
          ),
          Expanded(
            child: FutureBuilder(
              future: helper.getmeal(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryColor,
                    ),
                  );
                } else if (snapshot.hasData) {
                  if (snapshot.data!.isEmpty) {
                    return Center(
                      child: Text(
                        "No Meals Found",
                        style: AppStyles.subHeadlinesStyle,
                      ),
                    );
                  }
                  return GridView.builder(
                    itemCount: snapshot.data!.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16.sp,
                      crossAxisSpacing: 16.sp,
                      childAspectRatio: 0.9,
                    ),
                    itemBuilder: (context, index) {
                      Meal meal = snapshot.data![index];
                      return MealWidget(
                        photoLocation: meal.photoLocation!,
                        mealName: meal.mealName,
                        rate: meal.rate,
                        time: meal.time,
                        onTap: () {
                          GoRouter.of(
                            context,
                          ).pushNamed(AppRoutes.mealDetailsPage, extra: meal);
                        },
                      );
                    },
                  );
                } else if (snapshot.hasError) {
                  return Center(child: Text("${snapshot.error}"));
                }

                return Container();
              },
            ),
          ),
          SizedBox(height: 35.h),
          Padding(
            padding: EdgeInsets.only(right: 22.w, left: 22.w, bottom: 10.h),
            child: Align(
              alignment: Alignment.bottomRight,
              child: InkWell(
                onTap: () {
                  GoRouter.of(context).pushNamed(AppRoutes.addMealPage);
                },
                child: Icon(
                  Icons.add_circle_outline,
                  color: AppColors.primaryColor,
                  size: 60,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
