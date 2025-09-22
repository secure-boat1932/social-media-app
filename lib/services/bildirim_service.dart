import 'dart:convert';
import 'package:anonim_sosyal/models/bildirim.dart';
import 'package:anonim_sosyal/services/api_service.dart';

class BildirimService {
  static Future<List<Bildirim>> getBildirimler() async {
    try {
      final response = await ApiService.get('notifications');

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Bildirim.fromMap(json)).toList();
      } else {
        throw Exception('Bildirimler yüklenemedi: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Bildirimler yüklenirken hata: $e');
    }
  }

  static Future<void> bildirimleriOku() async {
    try {
      final response = await ApiService.post('notifications/mark-read', {});

      if (response.statusCode != 200) {
        throw Exception('Bildirimler okunamadı: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Bildirimler okunamadı: $e');
    }
  }
}
