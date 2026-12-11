import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class VazifaWidget extends StatelessWidget {
  const new({
    super.key,
    required this.haqida,
    required this.nomi,
    required this.tugadi,
    required this.onChanged
  });

  final String nomi;
  final String haqida;
  final bool tugadi;
  final void Function(bool? value)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 20),
        trailing: Checkbox(
          value: tugadi,
          onChanged: tugadi == true
              ? null
              : onChanged,
        ),
        title: Text(
          nomi,
          style: GoogleFonts.gabarito(
            decoration: tugadi == true ? TextDecoration.lineThrough : null,
            fontSize: 20,
            decorationThickness: 3,
            fontWeight: FontWeight.w500,
          ),
        ),

        subtitle: Text(
          haqida,
          style: GoogleFonts.gabarito(
            fontSize: 16,
            decorationThickness: 3,
            decoration: tugadi == true ? TextDecoration.lineThrough : null,
          ),
        ),
      ),
    );
  }
}
