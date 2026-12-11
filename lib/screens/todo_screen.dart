import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mock_project/consts/colors/app_colors.dart';
import 'package:mock_project/mock/mock_data.dart';
import 'package:mock_project/widgets/vazifa_widget.dart';
import 'package:toastification/toastification.dart';

class TodoScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          ],
        ),
      ),
    );
  }
}
