class Bildirim {
  final String id;
  final String tur;
  final String gonderenId;
  final String icerik;
  final DateTime tarih;
  final bool okundu;

  Bildirim({
    required this.id,
    required this.tur,
    required this.gonderenId,
    required this.icerik,
    required this.tarih,
    this.okundu = false,
  });

  factory Bildirim.fromMap(Map<String, dynamic> map) {
    return Bildirim(
      id: map['id'],
      tur: map['tur'],
      gonderenId: map['gonderenId'],
      icerik: map['icerik'],
      tarih: DateTime.parse(map['tarih']),
      okundu: map['okundu'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'tur': tur,
      'gonderenId': gonderenId,
      'icerik': icerik,
      'tarih': tarih.toIso8601String(),
      'okundu': okundu,
    };
  }
}
