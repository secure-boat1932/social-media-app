import 'package:flutter/material.dart';

class DmSayfasi extends StatelessWidget {
  const DmSayfasi({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mesajlar'),
      ),
      body: const Center(
        child: Text('Mesajlar sayfası yakında gelecek!'),
      ),
    );
  }
}
