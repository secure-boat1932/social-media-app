import 'dart:convert';
import 'package:anonim_sosyal/models/mesaj.dart';
import 'package:anonim_sosyal/services/api_service.dart';

class MesajService {
  static Future<List<Mesaj>> getMesajlar() async {
    try {
      final response = await ApiService.get('messages');

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Mesaj.fromMap(json)).toList();
      } else {
        throw Exception('Mesajlar yüklenemedi: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Mesajlar yüklenirken hata: $e');
    }
  }

  static Future<void> mesajGonder(String aliciId, String mesaj) async {
    try {
      final response = await ApiService.post('messages/send', {
        'receiver_id': aliciId,
        'content': mesaj,
      });

      if (response.statusCode != 201) {
        throw Exception('Mesaj gönderilemedi: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Mesaj gönderilemedi: $e');
    }
  }
}
