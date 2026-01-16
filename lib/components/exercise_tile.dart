import 'package:flutter/material.dart';
import 'package:gym_log_refactor/models/workout.dart';
import 'package:gym_log_refactor/components/setdata_input_field.dart';
import 'package:gym_log_refactor/theme_data.dart';
import 'package:gym_log_refactor/components/confirm_dialog.dart';

class ExerciseTile extends StatefulWidget {
  const ExerciseTile(this.exercise, {super.key, required this.onDelete});

  final Exercise exercise;
  final VoidCallback onDelete;

  @override
  State<ExerciseTile> createState() => _ExerciseTileState();
}

class _ExerciseTileState extends State<ExerciseTile> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: ThemeColors.surfaceColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 16),

          childrenPadding: EdgeInsets.zero,
          backgroundColor: ThemeColors.surfaceColor,
          collapsedIconColor: Colors.white,
          iconColor: Colors.white,

          collapsedShape: RoundedRectangleBorder(side: BorderSide.none, borderRadius: BorderRadius.circular(16)),
          shape: RoundedRectangleBorder(side: BorderSide.none, borderRadius: BorderRadius.circular(16)),

          title: Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(widget.exercise.name, style: TextStyle(fontSize: 18, color: Colors.white)),
                        Expanded(child: Container()),
                      ],
                    ),
                    Row(
                      children: [
                        Text("${widget.exercise.sets.length} serie", style: TextStyle(color: Colors.white70)),
                      ],
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: Icon(Icons.delete), color: Colors.white, iconSize: 20,
                onPressed: () {
                  //Se ci sono delle serie chiede conferma di eliminazione
                  if (widget.exercise.sets.isNotEmpty) {
                    showDialog(
                      context: context,
                      builder: (context) => ConfirmDialog(
                        title: "Conferma Eliminazione", 
                        content: "Sei sicuro di voler eliminare questo giorno esercizio dalla scheda?",
                        confirmText: "Elimina",
                        onConfirm: widget.onDelete
                      )
                    );
                  } 
                  else {
                    widget.onDelete();
                  }
                }
              ),
            ],
          ),

          leading: Icon(Icons.menu, color: Colors.white),
          children: [
            Divider(color: ThemeColors.expandedTileBackground, height: 1, thickness: 2),

            Form(
              //key: _formKey,
              child: Container(
                child: widget.exercise.sets.isNotEmpty
                  ? ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: widget.exercise.sets.length,
                    itemBuilder: (context, index) {
                        return Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(width: 8),
                                  Text("${index + 1}"),
                                  SizedBox(width: 16),
              
                                  Expanded(
                                    child: SetDataInputField(
                                      initialValue: widget.exercise.sets[index].value.toString(),
                                      initialUnit: widget.exercise.sets[index].valueUnit,
                                      units: Units.valueUnits,
                                      onValueChanged: (value) => widget.exercise.sets[index].value = int.tryParse(value) ?? 0,
                                      onUnitChanged: (unit) => widget.exercise.sets[index].valueUnit = unit,
                                    )
                                  ),
              
                                  SizedBox(width: 8),
              
                                  Expanded(
                                    child: SetDataInputField(
                                      initialValue: widget.exercise.sets[index].weight != null ? widget.exercise.sets[index].weight.toString() : '',
                                      initialUnit: widget.exercise.sets[index].weightUnit,
                                      units: Units.weightUnits,
                                      onValueChanged: (value) => widget.exercise.sets[index].weight = double.tryParse(value),
                                      onUnitChanged: (unit) => widget.exercise.sets[index].weightUnit = unit,
                                    )
                                  ),
              
                                  SizedBox(width: 8),
              
                                  InkWell(
                                    borderRadius: BorderRadius.circular(100),
                                    onTap: () {
                                      setState(() {
                                        widget.exercise.sets.removeAt(index);
                                      });
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.all(8),
                                      child: Icon(Icons.delete, size: 20, color: Colors.white),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Divider(color: ThemeColors.expandedTileBackground, height: 1, thickness: 2),
                          ],
                        );
                    },
                  )
                  : Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Center(
                          child: Text(
                            "Nessuna serie aggiunta",
                            style: TextStyle(color: Colors.white70),
                          ),
                        ),
                      ),
                      Divider(color: ThemeColors.expandedTileBackground, height: 1, thickness: 2),
                    ],
                  ),
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    onPressed: () {
                      setState(() {
                        widget.exercise.sets.add(WorkoutSet(value: 0));
                      });
                    },
                    icon: Icon(Icons.add, size: 16, color: Colors.white),
                    label: Text("Aggiungi Serie", style: TextStyle(color: Colors.white)),
                  ),
                ),
                Expanded(
                  child: TextButton.icon(
                    onPressed: widget.exercise.sets.isNotEmpty 
                    ? () {
                      setState(() {
                        widget.exercise.sets.add(
                          WorkoutSet(
                            value:  widget.exercise.sets.isNotEmpty ? widget.exercise.sets.last.value  : 0,
                            weight: widget.exercise.sets.isNotEmpty ? widget.exercise.sets.last.weight : null,
                            valueUnit: widget.exercise.sets.isNotEmpty ? widget.exercise.sets.last.valueUnit : Units.defaultValueUnit,
                            weightUnit: widget.exercise.sets.isNotEmpty ? widget.exercise.sets.last.weightUnit : Units.defaultWeightUnit,
                          )
                        );
                      });
                    }
                    : null,

                    icon: Icon(
                      Icons.copy, 
                      size: 16, 
                      color: widget.exercise.sets.isNotEmpty ? Colors.white : Colors.white38
                    ),

                    label: Text(
                      "Duplica ultima", 
                      style: TextStyle(
                        color: widget.exercise.sets.isNotEmpty ? Colors.white : Colors.white38
                      )
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}