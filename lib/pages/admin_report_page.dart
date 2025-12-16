import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart'; // WAJIB ada untuk Chart

class AdminReportPage extends StatelessWidget {
  const AdminReportPage({super.key});

  // --- DATA DUMMY CHART (Dipindahkan dari Admin Home) ---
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
    return Scaffold(
      appBar: AppBar(
        title: const Text("Laporan Statistik Parkir"),
        backgroundColor: Colors.blueAccent, // Memberi warna AppBar
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Data Analisis Bulanan",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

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
                height: 200,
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
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // --- HELPER UNTUK CHART CARD ---
  Widget _chartCard({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 8), // Tambahkan margin bawah agar tidak terlalu rapat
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

  // --- HELPER UNTUK WARNA PIE CHART ---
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