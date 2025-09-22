import 'package:flutter/material.dart';
import 'package:anonim_sosyal/models/gonderi.dart';
import 'package:anonim_sosyal/models/yorum.dart';
import 'package:anonim_sosyal/utils/nick_olusturucu.dart';

class YorumSayfasi extends StatefulWidget {
  final Gonderi gonderi;

  const YorumSayfasi({super.key, required this.gonderi});

  @override
  _YorumSayfasiState createState() => _YorumSayfasiState();
}

class _YorumSayfasiState extends State<YorumSayfasi> {
  final TextEditingController _yorumController = TextEditingController();
  final List<Yorum> _yorumlar = [];
  final bool _rastgeleNickKullan = true;
  String _rastgeleNick = '';

  @override
  void initState() {
    super.initState();
    _rastgeleNick = NickOlusturucu.rastgeleNickOlustur();
    // Mock yorum verileri
    _yorumlar.addAll([
      Yorum(
        id: '1',
        gonderiId: widget.gonderi.id,
        kullaniciId: 'user2',
        rastgeleNick: 'SessizGözlemci',
        icerik: 'Harika bir paylaşım!',
        yorumTarihi: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      Yorum(
        id: '2',
        gonderiId: widget.gonderi.id,
        kullaniciId: 'user3',
        rastgeleNick: 'MutluYorumcu',
        icerik: 'Çok beğendim, teşekkürler!',
        yorumTarihi: DateTime.now().subtract(const Duration(hours: 1)),
      ),
    ]);
  }

  void _yorumEkle() {
    if (_yorumController.text.isEmpty) return;

    final yeniYorum = Yorum(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      gonderiId: widget.gonderi.id,
      kullaniciId: 'currentUser',
      rastgeleNick: _rastgeleNickKullan ? _rastgeleNick : null,
      icerik: _yorumController.text,
      yorumTarihi: DateTime.now(),
    );

    setState(() {
      _yorumlar.insert(0, yeniYorum);
      _yorumController.clear();
    });
  }

  String _formatTarih(DateTime tarih) {
    final now = DateTime.now();
    final difference = now.difference(tarih);

    if (difference.inMinutes < 1) {
      return 'şimdi';
    } else if (difference.inHours < 1) {
      return '${difference.inMinutes} dk önce';
    } else if (difference.inDays < 1) {
      return '${difference.inHours} sa önce';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} gün önce';
    } else {
      return '${tarih.day}/${tarih.month}/${tarih.year}';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Yorumlar')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: _yorumlar.length,
              itemBuilder: (context, index) {
                final yorum = _yorumlar[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFF6C63FF),
                    child: Text(
                      yorum.rastgeleNick != null
                          ? yorum.rastgeleNick!.substring(0, 1)
                          : 'A',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text(yorum.rastgeleNick ?? 'Anonim'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(yorum.icerik),
                      Text(
                        _formatTarih(yorum.yorumTarihi),
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _yorumController,
                    decoration: InputDecoration(
                      hintText: 'Yorum yaz...',
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.send),
                        onPressed: _yorumEkle,
                      ),
                    ),
                    onSubmitted: (value) => _yorumEkle(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _yorumController.dispose();
    super.dispose();
  }
}
