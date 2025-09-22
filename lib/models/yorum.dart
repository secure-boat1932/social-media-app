class Yorum {
  final String id;
  final String gonderiId;
  final String kullaniciId;
  final String? rastgeleNick;
  final String icerik;
  final DateTime yorumTarihi;

  Yorum({
    required this.id,
    required this.gonderiId,
    required this.kullaniciId,
    this.rastgeleNick,
    required this.icerik,
    required this.yorumTarihi,
  });

  factory Yorum.fromJson(Map<String, dynamic> json) {
    return Yorum(
      id: json['id'],
      gonderiId: json['gonderiId'],
      kullaniciId: json['kullaniciId'],
      rastgeleNick: json['rastgeleNick'],
      icerik: json['icerik'],
      yorumTarihi: DateTime.parse(json['yorumTarihi']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'gonderiId': gonderiId,
      'kullaniciId': kullaniciId,
      'rastgeleNick': rastgeleNick,
      'icerik': icerik,
      'yorumTarihi': yorumTarihi.toIso8601String(),
    };
  }
}
