import 'package:material_ui/material_ui.dart';
import '../models/urun.dart';
import '../services/urun_servisi.dart';
import '../sepet.dart';

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({super.key});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  List<Urun> tumUrunler = [];
  List<Urun> gorunenUrunler = [];
  bool yukleniyor = true;

  @override
  void initState() {
    super.initState();
    verileriYukle();
  }

  Future<void> verileriYukle() async {
    final gelenUrunler = await UrunServisi.urunleriGetir();
    setState(() {
      tumUrunler = gelenUrunler;
      gorunenUrunler = gelenUrunler;
      yukleniyor = false;
    });
  }

  void urunAra(String yazi) {
    setState(() {
      gorunenUrunler = tumUrunler
          .where((u) => u.baslik.toLowerCase().contains(yazi.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Keşfet',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_bag_outlined),
                onPressed: () async {
                  await Navigator.pushNamed(context, '/sepet');
                  // sepetten geri donunce rozet guncellensin
                  setState(() {});
                },
              ),
              if (Sepet.urunler.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: CircleAvatar(
                    radius: 8,
                    backgroundColor: Colors.red,
                    child: Text(
                      '${Sepet.urunler.length}',
                      style: const TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
      body: yukleniyor
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Aradığın ürünü bul.',
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    onChanged: urunAra,
                    decoration: InputDecoration(
                      hintText: 'Ürün ara',
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      'assets/images/banner.png',
                      height: 80,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, hata, izleme) {
                        return Container(
                          height: 80,
                          color: Colors.grey.shade300,
                          alignment: Alignment.center,
                          child: const Text('MİNİ KATALOG'),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: gorunenUrunler.isEmpty
                        ? const Center(child: Text('Ürün bulunamadı'))
                        : GridView.builder(
                            itemCount: gorunenUrunler.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 0.72,
                            ),
                            itemBuilder: (context, index) {
                              return urunKarti(gorunenUrunler[index]);
                            },
                          ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget urunKarti(Urun urun) {
    return GestureDetector(
      onTap: () async {
        // secilen urunu detay sayfasina arguments ile gonderiyoruz
        await Navigator.pushNamed(context, '/detay', arguments: urun);
        setState(() {});
      },
      child: Card(
        elevation: 1,
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                color: Colors.grey.shade100,
                child: Image.network(
                  urun.resim,
                  fit: BoxFit.cover,
                  errorBuilder: (context, hata, izleme) {
                    return const Icon(Icons.image_not_supported);
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    urun.baslik,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    urun.kategori,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${urun.fiyat.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Colors.indigo,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
