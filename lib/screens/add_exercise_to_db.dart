import 'package:flutter/material.dart';
import 'package:gym_log_refactor/components/input_field.dart';
import 'package:gym_log_refactor/components/snackbar.dart';
import 'package:gym_log_refactor/data/db.dart';
import 'package:gym_log_refactor/theme_data.dart';

class AddExerciseToDbScreen extends StatefulWidget {
  const AddExerciseToDbScreen({super.key});

  @override
  State<AddExerciseToDbScreen> createState() => _AddExerciseToDbScreenState();
}

class _AddExerciseToDbScreenState extends State<AddExerciseToDbScreen> {
  final TextEditingController _nameController = TextEditingController();
  List<String> allMuscleGroups = [];
  List<String> selectedMuscleGroups = [];

  @override
  void initState() {
    super.initState();
    _loadMuscleGroups();
  }

  /// Carica i gruppi muscolari dal database
  Future<void> _loadMuscleGroups() async {
    allMuscleGroups = await DatabaseHelper().getMuscleGroups();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Nuovo esercizio'),
        actions: [
          IconButton(
            icon: Icon(Icons.check),
            onPressed: _saveExercise,
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(8), 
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
                          Text("Nome esercizio", style: TextStyle(fontSize: 20, color: Colors.white)),
                        ],
                      ),
            
                      SizedBox(height: 16),
            
                      InputField(
                        controller: _nameController,
                        labelText: "Inserisci il nome dell'esercizio",
                      ),
                    ],
                  ),
                ),
              ),
        
              SizedBox(height: 16),
        
              Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 16, right: 16, top: 16),
                      child: Text("Gruppi muscolari", style: TextStyle(fontSize: 20, color: Colors.white)),
                    ),
                    
                    SizedBox(height: 8),
                        
                    //Caricamento in attesa del db
                    if (allMuscleGroups.isEmpty)
                      Center(child: CircularProgressIndicator())
                    else
                      ...allMuscleGroups.map((group) => Column(
                        children: [
                          Divider(height: 1, color: ThemeColors.backgroundColor),
                          InkWell(
                            onTap: () {
                              setState(() {
                                if (selectedMuscleGroups.contains(group)) {
                                  selectedMuscleGroups.remove(group);
                                } else {
                                  selectedMuscleGroups.add(group);
                                }
                              });
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                children: [
                                  Checkbox(
                                    value: selectedMuscleGroups.contains(group),
                                    onChanged: (bool? value) {
                                      setState(() {
                                        if (value == true) {
                                          selectedMuscleGroups.add(group);
                                        } else {
                                          selectedMuscleGroups.remove(group);
                                        }
                                      });
                                    },
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  SizedBox(width: 8),
                                  Text(group),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ))
                  ],
                ),
              ),
            ]
          )
        ),
      ),
    );
  }

  void _saveExercise() async {
    if (_nameController.text.isEmpty) {
      CustomSnackBar.error(context, "Il nome dell'esercizio non può essere vuoto");
      return;
    }

    if (selectedMuscleGroups.isEmpty) {
      CustomSnackBar.error(context, "Seleziona almeno un gruppo muscolare");
      return;
    }

    //Salva l'esercizio nel database
    await DatabaseHelper().insertExercise(_nameController.text, selectedMuscleGroups);
    
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}