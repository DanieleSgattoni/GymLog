import 'package:flutter/material.dart';
import 'package:gym_log_refactor/components/last_workout_tile.dart';
import 'package:gym_log_refactor/data/chart.dart';
import 'package:gym_log_refactor/data/db.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Progressi"),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, "create_workout_plan");
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(100)),
        ),
        child: const Icon(Icons.add, size: 32),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            //Informazioni sull'ultimo allenamento effettuato
            LastWorkoutTile(
              completedWorkouts: 5,
              totalWorkouts: 10,
              lastWorkoutName: "Full Body Workout",
              lastWorkoutDate: DateTime(2025, 12, 26),
            ),

            SizedBox(height: 8),

            //Bottone per iniziare un nuovo allenamento
            FilledButton(
              onPressed: () => DatabaseHelper().printAllWorkoutPlans(), 
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.play_arrow, size: 30),
                  Text(
                    "Inizia Allenamento",
                    style: TextStyle(fontSize: 17),
                  ),
                ],
              )
            ),

            SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.skip_next, size: 32, color: Colors.white),
                          SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "Successivo",
                                  style: TextStyle(fontSize: 16, color: Colors.white),
                                ),
                                Text(
                                  "Full Body Workout",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 8),

                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.star, size: 32, color: Colors.amber),
                          SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "Preferito",
                                  style: TextStyle(fontSize: 16, color: Colors.white),
                                ),
                                Text(
                                  "Say Gex",
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(width: 8),
            Divider(),
            SizedBox(height: 8),

            Card(
              child: LineChartSample2(),
            ),

            SizedBox(height: 8),

            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: ListTile(
                  leading: Icon(Icons.local_fire_department, color: Colors.deepOrangeAccent, size: 36,),
                  title: Text("Nuovo record", style: TextStyle(fontSize: 16)),
                  subtitle: Text("Curl con bilanciere: 60kg", style: TextStyle(fontSize: 14, color: Colors.grey)),
                  trailing: Text("+ 5kg", style: TextStyle(fontSize: 18, color: Colors.greenAccent, fontWeight: FontWeight.bold)),
                  onTap: () {},
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}