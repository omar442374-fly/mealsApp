import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:meals_app/Core/Styles/app_colors.dart';
import 'package:meals_app/Core/Styles/app_styles.dart';
import 'package:meals_app/Core/Widgets/Textfeild_widget.dart';
import 'package:meals_app/Core/Widgets/primary_elevated_buttons.dart';
import 'package:meals_app/Database/DB/Models/db_helper.dart';
import 'package:meals_app/Database/DB/Models/meal_model.dart';
import 'package:meals_app/Routing/app_routes.dart';

class UpdateMeal extends StatefulWidget {
  const UpdateMeal({super.key});

  @override
  State<UpdateMeal> createState() => _UpdateMealState();
}

class _UpdateMealState extends State<UpdateMeal> {
  late TextEditingController mealNameController;
  late TextEditingController imageUrlController;
  late TextEditingController rateController;
  late TextEditingController descriptionController;
  late TextEditingController timeController;

  final formkey = GlobalKey<FormState>();
  bool isLoading = false;
  DbHelper helper = DbHelper();

  @override
  void initState() {
    super.initState();
    mealNameController = TextEditingController();
    imageUrlController = TextEditingController();
    rateController = TextEditingController();
    descriptionController = TextEditingController();
    timeController = TextEditingController();
  }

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
                  Text("Update Meal", style: AppStyles.subHeadlinesStyle),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.all(10.w),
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
                key: formkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLabel("Meal Name"),
                    TextfeildWidget(
                      inputType: TextInputType.text,
                      hinttext: "Enter the meal name",
                      controller: mealNameController,
                      validator: (val) =>
                          val!.isEmpty ? "please add name for Meal" : null,
                    ),
                    SizedBox(height: 12.h),

                    _buildLabel("Image URL"),
                    TextfeildWidget(
                      inputType: TextInputType.text,
                      hinttext: "Enter the Image URL",
                      controller: imageUrlController,
                      validator: (val) =>
                          val!.isEmpty ? "please add Image URL" : null,
                    ),
                    SizedBox(height: 12.h),

                    _buildLabel("Rate"),
                    TextfeildWidget(
                      inputType: TextInputType.number,
                      hinttext: "Enter the rate",
                      controller: rateController,
                      validator: (val) =>
                          val!.isEmpty ? "please add rate" : null,
                    ),
                    SizedBox(height: 12.h),

                    _buildLabel("Time"),
                    TextfeildWidget(
                      inputType: TextInputType.text,
                      hinttext: "Enter the time",
                      controller: timeController,
                      validator: (val) =>
                          val!.isEmpty ? "please add time" : null,
                    ),
                    SizedBox(height: 12.h),

                    _buildLabel("Description"),
                    TextfeildWidget(
                      inputType: TextInputType.text,
                      hinttext: "Enter the description",
                      controller: descriptionController,
                      maxLines: 4,
                      validator: (val) =>
                          val!.isEmpty ? "please add description" : null,
                    ),
                    SizedBox(height: 30.h),

                    PrimaryButtons(
                      title: "Update",
                      onPress: () async {
                        if (formkey.currentState!.validate()) {
                          setState(() => isLoading = true);

                          final mealName = mealNameController.text;
                          final exists = await _checkMealExists(mealName);

                          if (exists) {
                            Meal updatedMeal = Meal(
                              mealName: mealName,
                              photoLocation: imageUrlController.text,
                              rate: rateController.text,
                              time: timeController.text,
                              description: descriptionController.text,
                            );

                            await helper.updatemeal(updatedMeal);

                            if (context.mounted) {
                              GoRouter.of(context).pushReplacementNamed(
                                AppRoutes.home,
                              );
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
                    SizedBox(height: 30.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h, top: 12.h),
      child: Text(
        text,
        style: AppStyles.mealNameStyle.copyWith(fontSize: 14.sp),
      ),
    );
  }
}
