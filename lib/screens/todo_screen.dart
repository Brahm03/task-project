import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mock_project/consts/colors/app_colors.dart';
import 'package:mock_project/mock/mock_data.dart';
import 'package:mock_project/widgets/vazifa_widget.dart';
import 'package:toastification/toastification.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

class TodoScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  final TextEditingController taskNameController = TextEditingController();
  final TextEditingController mazmuniController = TextEditingController();

  int hozirgiIndex = 0;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  void tugatish(int index) {
    vazifalar[index].tugadi = true;
    setState(() {});
  }

  void clearDones() {
    vazifalar.removeWhere((vazifa) => vazifa.tugadi == true);
    setState(() {});
  }

  void qoshish(String nomi, String mazmuni) {
    vazifalar.add(Vazifa(nomi: nomi, haqida: mazmuni));
    taskNameController.clear();
    mazmuniController.clear();
    setState(() {});
  }

  bool tugatganlarBoshmi() {
    List tugaganlar = vazifalar.map((vazifa) => vazifa.tugadi == true).toList();
    return tugaganlar.isEmpty;
  }

  @override
  void dispose() {
    taskNameController.dispose();
    mazmuniController.dispose();
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          IconButton.filled(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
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
                      onPressed: () {
                        qoshish(
                          taskNameController.text,
                          mazmuniController.text,
                        );

                        Navigator.pop(context);
                        tabController.animateTo(0);
                        tabController.animateTo(1);
                        setState(() {});
                      },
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
                ),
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
                      onPressed: () {
                        clearDones();
                        Navigator.pop(context);
                      },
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
      ),
      appBar: AppBar(
        scrolledUnderElevation: 0,
        actions: [
          CupertinoSwitch(
            thumbIcon: WidgetStatePropertyAll(
              Icon(
                AdaptiveTheme.of(context).brightness == Brightness.dark
                    ? Icons.sunny
                    : Icons.dark_mode,
              ),
            ),
            activeTrackColor: AppColors.primary,
            value: AdaptiveTheme.of(context).brightness == Brightness.dark,
            onChanged: (value) {
              if (value == false) {
                AdaptiveTheme.of(context).setLight();
              } else {
                AdaptiveTheme.of(context).setDark();
              }
              setState(() {});
            },
          ),
        ],
        title: Text(
          'Todo',
          style: GoogleFonts.gabarito(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            TabBar(
              onTap: (value) {
                hozirgiIndex = value;
                setState(() {});
              },
              dividerColor: Colors.transparent,
              controller: tabController,
              tabs: [
                SizedBox(
                  height: 60,
                  child: Center(
                    child: Text(
                      'Done',
                      style: GoogleFonts.gabarito(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 60,
                  child: Center(
                    child: Text(
                      'In progress',
                      style: GoogleFonts.gabarito(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            ListView(
              physics: NeverScrollableScrollPhysics(),
              scrollDirection: Axis.vertical,
              shrinkWrap: true,
              children: List.generate(vazifalar.length, (index) {
                if (hozirgiIndex == 0 && vazifalar[index].tugadi == true) {
                  return Dismissible(
                    onDismissed: (direction) {
                      // ! ochirish logic shota
                      print('User ochirmoqchi boldi');
                    },
                    background: Container(
                      color: Colors.red,
                      padding: EdgeInsets.only(right: 20),
                      alignment: Alignment.centerRight,
                      child: Icon(CupertinoIcons.delete),
                    ),
                    key: ValueKey(index),
                    child: VazifaWidget(
                      onChanged: (value) {},
                      haqida: vazifalar[index].haqida,
                      nomi: vazifalar[index].nomi,
                      tugadi: vazifalar[index].tugadi,
                    ),
                  );
                } else if (hozirgiIndex == 1 &&
                    vazifalar[index].tugadi == false) {
                  return VazifaWidget(
                    onChanged: (value) {
                      tugatish(index);
                      toastification.show(
                        applyBlurEffect: false,
                        alignment: Alignment.bottomCenter,
                        style: ToastificationStyle.minimal,
                        type: ToastificationType.success,
                        title: Text(
                          '${vazifalar[index].nomi} bajarildi.',
                          style: GoogleFonts.gabarito(fontSize: 18),
                        ),
                      );
                    },
                    haqida: vazifalar[index].haqida,
                    nomi: vazifalar[index].nomi,
                    tugadi: vazifalar[index].tugadi,
                  );
                } else {
                  return SizedBox();
                }
              }),
            ),
            SizedBox(height: 80),
          ],
        ),
      ),
    );
  }
}
