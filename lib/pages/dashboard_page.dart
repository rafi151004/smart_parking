import 'package:flutter/material.dart';
import 'parking_status_page.dart';
import 'profile_page.dart';
import 'history_page.dart';
import 'qr_scan_page.dart';
import 'admin_manage_slot_page.dart';
import 'admin_user_data_page.dart';
import 'admin_report_page.dart';
import 'admin_monitoring_page.dart';

class DashboardPage extends StatelessWidget {
  final String role; // "admin" atau "user"

  const DashboardPage({
    super.key,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    int totalSlot = 20;
    int occupiedSlot = 8;
    int freeSlot = totalSlot - occupiedSlot;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Smart Parking Dashboard"),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, "/login");
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ===============================
            // STATISTIC CARD
            // ===============================
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    "Total Slot",
                    totalSlot.toString(),
                    Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    "Occupied",
                    occupiedSlot.toString(),
                    Colors.red,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    "Free",
                    freeSlot.toString(),
                    Colors.green,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // ===============================
            // PROGRESS BAR
            // ===============================
            const Text(
              "Parking Usage",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            LinearProgressIndicator(
              value: occupiedSlot / totalSlot,
              minHeight: 12,
              borderRadius: BorderRadius.circular(10),
            ),

            const SizedBox(height: 6),

            Text(
              "$occupiedSlot / $totalSlot slots terpakai",
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),

            const SizedBox(height: 24),

            // ===============================
            // GRAPH PLACEHOLDER
            // ===============================
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Center(
                child: Text("📊 Parking Usage Graph"),
              ),
            ),

            const SizedBox(height: 24),

            // ===============================
            // MENU GRID
            // ===============================
            Expanded(
              child: GridView(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.2,
                ),

                children: role == "admin"
                    ? [

                        _menuItem(
                          context,
                          title: "Kelola Slot",
                          icon: Icons.edit_location_alt,
                          page: const AdminManageSlotPage(),
                        ),

                        _menuItem(
                          context,
                          title: "Data User",
                          icon: Icons.group,
                          page: const AdminUserDataPage(),
                        ),

                        _menuItem(
                          context,
                          title: "Laporan",
                          icon: Icons.bar_chart,
                          page: const AdminReportPage(),
                        ),

                        _menuItem(
                          context,
                          title: "Monitoring",
                          icon: Icons.monitor,
                          page: const AdminMonitoringPage(),
                        ),

                      ]
                    :
                    // ------------------------------
                    // MENU UNTUK USER
                    // ------------------------------
                    [
                        _menuItem(
                          context,
                          title: "Status Parkir",
                          icon: Icons.local_parking,
                          page: const ParkingStatusPage(),
                        ),
                        _menuItem(
                          context,
                          title: "Profile",
                          icon: Icons.person,
                          page: const ProfilePage(),
                        ),
                        _menuItem(
                          context,
                          title: "History",
                          icon: Icons.history,
                          page: const HistoryPage(),
                        ),
                        _menuItem(
                          context,
                          title: "Scan Barcode",
                          icon: Icons.qr_code_scanner,
                          page: const QRScanPage(),
                        ),
                      ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // STATISTIC WIDGET
  // ==========================================================
  Widget _buildStatCard(String title, String val, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(title, style: const TextStyle(fontSize: 14)),
          const SizedBox(height: 8),
          Text(
            val,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          )
        ],
      ),
    );
  }

  // ==========================================================
  // MENU ITEM WIDGET
  // ==========================================================
  Widget _menuItem(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Widget page,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 36, color: Colors.blue),
              const SizedBox(height: 8),
              Text(
                title,
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
