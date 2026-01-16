import 'package:flutter/material.dart';
import 'package:gym_log_refactor/data/date_formatter.dart';

class LastWorkoutTile extends StatelessWidget {
  const LastWorkoutTile({
    required this.completedWorkouts, //Numero di allenamenti completati nella settimana
    required this.totalWorkouts,     //Numero totale di allenamenti programmati nella settimana
    required this.lastWorkoutName,   //Nome dell'ultimo allenamento
    required this.lastWorkoutDate,   //Data dell'ultimo allenamento
    super.key
    });

  final int completedWorkouts;
  final int totalWorkouts;
  final String lastWorkoutName;
  final DateTime lastWorkoutDate;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Questa settimana",
              style: const TextStyle(
                fontSize: 18,
                color: Colors.grey
              ),
            ),
      
            Row(
              children: [
                Text(
                  "$completedWorkouts / $totalWorkouts allenamenti",
                  style: const TextStyle(
                    fontSize: 20,
                    color: Colors.white
                  ),
                ),
                SizedBox(width: 8),
                Icon( 
                  Icons.fitness_center,
                  color: Colors.white,
                  size: 24,
                )
              ],
            ),
      
            Divider()
          ],
        ),
        subtitle: Text(
          "Ultimo: $lastWorkoutName • ${DateFormatter.timeAgo(lastWorkoutDate)}",
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 14,
          ),
        ),
        trailing: const Icon(Icons.view_week_rounded),
      ),
    );
  }
}