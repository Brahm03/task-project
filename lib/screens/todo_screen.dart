import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mock_project/consts/colors/app_colors.dart';
import 'package:mock_project/mock/mock_data.dart';
import 'package:mock_project/widgets/custom_action_button.dart';
import 'package:mock_project/widgets/custom_app_bar.dart';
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
      floatingActionButton: CustomActionButton(
        qoshish: () {
          qoshish(taskNameController.text, mazmuniController.text);
          Navigator.pop(context);
          tabController.animateTo(0);
          tabController.animateTo(1);
          setState(() {});
        },
        ochirishHammasni: () {
          clearDones();
          Navigator.pop(context);
        },
        taskNameController: taskNameController,
        mazmuniController: mazmuniController,
        tabController: tabController,
      ),
      appBar: CustomAppBar(),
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
                      tahrirlash: (nomi, mazmuni) {
                        for (var i = 0; i < vazifalar.length; i++) {
                          if (index == i) {
                            vazifalar[i] = Vazifa(
                              nomi: nomi,
                              haqida: mazmuni,
                            );
                            Navigator.pop(context);
                            setState(() {});

                            break;
                          }
                        }
                      },
                      index: index,
                      onChanged: (value) {},
                      haqida: vazifalar[index].haqida,
                      nomi: vazifalar[index].nomi,
                      tugadi: vazifalar[index].tugadi,
                    ),
                  );
                } else if (hozirgiIndex == 1 &&
                    vazifalar[index].tugadi == false) {
                  return VazifaWidget(
                    tahrirlash: (nomi, mazmuni) {
                      for (var i = 0; i < vazifalar.length; i++) {
                        if (index == i) {
                          vazifalar[i] = Vazifa(
                            nomi: nomi,
                            haqida: mazmuni,
                          );
                          Navigator.pop(context);
                          setState(() {});
                          break;
                        }
                      }
                    },
                    index: index,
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
