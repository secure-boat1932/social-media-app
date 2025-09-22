import 'package:flutter/material.dart';

class BildirimSayfasi extends StatelessWidget {
  const BildirimSayfasi({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bildirimler'),
      ),
      body: const Center(
        child: Text('Bildirimler sayfası yakında gelecek!'),
      ),
    );
  }
}
