import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:meals_app/Core/Screens/onboarding_screen.dart';

import 'package:meals_app/Database/SharedPrefrance/onboarding_services.dart';
import 'package:meals_app/Routing/router_generator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await OnboardingServices.initSharedPrefrenceStorage();
  await ScreenUtil.ensureScreenSize();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          routerConfig: RouterGenerator.mainRouter,
        );
      },
      child: OnboardingScreen(),
    );
  }
}
