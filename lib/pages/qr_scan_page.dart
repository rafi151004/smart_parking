import 'package:flutter/material.dart';

class QRScanPage extends StatelessWidget {
  const QRScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan QR")),
      body: const Center(
        child: Text(
          "📷 Scanner akan ditambahkan di sini",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
