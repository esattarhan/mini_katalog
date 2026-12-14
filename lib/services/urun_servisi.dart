import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/urun.dart';

class UrunServisi {
  // urunleri assets/products.json'dan okuyoruz
  static Future<List<Urun>> urunleriGetir() async {
    final metin = await rootBundle.loadString('assets/products.json');
    final Map<String, dynamic> veri = jsonDecode(metin);
    final List liste = veri['products'];
    return liste.map((e) => Urun.fromJson(e)).toList();
  }
}
