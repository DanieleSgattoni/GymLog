import 'package:flutter/material.dart';
import 'package:gym_log_refactor/theme_data.dart';
import 'package:gym_log_refactor/models/definition.dart';

class ExerciseDefinitionTile extends StatelessWidget {
  const ExerciseDefinitionTile({
    super.key,
    required this.exercise,
    required this.onTap,
  });

  final ExerciseDefinition exercise;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Material(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        clipBehavior: Clip.hardEdge,
        child: ListTile(
          tileColor: ThemeColors.inputFieldBackground,
          leading: CircleAvatar(
            backgroundColor: ThemeColors.primaryColor.withAlpha(64),
            child: Text(
              exercise.name.substring(0, 1).toUpperCase(),
              style: TextStyle(
                color: ThemeColors.primaryColor,
                fontSize: 20,
              ),
            ),
          ),

          title: Text(exercise.name),

          subtitle: Text(
            exercise.muscleGroups.join(", "), 
            style: TextStyle(color: Colors.white70),
          ),
          
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),

          onTap: onTap,

          trailing: Icon(
            Icons.add,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}