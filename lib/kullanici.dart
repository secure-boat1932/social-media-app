class Kullanici {
  final String id;
  final String email;
  final String? adSoyad;
  final DateTime kayitTarihi;

  Kullanici({
    required this.id,
    required this.email,
    this.adSoyad,
    required this.kayitTarihi,
  });

  factory Kullanici.fromJson(Map<String, dynamic> json) {
    return Kullanici(
      id: json['id'],
      email: json['email'],
      adSoyad: json['adSoyad'],
      kayitTarihi: DateTime.parse(json['kayitTarihi']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'adSoyad': adSoyad,
      'kayitTarihi': kayitTarihi.toIso8601String(),
    };
  }
}
