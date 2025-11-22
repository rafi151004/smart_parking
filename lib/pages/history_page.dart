import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Riwayat Parkir")),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (_, i) {
          return ListTile(
            leading: const Icon(Icons.local_parking, color: Colors.blue),
            title: Text("Parkir ke-${i + 1}"),
            subtitle: const Text("Durasi: 45 menit"),
            trailing: const Text("Rp 5.000"),
          );
        },
      ),
    );
  }
}
