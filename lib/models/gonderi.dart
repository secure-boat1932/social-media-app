import 'dart:convert';

class Gonderi {
  final String id;
  final String kullaniciId;
  final String? rastgeleNick;
  final String icerik;
  final String? fotoUrl;
  final int begeniSayisi;
  final int yorumSayisi;
  final int goruntulenmeSayisi;
  final DateTime paylasimTarihi;

  Gonderi({
    required this.id,
    required this.kullaniciId,
    this.rastgeleNick,
    required this.icerik,
    this.fotoUrl,
    this.begeniSayisi = 0,
    this.yorumSayisi = 0,
    this.goruntulenmeSayisi = 0,
    required this.paylasimTarihi,
  });

  factory Gonderi.fromJson(Map<String, dynamic> json) {
    return Gonderi(
      id: json['id'],
      kullaniciId: json['kullaniciId'],
      rastgeleNick: json['rastgeleNick'],
      icerik: json['icerik'],
      fotoUrl: json['fotoUrl'],
      begeniSayisi: json['begeniSayisi'],
      yorumSayisi: json['yorumSayisi'],
      goruntulenmeSayisi: json['goruntulenmeSayisi'],
      paylasimTarihi: DateTime.parse(json['paylasimTarihi']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'kullaniciId': kullaniciId,
      'rastgeleNick': rastgeleNick,
      'icerik': icerik,
      'fotoUrl': fotoUrl,
      'begeniSayisi': begeniSayisi,
      'yorumSayisi': yorumSayisi,
      'goruntulenmeSayisi': goruntulenmeSayisi,
      'paylasimTarihi': paylasimTarihi.toIso8601String(),
    };
  }

  String toJsonString() {
    return json.encode(toJson());
  }

  static Gonderi fromJsonString(String jsonString) {
    return Gonderi.fromJson(json.decode(jsonString));
  }
}
