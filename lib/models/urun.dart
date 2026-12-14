class Urun {
  final int id;
  final String baslik;
  final String aciklama;
  final String kategori;
  final String marka;
  final double fiyat;
  final String resim;

  Urun({
    required this.id,
    required this.baslik,
    required this.aciklama,
    required this.kategori,
    required this.marka,
    required this.fiyat,
    required this.resim,
  });

  // json'dan urun nesnesi olusturur
  factory Urun.fromJson(Map<String, dynamic> json) {
    return Urun(
      id: json['id'],
      baslik: json['title'] ?? '',
      aciklama: json['description'] ?? '',
      kategori: json['category'] ?? '',
      marka: json['brand'] ?? '',
      fiyat: (json['price'] as num).toDouble(),
      resim: json['thumbnail'] ?? '',
    );
  }

  // urun nesnesini tekrar json'a cevirir
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': baslik,
      'description': aciklama,
      'category': kategori,
      'brand': marka,
      'price': fiyat,
      'thumbnail': resim,
    };
  }
}
