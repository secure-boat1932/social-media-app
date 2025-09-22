import 'package:anonim_sosyal/models/gonderi.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GonderiService {
  static const String baseUrl =
      'https://your-api-url.com/api'; // API URL'nizi buraya ekleyin

  static Future<List<Gonderi>> getGonderiler() async {
    // Gerçek uygulamada API'den veri çekilecek
    // Şimdilik mock veri döndürüyoruz
    await Future.delayed(const Duration(seconds: 1)); // Simüle edilmiş gecikme

    return [
      Gonderi(
        id: '1',
        kullaniciId: 'user1',
        rastgeleNick: 'GizliKullanici123',
        icerik: 'Bu ilk gönderim! Anonim olarak paylaşım yapmak harika!',
        begeniSayisi: 15,
        yorumSayisi: 3,
        goruntulenmeSayisi: 120,
        paylasimTarihi: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Gonderi(
        id: '2',
        kullaniciId: 'user2',
        rastgeleNick: 'AnonimYazar',
        icerik: 'Bugün hava çok güzel. Dışarı çıkıp biraz temiz hava aldım.',
        fotoUrl: 'https://picsum.photos/500/300',
        begeniSayisi: 42,
        yorumSayisi: 7,
        goruntulenmeSayisi: 256,
        paylasimTarihi: DateTime.now().subtract(const Duration(hours: 5)),
      ),
      Gonderi(
        id: '3',
        kullaniciId: 'user3',
        rastgeleNick: 'SessizGözlemci',
        icerik:
            'Yeni bir şeyler öğrenmek her zaman heyecan vericidir. Bugün Flutter ile uygulama geliştirmeyi öğreniyorum!',
        begeniSayisi: 28,
        yorumSayisi: 5,
        goruntulenmeSayisi: 189,
        paylasimTarihi: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];
  }

  static Future<Gonderi> gonderiPaylas({
    required String icerik,
    String? fotoUrl,
    String? rastgeleNick,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final String? kullaniciId = prefs.getString('kullaniciId');

    // Gerçek uygulamada API'ye istek atılacak
    await Future.delayed(const Duration(seconds: 2)); // Simüle edilmiş gecikme

    return Gonderi(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      kullaniciId: kullaniciId ?? 'unknown',
      rastgeleNick: rastgeleNick,
      icerik: icerik,
      fotoUrl: fotoUrl,
      paylasimTarihi: DateTime.now(),
    );
  }

  static Future<void> gonderiBegen(String gonderiId) async {
    // Gerçek uygulamada API'ye istek atılacak
    await Future.delayed(const Duration(milliseconds: 500));
  }

  static Future<void> gonderiGoruntulemeArttir(String gonderiId) async {
    // Gerçek uygulamada API'ye istek atılacak
    await Future.delayed(const Duration(milliseconds: 300));
  }
}
