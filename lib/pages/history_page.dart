import 'package:flutter/material.dart';
import '../services/api_service.dart'; // pastikan path sesuai project kamu

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  List<dynamic> historyData = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    try {
      final data = await ApiService.fetchHistory();
      setState(() {
        historyData = data;
        loading = false;
      });
    } catch (e) {
      print("Error load history: $e");
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Riwayat Parkir"),
        backgroundColor: Colors.blueAccent,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: historyData.length,
              itemBuilder: (context, index) {
                final item = historyData[index];
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOut,
                  margin: const EdgeInsets.only(bottom: 12),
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
                  child: ListTile(
                    leading: Hero(
                      tag: "icon_$index",
                      child: CircleAvatar(
                        backgroundColor: _getColor(item["action"]),
                        child: Icon(
                          item["action"] == "in"
                              ? Icons.login
                              : item["action"] == "out"
                                  ? Icons.logout
                                  : Icons.local_parking,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    title: Text(
                      "Slot #${item["slot_id"]} - ${item["action"]}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "User: ${item["user_id"]} • ${item["timestamp"]}",
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        PageRouteBuilder(
                          transitionDuration: const Duration(milliseconds: 600),
                          pageBuilder: (_, __, ___) =>
                              HistoryDetailPage(item: item, index: index),
                          transitionsBuilder: (_, animation, __, child) {
                            return FadeTransition(
                              opacity: animation,
                              child: child,
                            );
                          },
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }

  Color _getColor(String action) {
    switch (action) {
      case "in":
        return Colors.green;
      case "out":
        return Colors.red;
      case "active":
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }
}

class HistoryDetailPage extends StatelessWidget {
  final Map<String, dynamic> item;
  final int index;

  const HistoryDetailPage({super.key, required this.item, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Riwayat")),
      body: Center(
        child: Hero(
          tag: "icon_$index",
          child: CircleAvatar(
            radius: 60,
            backgroundColor: Colors.blueAccent,
            child: Icon(Icons.local_parking, color: Colors.white, size: 40),
          ),
        ),
      ),
    );
  }
}