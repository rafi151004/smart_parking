import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ParkingStatusPage extends StatefulWidget {
  const ParkingStatusPage({super.key});

  @override
  State<ParkingStatusPage> createState() => _ParkingStatusPageState();
}

class _ParkingStatusPageState extends State<ParkingStatusPage> {
  Map<String, dynamic> slotMap = {}; // Map kode slot → status

  final List<String> fixedSlots = ['A1', 'A2', 'A3', 'A4']; // slot tetap

  @override
  void initState() {
    super.initState();
    _loadSlots();
  }

  void _loadSlots() async {
    try {
      final data = await ApiService.fetchSlots();
      setState(() {
        slotMap = {
          for (var slot in data) slot['slot_code']: slot['status']
        };
      });
    } catch (e) {
      print("Error load slots: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Status Parkir"),
        backgroundColor: Colors.blueAccent,
      ),
      body: slotMap.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.0,
              ),
              itemCount: fixedSlots.length,
              itemBuilder: (context, index) {
                final kode = fixedSlots[index];
                final status = slotMap[kode] ?? "Kosong";
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        transitionDuration: const Duration(milliseconds: 600),
                        pageBuilder: (_, __, ___) => ParkingDetailPage(
                          slot: {"slot_code": kode, "status": status},
                          index: index,
                        ),
                        transitionsBuilder: (_, animation, __, child) {
                          return ScaleTransition(
                            scale: animation,
                            child: child,
                          );
                        },
                      ),
                    );
                  },
                  child: Hero(
                    tag: "slot_$index",
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.local_parking,
                              size: 36, color: _getColor(status)),
                          const SizedBox(height: 6),
                          Text(kode,
                              style: const TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.bold)),
                          Text(status,
                              style: TextStyle(
                                  fontSize: 12, color: _getColor(status))),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }

  Color _getColor(String status) {
    switch (status) {
      case "Kosong":
        return Colors.green;
      case "Terisi":
        return Colors.red;
      case "Reserved":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}

class ParkingDetailPage extends StatelessWidget {
  final Map<String, dynamic> slot;
  final int index;

  const ParkingDetailPage({super.key, required this.slot, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(slot["slot_code"])),
      body: Center(
        child: Hero(
          tag: "slot_$index",
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.local_parking,
                  size: 100, color: _getColor(slot["status"])),
              const SizedBox(height: 20),
              Text("Status: ${slot["status"]}",
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }

  Color _getColor(String status) {
    switch (status) {
      case "Kosong":
        return Colors.green;
      case "Terisi":
        return Colors.red;
      case "Reserved":
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}