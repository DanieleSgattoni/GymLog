import 'package:flutter/material.dart';
import 'package:gym_log_refactor/components/input_field.dart';
import 'package:gym_log_refactor/components/snackbar.dart';
import 'package:gym_log_refactor/components/workout_day_tile.dart';
import 'package:gym_log_refactor/components/confirm_dialog.dart';
import 'package:gym_log_refactor/data/db.dart';
import 'package:gym_log_refactor/models/workout.dart';

class CreateWorkoutPlan extends StatefulWidget {
  const CreateWorkoutPlan({
    super.key,
    this.workoutPlan ,
  });

  final WorkoutPlan? workoutPlan;

  @override
  State<CreateWorkoutPlan> createState() => _CreateWorkoutPlanState();
}

class _CreateWorkoutPlanState extends State<CreateWorkoutPlan> {

  late WorkoutPlan workoutPlan;

  //Controller nome e note scheda
  final TextEditingController _workoutPlanNameController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  //final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    workoutPlan = widget.workoutPlan ?? WorkoutPlan(name: "Scheda del ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}", workouts: []);
    _workoutPlanNameController.text = workoutPlan.name;
    _notesController.text = workoutPlan.notes ?? "";
  }

  void _saveWorkoutPlan() {
    if (_workoutPlanNameController.text.isEmpty) {
      CustomSnackBar.error(context, "Il nome della scheda non può essere vuoto.");
      return;
    }
    if (workoutPlan.workouts.isEmpty) {
      CustomSnackBar.error(context, "La scheda non può essere vuota");
      return;
    }

    //Salva i dati nella scheda
    workoutPlan.name = _workoutPlanNameController.text;
    workoutPlan.notes = _notesController.text.isNotEmpty ? _notesController.text : null;

    DatabaseHelper().saveWorkoutPlan(workoutPlan);

    Navigator.of(context).pop(workoutPlan);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        final bool isModified = _workoutPlanNameController.text != workoutPlan.name ||
            _notesController.text != (workoutPlan.notes ?? "") ||
            workoutPlan.workouts.isNotEmpty;

        if (!isModified) return true;

        final bool? shouldExit = await showDialog<bool>(
          context: context,
          builder: (context) => ConfirmDialog(
            title: "Modifiche non salvate",
            content: "Vuoi uscire senza salvare la scheda? Le modifiche andranno perse.",
            confirmText: "Esci",
            onConfirm: () {},
          ),
        );

        return shouldExit == true;
      },

      child: Scaffold(
        appBar: AppBar(
          title: const Text("Crea nuova"),
          actions: [
            TextButton(
              onPressed: _saveWorkoutPlan,
              child: const Text("SALVA"))
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.info, size: 24),
                            SizedBox(width: 8),
                            Text("Dettagli Scheda", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          ],
                        ),
          
                        SizedBox(height: 16),
          
                        InputField(
                          controller: _workoutPlanNameController,
                          labelText: "Nome scheda",
                        ),
                                            
                        SizedBox(height: 16),
          
                        InputField(
                          controller: _notesController,
                          labelText: "Note",
                          maxLines: 4,
                        ),
                      ],
                    ),
                  ),
                ),
          
                ListView.builder(
                  itemCount: workoutPlan.workouts.length,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
      
                  itemBuilder: (context, index) {
                    final workout = workoutPlan.workouts[index];
                    return WorkoutDayTile(
                      workoutPlan: workout,
                      onRemove: () {
                        setState(() {
                          workoutPlan.workouts.removeAt(index);
                        });
                      },
                      onNameChanged: (newName) {
                        setState(() {
                          workout.name = newName;
                        });
                      },
                    );
                  },
                ),
      
                ElevatedButton.icon(
                  onPressed: () {workoutPlan.addNewWorkoutDay(); setState(() {});},
                  icon: Icon(Icons.add),
                  label: Text("Aggiungi Giorno"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}