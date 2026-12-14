import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/urun.dart';

class UrunServisi {
  // assets icindeki json dosyasindan urunleri okur
  static Future<List<Urun>> urunleriGetir() async {
    final metin = await rootBundle.loadString('assets/products.json');
    final Map<String, dynamic> veri = jsonDecode(metin);
    final List liste = veri['products'];
    return liste.map((e) => Urun.fromJson(e)).toList();
  }
}
