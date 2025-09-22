import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilSayfasi extends StatefulWidget {
  const ProfilSayfasi({Key? key}) : super(key: key);

  @override
  State<ProfilSayfasi> createState() => _ProfilSayfasiState();
}

class _ProfilSayfasiState extends State<ProfilSayfasi> {
  bool _isimGizli = true;
  String _kullaniciAdi = "Ahmet Yılmaz";
  int _gonderiSayisi = 24;
  int _takipciSayisi = 356;
  int _takipEdilenSayisi = 189;
  int _yorumSayisi = 127;

  @override
  void initState() {
    super.initState();
    _ayarlariYukle();
  }

  Future<void> _ayarlariYukle() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isimGizli = prefs.getBool('isimGizli') ?? true;
    });
  }

  Future<void> _isimGizliliginiDegistir(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isimGizli', value);
    setState(() {
      _isimGizli = value;
    });
  }

  String _gizliIsimOlustur(String isim) {
    if (!_isimGizli) return isim;

    return isim.replaceAll(RegExp(r'[a-zA-ZğüşıöçĞÜŞİÖÇ]'), '*');
  }

  void _ayarlariAc() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Ayarlar'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SwitchListTile(
              title: const Text('İsim Gizliliği'),
              subtitle: const Text('İsminizi diğer kullanıcılardan gizler'),
              value: _isimGizli,
              onChanged: _isimGizliliginiDegistir,
            ),
            const SizedBox(height: 10),
            ListTile(
              leading: const Icon(Icons.security),
              title: const Text('Gizlilik Politikası'),
              onTap: () {
                // Gizlilik politikası sayfasına git
              },
            ),
            ListTile(
              leading: const Icon(Icons.exit_to_app),
              title: const Text('Çıkış Yap'),
              onTap: () {
                // Çıkış yap
                Navigator.pop(context);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Kapat'),
          ),
        ],
      ),
    );
  }

  void _gonderileriGoruntule() {
    // Gönderiler sayfasına git
  }

  void _yorumlariGoruntule() {
    // Yorumlar sayfasına git
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200.0,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                'https://picsum.photos/400/200',
                fit: BoxFit.cover,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.settings),
                onPressed: _ayarlariAc,
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  // Profil Fotoğrafı ve İsim
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage('https://picsum.photos/200'),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _gizliIsimOlustur(_kullaniciAdi),
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: Icon(
                          _isimGizli ? Icons.visibility_off : Icons.visibility,
                          size: 20,
                        ),
                        onPressed: () {
                          _isimGizliliginiDegistir(!_isimGizli);
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '@kullanici123',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Takipçi İstatistikleri
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _istatistikKutu('Gönderiler', _gonderiSayisi.toString(),
                          _gonderileriGoruntule),
                      _istatistikKutu(
                          'Takipçiler', _takipciSayisi.toString(), () {}),
                      _istatistikKutu(
                          'Takip Edilen', _takipEdilenSayisi.toString(), () {}),
                      _istatistikKutu('Yorumlar', _yorumSayisi.toString(),
                          _yorumlariGoruntule),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Butonlar
                  Column(
                    children: [
                      _profilButonu(
                        icon: Icons.feed,
                        text: 'Gönderilerim',
                        onTap: _gonderileriGoruntule,
                      ),
                      _profilButonu(
                        icon: Icons.chat,
                        text: 'Yorumlarım',
                        onTap: _yorumlariGoruntule,
                      ),
                      _profilButonu(
                        icon: Icons.favorite,
                        text: 'Beğendiklerim',
                        onTap: () {},
                      ),
                      _profilButonu(
                        icon: Icons.bookmark,
                        text: 'Kaydedilenler',
                        onTap: () {},
                      ),
                      _profilButonu(
                        icon: Icons.history,
                        text: 'Geçmiş',
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _istatistikKutu(String baslik, String deger, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            deger,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF6C63FF),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            baslik,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _profilButonu({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF6C63FF)),
        title: Text(text),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
