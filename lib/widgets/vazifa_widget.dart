import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mock_project/mock/mock_data.dart';
import 'package:mock_project/widgets/edit_task_widget.dart';

class VazifaWidget extends StatefulWidget {
  const new({
    super.key,
    required this.haqida,
    required this.nomi,
    required this.index,
    required this.tugadi,
    required this.onChanged,
    required this.tahrirlash,
  });

  final int index;
  final String nomi;
  final String haqida;
  final bool tugadi;
  final void Function(bool? value)? onChanged;
  final void Function(String nomi, String mazmuni) tahrirlash;

  @override
  State<VazifaWidget> createState() => _VazifaWidgetState();
}

class _VazifaWidgetState extends State<VazifaWidget> {
  final TextEditingController taskNameController = TextEditingController();
  final TextEditingController mazmuniController = TextEditingController();

  @override
  void initState() {
    super.initState();
    taskNameController.text = widget.nomi;
    mazmuniController.text = widget.haqida;
  }

  @override
  void dispose() {
    taskNameController.dispose();
    mazmuniController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 20),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => EditTaskWidget(
                    taskNameController: taskNameController,
                    mazmuniController: mazmuniController,
                    tahrirlash: () {
                      widget.tahrirlash(taskNameController.text, mazmuniController.text);
                    },
                  ),
                );
              },
              icon: Icon(Icons.edit),
            ),
            Checkbox(
              value: widget.tugadi,
              onChanged: widget.tugadi == true ? null : widget.onChanged,
            ),
          ],
        ),
        title: Text(
          widget.nomi,
          style: GoogleFonts.gabarito(
            decoration: widget.tugadi == true
                ? TextDecoration.lineThrough
                : null,
            fontSize: 20,
            decorationThickness: 3,
            fontWeight: FontWeight.w500,
          ),
        ),

        subtitle: Text(
          widget.haqida,
          style: GoogleFonts.gabarito(
            fontSize: 16,
            decorationThickness: 3,
            decoration: widget.tugadi == true
                ? TextDecoration.lineThrough
                : null,
          ),
        ),
      ),
    );
  }
}
