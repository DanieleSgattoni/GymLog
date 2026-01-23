import 'package:flutter/material.dart';
import 'package:gym_log_refactor/screens/add_exercise_to_db.dart';
import 'package:gym_log_refactor/screens/home.dart';
import 'package:gym_log_refactor/screens/create_workout_plan.dart';

class RouteGenerator {
  static Route<dynamic>generateRoute(RouteSettings settings) {

    switch (settings.name) {
      //Va alla pagina per creare una nova scheda
      case "create_workout_plan":
        return MaterialPageRoute(
          builder: (context) => CreateWorkoutPlan()
        );

      case "add_exercise_to_db":
        return MaterialPageRoute(
          builder: (context) => AddExerciseToDbScreen()
        );

      default:
        return MaterialPageRoute(builder: (context) => HomePage());
    }
  }
}