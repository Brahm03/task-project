import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:material_ui/material_ui.dart';

class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  const new({super.key});

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();

  @override
  Size get preferredSize => Size(double.infinity, 50);
}

class _CustomAppBarState extends State<CustomAppBar>
    with TickerProviderStateMixin {
  // ! Controller -> Animation controller | animationlarni boshqara oladi
  // ! TextEditingController -> text field / text form field | foydalanuvchi kiritadigan malumotlarni
  // late String ism; // ! late qiymat berish shart

  late AnimationController lampController;

  @override
  void initState() {
    super.initState();
    // ? vsync -> bu animationi designda smooth ishlashini taminlab beradi
    // ? TikcerProviderStateMixin degan class orqali ishlatilinadi
    lampController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1000),
    );
    animationiTekshirish();
    lampController.addStatusListener((status) async {
      print('Tinglash boshlandi $status');
      if (status == AnimationStatus.forward) {
        await Future.delayed(Duration(milliseconds: 300));
        AdaptiveTheme.of(context).setLight();
        lampController.stop();
        print('Animation toxtadi');
      } else if (status == AnimationStatus.reverse) {
        await Future.delayed(Duration(milliseconds: 300));
        AdaptiveTheme.of(context).setDark();
      }
    });
  }

  void lampNiYoqish() {
    lampController.toggle(); // * animationni boshla
  }

  void animationiTekshirish() async {
    // ! WidgetsBinding.instance.addPostFrameCallback -> bu ui ishga tushishini kutadi
    WidgetsBinding.instance.addPostFrameCallback((v) async {
      if (AdaptiveTheme.of(context).brightness == Brightness.light) {
        lampController.forward();
        await Future.delayed(Duration(milliseconds: 300));
        lampController.stop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      actions: [
        GestureDetector(
          onTap: () {
            lampNiYoqish();
          },
          child: LottieBuilder.asset(
            "assets/lotties/light.json",
            controller: lampController,
          ),
        ),
      ],
      title: Text(
        'Todo',
        style: GoogleFonts.gabarito(fontSize: 26, fontWeight: FontWeight.bold),
      ),
    );
  }
}
