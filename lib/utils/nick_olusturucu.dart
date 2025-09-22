class NickOlusturucu {
  static final List<String> _sifatlar = [
    'Gizemli',
    'Sessiz',
    'Şanslı',
    'Mutlu',
    'Hızlı',
    'Zeki',
    'Yaratıcı',
    'Enerjik',
    'Sakin',
    'Neşeli',
    'Cesur',
    'Dikkatli',
    'Bilge',
    'Güçlü',
    'Şaşkın',
    'Meraklı',
    'Dostane',
    'Coşkulu',
    'Sabırlı',
    'İyimser',
  ];

  static final List<String> _isimler = [
    'Gezgin',
    'Gözlemci',
    'Kaşif',
    'Yolcu',
    'Düşünür',
    'Yazar',
    'Şair',
    'Sanatçı',
    'Bilimci',
    'Filozof',
    'Öğrenci',
    'Öğretmen',
    'Kaptan',
    'Korsan',
    'Ninja',
    'Saman',
    'Şövalye',
    'Prenses',
    'Sihirbaz',
    'Ejderha',
  ];

  static final List<String> _sayilar = [
    '123',
    '42',
    '7',
    '99',
    '13',
    '21',
    '100',
    '50',
    '77',
    '33',
    '8',
    '16',
    '24',
    '36',
    '64',
    '125',
    '256',
    '512',
    '1024',
    '2023',
  ];

  static String rastgeleNickOlustur() {
    final random = DateTime.now().millisecond;
    final sifat = _sifatlar[random % _sifatlar.length];
    final isim = _isimler[random % _isimler.length];
    final sayi = _sayilar[random % _sayilar.length];

    return '$sifat$isim$sayi';
  }
}
