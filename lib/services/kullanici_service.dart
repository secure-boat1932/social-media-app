import 'package:shared_preferences/shared_preferences.dart';

class KullaniciService {
  static final KullaniciService _instance = KullaniciService._internal();
  factory KullaniciService() => _instance;
  KullaniciService._internal();

  Future<void> setToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }

  Future<void> setKullaniciId(String id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('kullaniciId', id);
  }

  Future<String?> getKullaniciId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('kullaniciId');
  }

  Future<void> removeKullaniciId() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('kullaniciId');
  }
}
