import 'package:material_ui/material_ui.dart';
import '../models/urun.dart';
import '../sepet.dart';

class UrunDetaySayfasi extends StatelessWidget {
  const UrunDetaySayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    // ana sayfadan gelen urunu arguments'tan aliyoruz
    final urun = ModalRoute.of(context)!.settings.arguments as Urun;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Geri'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 280,
              width: double.infinity,
              color: Colors.grey.shade100,
              child: Image.network(
                urun.resim,
                fit: BoxFit.contain,
                errorBuilder: (context, hata, izleme) {
                  return const Icon(Icons.image_not_supported, size: 60);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    urun.baslik,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    urun.kategori,
                    style: const TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Açıklama',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(urun.aciklama),
                  const SizedBox(height: 16),
                  const Text(
                    'Özellikler',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      ozellikKutusu('MARKA', urun.marka.isEmpty ? '-' : urun.marka),
                      const SizedBox(width: 8),
                      ozellikKutusu('FİYAT', '\$${urun.fiyat}'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          onPressed: () {
            Sepet.ekle(urun);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Ürün sepete eklendi')),
            );
          },
          child: const Text('Sepete Ekle'),
        ),
      ),
    );
  }

  Widget ozellikKutusu(String baslik, String deger) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(baslik, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          Text(deger, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
