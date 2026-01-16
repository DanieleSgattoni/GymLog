import 'package:flutter/material.dart';
import 'package:gym_log_refactor/theme_data.dart';

class InputField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;               //Suggerimento
  final String? labelText;             //Label opzionale
  final IconData? prefixIcon;          //Icona a sinistra
  final Widget? suffixIcon;            //Icona a destra
  final bool showClearButton;          //Mostra pulsante di cancellazione
  final Function(String)? onSubmitted; //Callback per invio
  final Function(String)? onChanged;   //Callback per cambiamento testo
  final VoidCallback? onClear;         //Callback per cancellazione testo
  final TextInputType? keyboardType;   //Tipo di tastiera
  final bool obscureText;              //Nascondi testo (password)
  final int? maxLines;                 //Numero massimo di righe
  final int? maxLength;                //Lunghezza massima del testo
  final bool enabled;                  //Se il campo è abilitato   
  final EdgeInsetsGeometry? padding; //Padding interno

  final String? Function(String?)? validator; //Validatore

  const InputField({
    super.key,
    required this.controller,
    this.hintText = '',
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.showClearButton = true,
    this.onSubmitted,
    this.onChanged,
    this.onClear,
    this.keyboardType,
    this.obscureText = false,
    this.maxLines = 1,
    this.maxLength,
    this.enabled = true,
    this.validator,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
  });

  @override
  State<InputField> createState() => _InputFieldState();
}


class _InputFieldState extends State<InputField> {
  BorderRadius get _borderRadius => BorderRadius.all(Radius.circular(15));
  late FocusNode _focusNode;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: _borderRadius,
        border: Border(bottom: BorderSide(color: Color(0xFF42434C), width: 2)),
      ),
      child: TextFormField(
        controller: widget.controller,
        enabled: widget.enabled,
        obscureText: widget.obscureText,
        keyboardType: widget.keyboardType,
        minLines: 1,
        maxLines: widget.maxLines,
        maxLength: widget.maxLength,
        validator: widget.validator,
        decoration: InputDecoration(
          hintText: widget.hintText,
          labelText: widget.labelText,
          
          labelStyle: TextStyle(
            height: 1.2, // mantieni la posizione normale
          ),

          // Label floating → lo alzi
          floatingLabelStyle: TextStyle(
            height: 0.1, // più piccolo = più in alto
          ),


          //Icona a sinistra
          prefixIcon: widget.prefixIcon != null
            ? Icon(widget.prefixIcon, color: Colors.grey[600])
            : null,
          
          //Suffisso personalizzato o pulsante X (e icona done per multilinea)
          suffixIcon: widget.suffixIcon ??
            (widget.showClearButton
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.controller.text.isNotEmpty)
                      IconButton(
                        icon: const Icon(Icons.clear, color: Colors.grey),
                        onPressed: () {
                          setState(() {
                            widget.controller.clear();
                          });
                          widget.onClear?.call();
                        },
                      ),
                    if (widget.maxLines != 1 && _focusNode.hasFocus)
                      IconButton(
                        icon: const Icon(Icons.done, color: Colors.grey),
                        onPressed: () {
                          //Chiude la tastiera e invia il valore se presente il callback
                          FocusScope.of(context).unfocus();
                          widget.onSubmitted?.call(widget.controller.text);
                        },
                      ),
                  ],
                )
              : null
            ),
          
          //Bordi arrotondati
          border: OutlineInputBorder(
            borderRadius: _borderRadius,
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: _borderRadius,
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: _borderRadius,
            borderSide: BorderSide.none,
          ),
          errorBorder: OutlineInputBorder( //Bordo rosso per errori
            borderRadius: _borderRadius,
            borderSide: const BorderSide(color: Colors.red, width: 1),
          ),
          focusedErrorBorder: OutlineInputBorder( //Bordo rosso per errori quando in focus
            borderRadius: _borderRadius,
            borderSide: const BorderSide(color: Colors.red, width: 2),
          ),
          
          //Sfondo
          filled: true,
          fillColor: ThemeColors.inputFieldBackground,
          
          //Padding interno
          contentPadding: widget.padding, 
        ),
        
        onFieldSubmitted: widget.onSubmitted,
        focusNode: _focusNode,
        
        onChanged: (value) {
          setState(() {}); //Aggiorna per mostrare/nascondere pulsante X
          widget.onChanged?.call(value);
        },
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focusNode.removeListener(() {});
    _focusNode.dispose();
    super.dispose();
  }
}