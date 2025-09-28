import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:meals_app/Core/Screens/add_meal.dart';
import 'package:meals_app/Core/Screens/delete_meal.dart';
import 'package:meals_app/Core/Screens/home_screen.dart';
import 'package:meals_app/Core/Screens/meal_details.dart';
import 'package:meals_app/Core/Screens/onboarding_screen.dart';
import 'package:meals_app/Core/Screens/update_meal.dart';
import 'package:meals_app/Database/DB/Models/meal_model.dart';
import 'package:meals_app/Routing/app_routes.dart';

class RouterGenerator {
  static GoRouter mainRouter = GoRouter(
    initialLocation: AppRoutes.onboarding,
    errorBuilder: (context, state) => Scaffold(body: Text("No Screen Found")),
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        name: AppRoutes.onboarding,
        builder: (context, state) => OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        name: AppRoutes.home,
        builder: (context, state) => HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.addMealPage,
        name: AppRoutes.addMealPage,
        builder: (context, state) => AddMeal(),
      ),
      GoRoute(
        path: AppRoutes.updateMealPage,
        name: AppRoutes.updateMealPage,
        builder: (context, state) => UpdateMeal(),
      ),
        GoRoute(
        path: AppRoutes.deleteMealPage,
        name: AppRoutes.deleteMealPage,
        builder: (context, state) => DeleteMeal(),
      ),

      GoRoute(
        path: AppRoutes.mealDetailsPage,
        name: AppRoutes.mealDetailsPage,
        builder: (context, state) {
          Meal meal = state.extra as Meal;
          return MealDetails(meal: meal,);
        },
      ),
    ],
  );
}
