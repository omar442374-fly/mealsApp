import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:meals_app/Core/Styles/app_assets.dart';
import 'package:meals_app/Core/Styles/app_colors.dart';
import 'package:meals_app/Core/Styles/app_styles.dart';
import 'package:meals_app/Database/SharedPrefrance/onboarding_services.dart';
import 'package:meals_app/Routing/app_routes.dart';

class Carouselsliderwidget extends StatefulWidget {
  const Carouselsliderwidget({super.key});

  @override
  State<Carouselsliderwidget> createState() => _CarouselsliderwidgetState();
}

class _CarouselsliderwidgetState extends State<Carouselsliderwidget> {
  late CarouselSliderController carouselController;
  double currentpage = 0;
  bool isThrPage = false;

  @override
  void initState() {
    bool isFirstTime = OnboardingServices.isFristTime();
    OnboardingServices.setFristTime();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (isFirstTime == false) {
        GoRouter.of(context).pushReplacementNamed(AppRoutes.home);
      }
    });
    carouselController = CarouselSliderController();
    super.initState();
  }

  List<Widget> texts = [
    Column(
      children: [
        Text(
          "Save Your Meals Ingredient",
          style: AppStyles.onBoardingStyle,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 16.h),
        Text(
          "Add Your Meals and its Ingredients and we will save it for you",
          style: AppStyles.onBoardingsubStyle,
          textAlign: TextAlign.center,
        ),
      ],
    ),
    Column(
      children: [
        Text(
          "Use Our App The Best Choice",
          style: AppStyles.onBoardingStyle,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 16.h),
        Text(
          "the best choice for your kitchen do not hesitate",
          style: AppStyles.onBoardingsubStyle,
          textAlign: TextAlign.center,
        ),
      ],
    ),
    Column(
      children: [
        Text(
          " Our App Your Ultimate Choice",
          style: AppStyles.onBoardingStyle,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 16.h),
        Text(
          "All the best restaurants and their top menus are ready for you",
          style: AppStyles.onBoardingsubStyle,
          textAlign: TextAlign.center,
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(right: 30.w, top: 32.h, left: 29.w),
          child: CarouselSlider(
            carouselController: carouselController,
            options: CarouselOptions(
              onPageChanged: (index, reason) {
                setState(() {
                  currentpage = index.toDouble();
                  isThrPage = (index == texts.length - 1);
                });
              },
              height: 220.h,
              padEnds: false,
              enableInfiniteScroll: false,
              viewportFraction: 1,
            ),
            items: texts.map((i) {
              return Builder(
                builder: (BuildContext context) {
                  return Container(
                    width: MediaQuery.of(context).size.width,
                    margin: EdgeInsets.symmetric(horizontal: 5.0),
                    decoration: BoxDecoration(color: Colors.transparent),
                    child: i,
                  );
                },
              );
            }).toList(),
          ),
        ),
        DotsIndicator(
          onTap: (position) {
            carouselController.animateToPage(position);
            currentpage = position.toDouble();

            setState(() {});
          },
          dotsCount: texts.length,
          position: currentpage,
          decorator: DotsDecorator(
            size: Size(24.w, 6.h),
            activeColor: AppColors.backgroundColor,
            color: Color(0xffC2C2C2),
            activeSize: Size(24.w, 6.h),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100.r),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100.r),
            ),
          ),
        ),
        Spacer(),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: !isThrPage
              ? Row(
                  children: [
                    InkWell(
                      onTap: () =>
                          GoRouter.of(context).pushNamed(AppRoutes.home),
                      child: Text(
                        "Skip",
                        style: AppStyles.onBoardingStyle.copyWith(
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                    SizedBox(width: 184.w),
                    InkWell(
                      onTap: () {
                        if (currentpage < 2) {
                          setState(() {
                            currentpage++;
                            carouselController.animateToPage(
                              currentpage.toInt(),
                            );
                          });
                        } else {
                          GoRouter.of(context).pushNamed(AppRoutes.home);
                          currentpage = 2;
                        }
                      },

                      child: Text(
                        "Next",
                        style: AppStyles.onBoardingStyle.copyWith(
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ],
                )
              : InkWell(
                  onTap: () {
                    GoRouter.of(context).pushNamed(AppRoutes.home);
                  },
                  child: SvgPicture.asset(
                    AppAssets.arrow,
                    width: 62,
                    height: 62,
                  ),
                ),
        ),
        SizedBox(height: 32.h),
      ],
    );
  }
}
