import 'package:material_ui/material_ui.dart';
import 'pages/ana_sayfa.dart';
import 'pages/urun_detay_sayfasi.dart';
import 'pages/sepet_sayfasi.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const AnaSayfa(),
        '/detay': (context) => const UrunDetaySayfasi(),
        '/sepet': (context) => const SepetSayfasi(),
      },
    );
  }
}
