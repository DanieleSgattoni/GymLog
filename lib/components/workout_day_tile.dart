import 'package:flutter/material.dart';
import 'package:gym_log_refactor/components/confirm_dialog.dart';
import 'package:gym_log_refactor/components/input_field.dart';
import 'package:gym_log_refactor/theme_data.dart';
import 'package:gym_log_refactor/models/workout.dart';
import 'package:gym_log_refactor/components/exercise_tile.dart';
import 'package:gym_log_refactor/components/exercise_definition_tile.dart';
import 'package:gym_log_refactor/data/db.dart';
import 'package:gym_log_refactor/models/definition.dart';

class WorkoutDayTile extends StatefulWidget {
  const WorkoutDayTile({
    super.key, 
    required this.workoutPlan,
    required this.onRemove,
    required this.onNameChanged
  });

  final Workout workoutPlan;
  final VoidCallback onRemove;
  final Function(String) onNameChanged;

  @override
  State<WorkoutDayTile> createState() => _WorkoutDayTileState();
}

class _WorkoutDayTileState extends State<WorkoutDayTile> {
  
  bool _expanded = false;
  bool _isEditingName = false;
  bool _isModalFullScreen = false;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();

  List<String> muscleGroups = [];
  List<String> selectedMuscleGroups = [];

  List<ExerciseDefinition> allExercises = [];
  List<ExerciseDefinition> filteredExercises = [];

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.workoutPlan.name;
    _loadData();
  }

  Future<void> _loadData() async {
    //Lista gruppi muscolari dal database
    muscleGroups = await DatabaseHelper().getMuscleGroups();
    allExercises = await DatabaseHelper().getAllExercises();
  }

  //Filtra gli esercizi
  Future<void> _filterExercises(StateSetter setModalState, {String? searchQuery}) async {
    //Se non è stato selezionato nessun gruppo muscolare mostra tutti gli esercizi
    if (selectedMuscleGroups.isEmpty) {
      filteredExercises = allExercises;
    } 
    //Altrimenti filtra gli esercizi in base ai gruppi muscolari selezionati
    else {
      filteredExercises = allExercises.where((exercise) {
        return selectedMuscleGroups.every((group) => exercise.muscleGroups.contains(group));
      }).toList();
    }

    //Filtra in base alla query di ricerca
    if (searchQuery != null && searchQuery.isNotEmpty) {
      filteredExercises = filteredExercises.where((exercise) {
        return exercise.name.toLowerCase().contains(searchQuery.toLowerCase());
      }).toList();
    }

    setModalState(() {});
  }

  //Modal per selezionare esercizio da aggiungere
  Future<void> _showExerciseSelectionModal() async {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
      ), 
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            _filterExercises(setModalState, searchQuery: _searchController.text);
            return Container(
              decoration: BoxDecoration(
                color: ThemeColors.backgroundColor,
                borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
              ),
              height: _isModalFullScreen 
                ? MediaQuery.of(context).size.height
                : MediaQuery.of(context).size.height * 0.7, //Se non è a tutto schermo sheet più basso
          
              padding: EdgeInsets.only(
                left: 8,
                right: 16,
                top: _isModalFullScreen ? MediaQuery.of(context).padding.top + 40 : 16,
                bottom: 16
              ),
            
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        //Titolo del modal
                        Text(
                          "Seleziona un esercizio",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white
                          ),
                        ),
                                
                        //Icona per impostare visualizzazione a tutto schermo
                        IconButton(
                          icon: Icon(
                            _isModalFullScreen ? Icons.keyboard_arrow_down_rounded : Icons.keyboard_arrow_up_rounded,
                            color: Colors.white,
                          ),
                                
                          //Cambia lo stato del fullscreen
                          onPressed: () {
                            setModalState(() {
                              _isModalFullScreen = !_isModalFullScreen;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                
                  SizedBox(height: 16),
            
                  //Ricerca esercizio
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: InputField(
                      controller: _searchController, 
                      hintText: "Cerca esercizio",
                      prefixIcon: Icons.search,
                      onChanged: (value) => _filterExercises(setModalState, searchQuery: value),
                    ),
                  ),

                  SizedBox(height: 16),

                  //Elenco gruppi muscolari
                  SizedBox(
                    height: 40,
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: (){
                            setModalState(() {
                              selectedMuscleGroups.clear();
                            });
                          }, 
                          icon: selectedMuscleGroups.isEmpty 
                          ? Icon(Icons.filter_list, color: Colors.white)
                          : Icon(Icons.filter_list_off, color: Colors.white),
                        ),

                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: ListView.builder(
                              shrinkWrap: true,
                              clipBehavior: Clip.hardEdge,
                              scrollDirection: Axis.horizontal,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: muscleGroups.length,
                              itemBuilder: (context, index) {
                                final group = muscleGroups[index];
                                return Padding(
                                  padding: index != muscleGroups.length - 1 ? EdgeInsets.only(right: 8) : EdgeInsets.zero,
                                  child: ChoiceChip(
                                    label:  Text(group),
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          
                                    selected: selectedMuscleGroups.contains(group),
                          
                                    onSelected: (value) => setModalState(() {
                                      if (value) {
                                        selectedMuscleGroups.add(group);
                                      } 
                                      else {
                                        selectedMuscleGroups.remove(group);
                                      }
                                      _filterExercises(setModalState);
                                    }),
                                    
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 16),

                  //Elenco esercizi filtrati
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: ListView.builder(
                        itemCount: filteredExercises.isEmpty 
                        ? 1 //Mostra messaggio se non ci sono esercizi
                        : filteredExercises.length,

                        itemBuilder: (context, index) {
                          if (filteredExercises.isEmpty) {
                            return Center(
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  children: [
                                    Text(
                                      "Nessun esercizio trovato",
                                      style: TextStyle(color: Colors.white70),
                                    ),
                                    TextButton.icon(
                                      //Apre la schermata per aggiungere un nuovo esercizio e ricarica la lista al ritorno
                                      onPressed: () async => 
                                        await Navigator.of(context).pushNamed('add_exercise_to_db')
                                        .then(
                                          (_) async {
                                            await _loadData();
                                            _filterExercises(setModalState, searchQuery: _searchController.text);
                                          } 
                                        ), 
                                      icon: Icon(Icons.add), 
                                      label: Text("Aggiungi nuovo esercizio")
                                    )
                                  ],
                                ),
                              ),
                            );
                          }

                          final exercise = filteredExercises[index];
                          return ExerciseDefinitionTile( 
                            exercise: exercise,
                            onTap: () {
                              widget.workoutPlan.exercises.add(
                                Exercise(
                                  id: exercise.id,
                                  name: exercise.name,
                                  sets: [],
                                )
                              );
                              Navigator.of(context).pop();
                              setState(() {});
                            },
                          );
                        },
                      ),
                    ),
                  )
                ],
              ), 
            );
          }
        );
      }
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        title: _isEditingName 
          ? TextField(
              controller: _nameController,
              autofocus: true,
              decoration: InputDecoration(
                isDense: true,
                border: OutlineInputBorder(borderSide: BorderSide.none),
                enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(borderSide: BorderSide.none),
                contentPadding: EdgeInsets.symmetric(horizontal: -4),
              ),
              onSubmitted: (value) {
                widget.onNameChanged(value);
                setState(() {
                  _isEditingName = false;
                });
              },
            )
          : Text(widget.workoutPlan.name),

        leading: _expanded
          ? Icon(Icons.keyboard_arrow_up_outlined)
          : Icon(Icons.keyboard_arrow_down_outlined),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: _isEditingName 
                ? Icon(Icons.check, size: 20, color: Colors.white) 
                : Icon(Icons.edit, size: 20, color: Colors.white),

              onPressed: () {
                _isEditingName = !_isEditingName;
                if (_isEditingName) {
                  _nameController.text = widget.workoutPlan.name;
                }
                widget.onNameChanged(_nameController.text);
                setState(() {});
              }
            ),

            IconButton(
              icon: Icon(Icons.delete, size: 20, color: Colors.white), 
              onPressed: () {
                //Chiede conferma di eliminazione se ci sono esercizi nel giorno di allenamento
                if (widget.workoutPlan.exercises.isNotEmpty) {
                  showDialog(
                  context: context,
                    builder: (context) => ConfirmDialog(
                      title: "Conferma Eliminazione", 
                      content: "Sei sicuro di voler eliminare questo giorno di allenamento?",
                      confirmText: "Elimina",
                      onConfirm: widget.onRemove
                    )
                  );
                } else {
                  widget.onRemove();
                }
              }
            ),
          ],
        ),

        tilePadding: EdgeInsets.symmetric(horizontal: 16),

        collapsedShape: RoundedRectangleBorder(side: BorderSide.none),
        shape: RoundedRectangleBorder(side: BorderSide.none),

        onExpansionChanged: (value) => setState(() {_expanded = value;}),

        children: [
          Container(
            color: ThemeColors.expandedTileBackground,
            child: Column(
              children: [
                ReorderableListView.builder(
                  onReorder: (oldIndex, newIndex) => setState(() {
                    if (newIndex > oldIndex) {
                      newIndex -= 1;
                    }
                    final item = widget.workoutPlan.exercises.removeAt(oldIndex);
                    widget.workoutPlan.exercises.insert(newIndex, item);
                  }),
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: widget.workoutPlan.exercises.length,
                  itemBuilder: (context, index) {
                    final exercise = widget.workoutPlan.exercises[index];
                    return ExerciseTile(
                      exercise,                   //Oggetto esercizio
                      key: ObjectKey(exercise),   //Chiave unica basata sull'identità dell'oggetto
                      onDelete: () {
                        setState(() {
                          widget.workoutPlan.exercises.removeAt(index);
                        });
                      },
                    );
                  },
                ),
                TextButton.icon(
                  onPressed: _showExerciseSelectionModal, 
                  icon: Icon(Icons.add),
                  label: Text("Aggiungi Esercizio")
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}