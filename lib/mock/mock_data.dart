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
    nomi: '📚 Darsni takrorlash',
    haqida: "TextField mavzusini takrorlash",
  ),
  Vazifa(
    nomi: "🎯 Imtihonga tayyorlanish",
    haqida: "Barcha o'tilgan darslarni takrorlash",
  ),
  Vazifa(
    nomi: "🚀 Project yaratish",
    haqida: "Odamlarga manfaatli dastur yaratish",
  ),
  Vazifa(
    nomi: "🌐 API bilan ishlash",
    haqida: "HTTP so'rovlar yuborish va JSON ma'lumotlarni o'qish",
  ),
  Vazifa(
    nomi: "🧠 State management o'rganish",
    haqida: "Provider yoki Riverpod asoslarini amalda qo'llash",
  ),
  Vazifa(
    nomi: "🎨 UI dizaynni yaxshilash",
    haqida: "Ilovaga mos ranglar va shriftlarni tanlash",
  ),
  Vazifa(
    nomi: "🐞 Xatolarni tuzatish",
    haqida: "Ilovadagi buglarni topish va testdan o'tkazish",
  ),
  Vazifa(
    nomi: "☁️ GitHub'ga yuklash",
    haqida: "Yozilgan kodlarni repository'ga joylashtirish",
  ),
  Vazifa(
    nomi: "📖 Kitob o'qish",
    haqida: "Clean Code kitobidan kamida 20 bet o'qish",
  ),
  Vazifa(
    nomi: "🏃 Sport bilan shug'ullanish",
    haqida: "Kechqurun 30 daqiqa yugurish va mashq qilish",
  ),
];
