import 'package:flutter/material.dart';

class Exercise {
  final String name;
  final String description;
  bool isCompleted;

  Exercise({
    required this.name,
    required this.description,
    this.isCompleted = false,
  });
}

class ExerciseProvider extends ChangeNotifier {
  final List<Exercise> _exercises = [
    Exercise(name: "Push Ups", description: "20 reps"),
    Exercise(name: "Squats", description: "15 reps"),
    Exercise(name: "Plank", description: "30 seconds"),
    Exercise(name: "Jumping Jacks", description: "25 reps"),
  ];

  List<Exercise> get exercises => _exercises;

  void toggleExercise(int index) {
    _exercises[index].isCompleted = !_exercises[index].isCompleted;
    notifyListeners();
  }

  int get completedCount =>
      _exercises.where((e) => e.isCompleted).length;
}