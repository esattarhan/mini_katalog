import 'package:material_ui/material_ui.dart';
import '../sepet.dart';

class SepetSayfasi extends StatefulWidget {
  const SepetSayfasi({super.key});

  @override
  State<SepetSayfasi> createState() => _SepetSayfasiState();
}

class _SepetSayfasiState extends State<SepetSayfasi> {
  @override
  Widget build(BuildContext context) {
    final sepettekiler = Sepet.urunler;

    return Scaffold(
      appBar: AppBar(title: const Text('Sepetim')),
      body: sepettekiler.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 60, color: Colors.grey),
                  SizedBox(height: 8),
                  Text('Sepetin boş'),
                  Text(
                    'Alışverişe başlamak için ürün ekle',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: sepettekiler.length,
              itemBuilder: (context, index) {
                final urun = sepettekiler[index];
                return ListTile(
                  leading: SizedBox(
                    width: 50,
                    child: Image.network(
                      urun.resim,
                      fit: BoxFit.cover,
                      errorBuilder: (context, hata, izleme) {
                        return const Icon(Icons.image_not_supported);
                      },
                    ),
                  ),
                  title: Text(
                    urun.baslik,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text('\$${urun.fiyat.toStringAsFixed(2)}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: () {
                      setState(() {
                        Sepet.cikar(urun);
                      });
                    },
                  ),
                );
              },
            ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (sepettekiler.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Toplam', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text(
                      '\$${Sepet.toplamTutar.toStringAsFixed(2)}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: sepettekiler.isEmpty
                    ? null
                    : () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Siparişi Tamamla'),
                            content: const Text('Bu işlem bir simülasyondur.'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Tamam'),
                              ),
                            ],
                          ),
                        );
                      },
                child: const Text('Siparişi Tamamla'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
