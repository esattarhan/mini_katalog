import 'models/urun.dart';

class Sepet {
  static final List<Urun> urunler = [];

  static void ekle(Urun urun) {
    urunler.add(urun);
  }

  static void cikar(Urun urun) {
    urunler.remove(urun);
  }

  static double get toplamTutar {
    double toplam = 0;
    for (var urun in urunler) {
      toplam += urun.fiyat;
    }
    return toplam;
  }
}
