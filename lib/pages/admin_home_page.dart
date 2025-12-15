import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart'; // Import WAJIB untuk Chart

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  // --- DATA DUMMY CHART (dipindahkan dari HomePage) ---
  final penggunaPerHari = const [
    15, 17, 19, 21, 23, 25, 27, 29, 31, 33, 20, 22, 24, 26, 28, 
    30, 32, 34, 36, 38, 16, 18, 20, 22, 24, 26, 28, 30, 32, 34
  ];
  final masukPerHari = const [
    10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 11, 13, 15, 17, 19, 
    21, 23, 25, 27, 29, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28
  ];
  final keluarPerHari = const [
    8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 9, 11, 13, 15, 17, 
    19, 21, 23, 25, 27, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26
  ];
  final lamaParkir = const {
    "<1 jam": 40.0,
    "1-3 jam": 30.0,
    "3-6 jam": 20.0,
    ">6 jam": 10.0,
  };
  // ---------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const Text("Halo, Admin 👋",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text("Kontrol penuh area parkir Anda"),
          const SizedBox(height: 24),

          // --- GRID NAVIGASI DASHBOARD ADMIN ---
          const Text("Menu Administrasi",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),

          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1.5,
            children: [
              _buildNavCard(context,
                title: "Monitoring", subtitle: "Lihat status real-time",
                icon: Icons.dashboard_customize, color: Colors.blueAccent,
              ),
              _buildNavCard(context,
                title: "Kelola Slot", subtitle: "Ubah/tambah area parkir",
                icon: Icons.local_parking, color: Colors.green,
              ),
              _buildNavCard(context,
                title: "Data Pengguna", subtitle: "Kelola akun pengguna",
                icon: Icons.people, color: Colors.orange,
              ),
              _buildNavCard(context,
                title: "Laporan", subtitle: "Analisis & Riwayat",
                icon: Icons.analytics, color: Colors.redAccent,
              ),
            ],
          ),
          
          const SizedBox(height: 24),
          
          // Kartu Aktivitas
          _dashboardCard(
            title: "Aktivitas Terbaru",
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("• Admin mengubah slot #12 → aktif"),
                Text("• Tambah slot baru"),
                Text("• Semua sensor normal"),
              ],
            ),
          ),
          
          const SizedBox(height: 24),

          // --- CHART AREA (dipindahkan dari HomePage) ---
          const Text("Statistik Parkir",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),

          // 1. BAR CHART: Pengguna Parkir
          _chartCard(
            title: "Pengguna Parkir Bulan Ini",
            child: BarChart(
              BarChartData(
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                barGroups: List.generate(penggunaPerHari.length, (i) {
                  return BarChartGroupData(x: i + 1, barRods: [
                    BarChartRodData(
                        toY: penggunaPerHari[i].toDouble(),
                        color: Colors.blueAccent),
                  ]);
                }),
              ),
            ),
          ),

          const SizedBox(height: 20),
          
          // 2. LINE CHART: Masuk vs Keluar
          _chartCard(
            title: "Masuk vs Keluar per Hari",
            child: LineChart(
              LineChartData(
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: List.generate(masukPerHari.length,
                        (i) => FlSpot(i.toDouble() + 1, masukPerHari[i].toDouble())),
                    isCurved: true,
                    color: Colors.green,
                    dotData: const FlDotData(show: false),
                  ),
                  LineChartBarData(
                    spots: List.generate(keluarPerHari.length,
                        (i) => FlSpot(i.toDouble() + 1, keluarPerHari[i].toDouble())),
                    isCurved: true,
                    color: Colors.red,
                    dotData: const FlDotData(show: false),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // 3. PIE CHART: Lama Parkir
          _chartCard(
            title: "Rata-rata Lama Parkir",
            child: SizedBox(
              height: 200, // Memberikan tinggi tetap untuk PieChart
              child: PieChart(
                PieChartData(
                  sections: lamaParkir.entries.map((e) {
                    return PieChartSectionData(
                      value: e.value,
                      title: e.key,
                      color: _getColorForLabel(e.key),
                      radius: 80,
                      titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                    );
                  }).toList(),
                  sectionsSpace: 2,
                  centerSpaceRadius: 40,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20), // Padding di akhir
        ],
      ),
    );
  }

  // --- HELPER UNTUK NAVIGASI (DARI KODE SEBELUMNYA) ---
  Widget _buildNavCard(BuildContext context,
      {required String title,
      required String subtitle,
      required IconData icon,
      required Color color,
      VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: color),
            const SizedBox(height: 8),
            Text(title,
                style: TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold, color: color)),
            Text(subtitle, style: TextStyle(fontSize: 11, color: Colors.grey[600])),
          ],
        ),
      ),
    );
  }

  // --- HELPER UNTUK CARD DASAR (DARI KODE SEBELUMNYA) ---
  Widget _dashboardCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  // --- HELPER UNTUK CHART CARD (BARU DIPINDAHKAN) ---
  Widget _chartCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold,
                  color: Colors.blueAccent)),
          const SizedBox(height: 12),
          SizedBox(height: 200, child: child),
        ],
      ),
    );
  }

  // --- HELPER UNTUK WARNA PIE CHART (BARU DIPINDAHKAN) ---
  Color _getColorForLabel(String label) {
    switch (label) {
      case "<1 jam":
        return Colors.blue;
      case "1-3 jam":
        return Colors.green;
      case "3-6 jam":
        return Colors.orange;
      case ">6 jam":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}