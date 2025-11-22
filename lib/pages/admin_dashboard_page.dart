import 'package:flutter/material.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, "/login");
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        children: [
          _adminMenu("Kelola Slot", Icons.edit_location),
          _adminMenu("Data User", Icons.group),
          _adminMenu("Laporan", Icons.bar_chart),
          _adminMenu("Monitoring Live", Icons.remove_red_eye),
        ],
      ),
    );
  }

  Widget _adminMenu(String title, IconData icon) {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.blue.shade50, 
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 38, color: Colors.blue),
            const SizedBox(height: 8),
            Text(title),
          ],
        ),
      ),
    );
  }
}
