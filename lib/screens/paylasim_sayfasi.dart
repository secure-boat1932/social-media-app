import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:anonim_sosyal/services/gonderi_service.dart';
import 'package:anonim_sosyal/utils/nick_olusturucu.dart';

class PaylasimSayfasi extends StatefulWidget {
  const PaylasimSayfasi({Key? key}) : super(key: key);

  @override
  State<PaylasimSayfasi> createState() => _PaylasimSayfasiState();
}

class _PaylasimSayfasiState extends State<PaylasimSayfasi> {
  final TextEditingController _icerikController = TextEditingController();
  final TextEditingController _nickController = TextEditingController();
  File? _seciliFoto;
  bool _isLoading = false;
  bool _rastgeleNickKullan = true;

  @override
  void initState() {
    super.initState();
    _rastgeleNickOlustur();
  }

  Future<void> _fotoSec() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _seciliFoto = File(pickedFile.path);
      });
    }
  }

  Future<void> _fotoKaldir() async {
    setState(() {
      _seciliFoto = null;
    });
  }

  void _rastgeleNickOlustur() {
    setState(() {
      _nickController.text = NickOlusturucu.rastgeleNickOlustur();
    });
  }

  Future<void> _gonderiPaylas() async {
    if (_icerikController.text.isEmpty && _seciliFoto == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen metin veya fotoğraf ekleyin')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      String? rastgeleNick = _rastgeleNickKullan ? _nickController.text : null;

      await GonderiService.gonderiPaylas(
        icerik: _icerikController.text,
        fotoUrl: _seciliFoto != null ? 'https://picsum.photos/500/300' : null,
        rastgeleNick: rastgeleNick,
      );

      if (mounted) {
        Navigator.pop(context, true);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gönderi paylaşıldı!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Paylaşım sırasında hata oluştu')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yeni Paylaşım'),
        actions: [
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: _isLoading ? null : _gonderiPaylas,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Rastgele Nick Kullan'),
                    value: _rastgeleNickKullan,
                    onChanged: (value) {
                      setState(() {
                        _rastgeleNickKullan = value;
                        if (value && _nickController.text.isEmpty) {
                          _rastgeleNickOlustur();
                        }
                      });
                    },
                  ),
                  if (_rastgeleNickKullan) ...[
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _nickController,
                            decoration: const InputDecoration(
                              labelText: 'Rastgele Nick',
                              border: OutlineInputBorder(),
                            ),
                            readOnly: true,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.autorenew),
                          onPressed: _rastgeleNickOlustur,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                  TextField(
                    controller: _icerikController,
                    decoration: const InputDecoration(
                      labelText: 'Ne paylaşmak istiyorsun?',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 5,
                    maxLength: 500,
                  ),
                  const SizedBox(height: 16),
                  if (_seciliFoto != null)
                    Column(
                      children: [
                        Image.file(_seciliFoto!, height: 200),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: _fotoKaldir,
                          child: const Text('Fotoğrafı Kaldır'),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ElevatedButton(
                    onPressed: _fotoSec,
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.photo_library),
                        SizedBox(width: 8),
                        Text('Fotoğraf Ekle'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  @override
  void dispose() {
    _icerikController.dispose();
    _nickController.dispose();
    super.dispose();
  }
}
