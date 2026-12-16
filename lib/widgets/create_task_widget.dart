
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class CreateTaskWidget extends StatelessWidget {
  const new({
    super.key,
    required this.taskNameController,
    required this.mazmuniController,
    required this.qoshish,
  });

  final TextEditingController taskNameController;
  final TextEditingController mazmuniController;
  final VoidCallback qoshish;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      surfaceTintColor: Colors.orange,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.black),
        borderRadius: BorderRadiusGeometry.circular(10),
      ),
      title: Text(
        'New task',
        style: GoogleFonts.montserrat(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: SizedBox(
        width: 400,
        child: Column(
          spacing: 20,
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: taskNameController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.task),
                hintText: 'working...',
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: -10,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
            TextField(
              controller: mazmuniController,
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.task),
                hintText: 'jobs to do...',
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: -10,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        FilledButton(
          onPressed: qoshish,
          style: FilledButton.styleFrom(fixedSize: Size(200, 30)),
          child: Text(
            'Save',
            style: GoogleFonts.montserrat(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}

