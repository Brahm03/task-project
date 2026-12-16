import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mock_project/widgets/create_task_widget.dart';

class CustomActionButton extends StatelessWidget {
  const new({
    super.key,
    required this.qoshish,
    required this.ochirishHammasni,
    required this.taskNameController,
    required this.mazmuniController,
    required this.tabController,
  });

  final TextEditingController taskNameController;
  final TextEditingController mazmuniController;
  final TabController tabController;
  final VoidCallback qoshish;
  final VoidCallback ochirishHammasni;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        IconButton.filled(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => CreateTaskWidget(taskNameController: taskNameController, mazmuniController: mazmuniController, qoshish: qoshish),
            );
          },
          icon: Icon(Icons.add),
        ),
        FilledButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => CupertinoAlertDialog(
                title: Text('Confirm to remove all done todos'),
                content: Text('👨🏻‍💻'),
                actions: [
                  CupertinoActionSheetAction(
                    onPressed: ochirishHammasni,
                    child: Text('Yes'),
                  ),
                  CupertinoActionSheetAction(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text('No'),
                  ),
                ],
              ),
            );
          },
          child: Text('Clear all done todos'),
        ),
      ],
    );
  }
}

