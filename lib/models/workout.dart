//import 'package:flutter/material.dart';

class Units {
  static const defaultValueUnit = "Rep";
  static const defaultWeightUnit = "Kg";

  static const List<String> valueUnits = [defaultValueUnit, "Sec", "Min"];
  static const List<String> weightUnits = [defaultWeightUnit, "g", "Lb"];
}

class WorkoutPlan {
  int? id;                //ID della scheda (opzionale usato per il DB)
  String name;            //Nome della scheda
  List<Workout> workouts; //Giorni di allenamento
  String? notes;          //Note aggiuntive (opzionale)

  WorkoutPlan({
    required this.name,
    required this.workouts,
    this.notes,
    this.id,
  });

  void addNewWorkoutDay() {
    workouts.add(Workout(name: "Giorno ${String.fromCharCode(64 + workouts.length + 1)}", exercises: []));
  }

  void removeWorkoutDay(int index) {
    workouts.removeAt(index);
  }

  @override
  String toString() {
    return 'WorkoutPlan{\nname: $name, \nworkouts: $workouts, \nnotes: $notes\n}';
  }
}

//Giorno di allenamento
class Workout {
  int? id;                  //ID del giorno (opzionale usato per il DB)
  String name;              //Nome del giorno
  List<Exercise> exercises; //Esercizi del giorno

  Workout({
    required this.name, 
    required this.exercises,
    this.id,
  });

  @override
  String toString() {
    return 'Workout{name: $name, exercises: $exercises}';
  }
}

//Singolo esercizio
class Exercise {
  String name;           //Nome dell'esercizio
  List<WorkoutSet> sets; //Set dell'esercizio
  int? id;               //ID dell'esercizio (opzionale usato per il DB)

  Exercise({
    required this.name, 
    required this.sets,
    this.id,
  });

  @override
  String toString() {
    return 'Exercise{name: $name, sets: $sets}';
  }
}

class WorkoutSet {
  int value;                                //Valore del set (numero di ripetizioni o secondi)
  double? weight;                           //Peso usato nel set (opzionale)
  String valueUnit = Units.valueUnits[0];   //Unità di misura delle ripetizioni ("Rep", "Sec", "Min")
  String weightUnit = Units.weightUnits[0]; //Unità di misura del peso ("Kg", "g", "Lb")

  WorkoutSet({
    required this.value, 
    this.weight,
    this.valueUnit = Units.defaultValueUnit,
    this.weightUnit = Units.defaultWeightUnit,
  });

  @override
  String toString() {
    return 'WorkoutSet{value: $value, weight: $weight, valueUnit: $valueUnit, weightUnit: $weightUnit}';
  }
}