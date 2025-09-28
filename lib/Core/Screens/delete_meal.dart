import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:meals_app/Core/Styles/app_colors.dart';
import 'package:meals_app/Core/Styles/app_styles.dart';
import 'package:meals_app/Core/Widgets/Textfeild_widget.dart';
import 'package:meals_app/Core/Widgets/primary_elevated_buttons.dart';
import 'package:meals_app/Database/DB/Models/db_helper.dart';
import 'package:meals_app/Routing/app_routes.dart';

class DeleteMeal extends StatefulWidget {
  const DeleteMeal({super.key});

  @override
  State<DeleteMeal> createState() => _DeleteMealState();
}

class _DeleteMealState extends State<DeleteMeal> {
  TextEditingController mealNameController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool isLoading = false;

  DbHelper helper = DbHelper();

  Future<bool> _checkMealExists(String mealName) async {
    final meals = await helper.getmeal();
    return meals.any((meal) => meal.mealName == mealName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SafeArea(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Text("Delete Meal", style: AppStyles.subHeadlinesStyle),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.all(24.w),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.backgroundColor,
                          border: Border.all(
                            color: AppColors.greyColor,
                            width: 0.5.sp,
                          ),
                        ),
                        child: IconButton(
                          onPressed: () {
                            GoRouter.of(context).pop();
                          },
                          icon: Icon(
                            Icons.arrow_back_ios_new,
                            size: 20.sp,
                            color: AppColors.blackColor,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Form(
                key: formKey,
                child: isLoading
                    ? SizedBox(
                        width: double.infinity,
                        height: MediaQuery.of(context).size.height * 0.7,
                        child: Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primaryColor,
                          ),
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Meal Name",
                            style: AppStyles.mealNameStyle.copyWith(
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          TextfeildWidget(
                            inputType: TextInputType.text,
                            hinttext: "Enter the meal name to delete",
                            controller: mealNameController,
                            validator: (val) {
                              if (val!.isEmpty) {
                                return "Please enter the meal name";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 60.h),
                          PrimaryButtons(
                            title: "Delete",
                            onPress: () async {
                              if (formKey.currentState!.validate()) {
                                setState(() => isLoading = true);

                                final mealName = mealNameController.text;
                                final exists = await _checkMealExists(mealName);

                                if (exists) {
                                  await helper.deletTask(mealName);
                                  mealNameController.clear();

                                  if (context.mounted) {
                                    GoRouter.of(
                                      context,
                                    ).pushReplacementNamed(AppRoutes.home);
                                  }
                                } else {
                                  setState(() => isLoading = false);

                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          "Meal not found, please enter another name.",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 14.sp,
                                          ),
                                        ),
                                        backgroundColor: Colors.red,
                                      ),
                                    );
                                  }
                                }
                              }
                            },
                          ),
                          SizedBox(height: 20.h),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
