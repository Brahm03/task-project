// * model -> nomi, haqidam tugadi

class Vazifa {
  String nomi;
  String haqida;
  bool tugadi;
  // ! Cunstructor -> malumolar/narslar ni majburiy yoki majburiy masligni aytish
  Vazifa({required this.nomi, required this.haqida, this.tugadi = false});
}

List<Vazifa> vazifalar = [
  Vazifa(
    nomi: "📖 Kitob o'qish",
    haqida: "Clean Code kitobidan kamida 20 bet o'qish",
  ),
  Vazifa(
    nomi: "🏃 Sport bilan shug'ullanish",
    haqida: "Kechqurun 30 daqiqa yugurish va mashq qilish",
  ),
];
