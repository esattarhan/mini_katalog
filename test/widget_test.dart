import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/models/urun.dart';

void main() {
  test('Urun fromJson dogru calisiyor', () {
    final urun = Urun.fromJson({
      'id': 1,
      'title': 'Test',
      'description': 'aciklama',
      'category': 'kategori',
      'brand': 'marka',
      'price': 10,
      'thumbnail': 'x',
    });
    expect(urun.baslik, 'Test');
    expect(urun.fiyat, 10.0);
  });
}
