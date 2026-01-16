import 'package:flutter/material.dart';
import 'package:gym_log_refactor/theme_data.dart';

class SetDataInputField extends StatefulWidget {
  const SetDataInputField({
    required this.initialValue,
    required this.initialUnit,
    required this.units,
    required this.onValueChanged,
    required this.onUnitChanged,
    super.key,
  });

  final String initialValue;
  final String initialUnit;
  final List<String> units;
  final ValueChanged<String> onValueChanged;
  final ValueChanged<String> onUnitChanged;
  
  @override
  State<SetDataInputField> createState() => _SetDataInputFieldState();
}

class _SetDataInputFieldState extends State<SetDataInputField> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border(bottom: BorderSide(color: Color(0xFF42434C), width: 2)),
        color: ThemeColors.inputFieldBackground,
      ),
      child: Row(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: TextFormField(
                //Rimostra il valore quando si chiude e riapre la tile padre)
                initialValue: widget.initialValue,

                //Setta il valore quando cambia
                onChanged: widget.onValueChanged,

                //Stile dell'input
                decoration: InputDecoration(
                  filled: true,
                  fillColor: ThemeColors.surfaceColor,
                  isDense: true,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                ),
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
              ),
            ),
          ),

          SizedBox(width: 8),

          //Dropdown unità di misura
          DropdownButton(
            //Comprime il tasto del menu
            isDense: true,

            //Rimuove l'underline
            underline: SizedBox(),

            //Costruzione item
            items: widget.units.map((umi) {
                return DropdownMenuItem(
                  value: umi,
                  child: Text(umi),
                );
              }).toList(),

            value: _selected ?? widget.initialUnit,

            onChanged: (value) {
              setState(() {
                _selected = value;
                widget.onUnitChanged(value!);
              });
            },

            borderRadius: BorderRadius.circular(16),
            dropdownColor: ThemeColors.surfaceColor,
          ),

          SizedBox(width: 8)
        ],
      ),
    );
  }
}