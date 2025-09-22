class Mesaj {
  final String id;
  final String gonderenId;
  final String aliciId;
  final String icerik;
  final DateTime tarih;
  final bool okundu;

  Mesaj({
    required this.id,
    required this.gonderenId,
    required this.aliciId,
    required this.icerik,
    required this.tarih,
    this.okundu = false,
  });

  factory Mesaj.fromMap(Map<String, dynamic> map) {
    return Mesaj(
      id: map['id'],
      gonderenId: map['gonderenId'],
      aliciId: map['aliciId'],
      icerik: map['icerik'],
      tarih: DateTime.parse(map['tarih']),
      okundu: map['okundu'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'gonderenId': gonderenId,
      'aliciId': aliciId,
      'icerik': icerik,
      'tarih': tarih.toIso8601String(),
      'okundu': okundu,
    };
  }
}
