import 'package:flutter/material.dart';
import 'package:anonim_sosyal/models/gonderi.dart';
import 'package:anonim_sosyal/services/gonderi_service.dart';
import 'package:anonim_sosyal/widgets/gonderi_karti.dart';
import 'package:anonim_sosyal/screens/paylasim_sayfasi.dart';
import 'package:anonim_sosyal/screens/profil_sayfasi.dart';
import 'package:anonim_sosyal/screens/dm_sayfasi.dart';
import 'package:anonim_sosyal/screens/bildirim_sayfasi.dart';

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({Key? key}) : super(key: key);

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  List<Gonderi> _gonderiler = [];
  bool _isLoading = true;
  bool _hataVar = false;
  int _currentIndex = 0;

  final List<Widget> _sayfalar = [
    const AnaSayfaIcerik(),
    const ProfilSayfasi(),
  ];

  @override
  void initState() {
    super.initState();
    _gonderileriYukle();
  }

  Future<void> _gonderileriYukle() async {
    try {
      setState(() {
        _isLoading = true;
        _hataVar = false;
      });

      final gonderiler = await GonderiService.getGonderiler();

      setState(() {
        _gonderiler = gonderiler;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hataVar = true;
      });
    }
  }

  void _yeniPaylasimYap() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PaylasimSayfasi()),
    );

    if (result == true) {
      _gonderileriYukle();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _currentIndex == 0
          ? AppBar(
              title: const Text('Anonim Sosyal'),
              actions: [
                IconButton(
                  icon: const Icon(Icons.notifications),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const BildirimSayfasi()),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.message),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const DmSayfasi()),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: _gonderileriYukle,
                ),
              ],
            )
          : null,
      body: _sayfalar[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Ana Sayfa',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton(
              onPressed: _yeniPaylasimYap,
              backgroundColor: const Color(0xFF6C63FF),
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}

// AnaSayfaIcerik sınıfı aynı kalacak
class AnaSayfaIcerik extends StatefulWidget {
  const AnaSayfaIcerik({Key? key}) : super(key: key);

  @override
  State<AnaSayfaIcerik> createState() => _AnaSayfaIcerikState();
}

class _AnaSayfaIcerikState extends State<AnaSayfaIcerik> {
  List<Gonderi> _gonderiler = [];
  bool _isLoading = true;
  bool _hataVar = false;

  @override
  void initState() {
    super.initState();
    _gonderileriYukle();
  }

  Future<void> _gonderileriYukle() async {
    try {
      setState(() {
        _isLoading = true;
        _hataVar = false;
      });

      final gonderiler = await GonderiService.getGonderiler();

      setState(() {
        _gonderiler = gonderiler;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _hataVar = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return _isLoading
        ? const Center(child: CircularProgressIndicator())
        : _hataVar
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Gönderiler yüklenirken hata oluştu'),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _gonderileriYukle,
                      child: const Text('Tekrar Dene'),
                    ),
                  ],
                ),
              )
            : _gonderiler.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.feed, size: 64, color: Colors.grey),
                        const SizedBox(height: 16),
                        const Text(
                          'Henüz gönderi yok',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'İlk gönderiyi sen yap!',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: _gonderileriYukle,
                    child: ListView.builder(
                      itemCount: _gonderiler.length,
                      itemBuilder: (context, index) {
                        return GonderiKarti(gonderi: _gonderiler[index]);
                      },
                    ),
                  );
  }
}
