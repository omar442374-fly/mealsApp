import 'package:flutter/gestures.dart';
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

class AddMeal extends StatefulWidget {
  const AddMeal({super.key});

  @override
  State<AddMeal> createState() => _AddMealState();
}

class _AddMealState extends State<AddMeal> {
  TextEditingController mealNameController = TextEditingController();

  TextEditingController imageUrlController = TextEditingController();

  TextEditingController rateController = TextEditingController();

  TextEditingController descriptionController = TextEditingController();

  TextEditingController timeController = TextEditingController();
  final formkey = GlobalKey<FormState>();

  bool isLoading = false;
  DbHelper helper = DbHelper();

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
                  Text("Add Meal", style: AppStyles.subHeadlinesStyle),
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
                key: formkey,
                child: isLoading
                    ? SizedBox(
                        width: MediaQuery.of(context).size.width,
                        height: MediaQuery.of(context).size.height,
                        child: SizedBox(
                          width: 40.w,
                          height: 40.h,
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
                            hinttext: "Enter the meal name",
                            controller: mealNameController,
                            validator: (val) {
                              if (val!.isEmpty) {
                                return "please add name for Meal";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 12.h),

                          Text(
                            "Image URL",
                            style: AppStyles.mealNameStyle.copyWith(
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          TextfeildWidget(
                            inputType: TextInputType.text,
                            hinttext: "Enter the Image URL",
                            controller: imageUrlController,
                            validator: (val) {
                              if (val!.isEmpty) {
                                return "please add Image URL for Meal";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            "Rate",
                            style: AppStyles.mealNameStyle.copyWith(
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          TextfeildWidget(
                            inputType: TextInputType.number,
                            hinttext: "Enter the rate",
                            controller: rateController,
                            validator: (val) {
                              if (val!.isEmpty) {
                                return "please add rate for Meal";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            "Time",
                            style: AppStyles.mealNameStyle.copyWith(
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          TextfeildWidget(
                            inputType: TextInputType.text,
                            hinttext: "Enter the time",
                            controller: timeController,
                            validator: (val) {
                              if (val!.isEmpty) {
                                return "please add Time for Meal";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 12.h),
                          Text(
                            "Description",
                            style: AppStyles.mealNameStyle.copyWith(
                              fontSize: 14.sp,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          TextfeildWidget(
                            inputType: TextInputType.text,
                            hinttext: "Enter the description",
                            controller: descriptionController,
                            maxLines: 4,
                            validator: (val) {
                              if (val!.isEmpty) {
                                return "please add description for Meal";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 30.h),
                          Align(
                            alignment: Alignment.center,
                            child: RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: "Update",
                                    style: AppStyles.descriptionStyle.copyWith(
                                      decoration: TextDecoration.underline,
                                      fontSize: 15.sp,
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        GoRouter.of(
                                          context,
                                        ).pushNamed(AppRoutes.updateMealPage);
                                      },
                                  ),
                                  TextSpan(
                                    text: " Or ",
                                    style: AppStyles.descriptionStyle.copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  TextSpan(
                                    text: "Delete",
                                    style: AppStyles.descriptionStyle.copyWith(
                                      decoration: TextDecoration.underline,
                                      fontSize: 15.sp,
                                    ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        GoRouter.of(
                                          context,
                                        ).pushNamed(AppRoutes.deleteMealPage);
                                      },
                                  ),
                                  TextSpan(
                                    text: " meals?",
                                    style: AppStyles.descriptionStyle.copyWith(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 30.h),
                          PrimaryButtons(
                            title: "Save",
                            onPress: () {
                              if (formkey.currentState!.validate()) {
                                isLoading = true;
                                setState(() {});
                                Meal meal = Meal(
                                  mealName: mealNameController.text,
                                  photoLocation: imageUrlController.text,
                                  rate: rateController.text,
                                  time: timeController.text,
                                  description: descriptionController.text,
                                );

                                mealNameController.text = "";
                                imageUrlController.text = "";
                                rateController.text = "";
                                timeController.text = "";
                                descriptionController.text = "";

                                helper.insertmeal(meal).then((onValue) {
                                  GoRouter.of(
                                    context,
                                  ).pushReplacementNamed(AppRoutes.home);
                                });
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
