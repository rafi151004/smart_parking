import 'package:flutter/material.dart';

class ParkingStatusPage extends StatelessWidget {
  const ParkingStatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data slot parkir
    List<bool> slotStatus = [
      true, false, true, true, false,
      true, true, false, true, true
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Status Slot Parkir")),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: slotStatus.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
        ),
        itemBuilder: (context, index) {
          bool filled = slotStatus[index];

          return Container(
            decoration: BoxDecoration(
              color: filled ? Colors.red.shade300 : Colors.green.shade300,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                "Slot ${index + 1}\n${filled ? "Terisi" : "Kosong"}",
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          );
        },
      ),
    );
  }
}
