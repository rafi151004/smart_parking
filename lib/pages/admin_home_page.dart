import 'package:flutter/material.dart';
// Import Halaman Admin Report
import 'admin_report_page.dart'; 
// Import Halaman yang Diakses Cepat
import 'history_page.dart'; 
import 'parking_status_page.dart'; 
// Asumsi import ke halaman admin lainnya ada di file yang sama


class AdminHomePage extends StatelessWidget {
  const AdminHomePage({super.key});

  // Fungsi placeholder untuk aksi darurat (Fungsinya akan diisi nanti)
  void _openGateEmergency(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Aksi Darurat: Fungsi membuka palang akan diimplementasikan.")),
    );
    // Logika buka palang HTTP/MQTT akan dimasukkan di sini
  }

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

          // ⚠️ TOMBOL BUKA PALANG DARURAT (NEW)
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: () => _openGateEmergency(context),
              icon: const Icon(Icons.warning_rounded, color: Colors.white),
              label: const Text("BUKA PALANG DARURAT", 
                                style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[700], // Warna merah mencolok untuk darurat
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 5,
              ),
            ),
          ),
          const SizedBox(height: 32),


          // 1. --- GRID NAVIGASI ADMIN (Menu Administrasi) ---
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
              
              // TOMBOL LAPORAN (Sudah tersambung)
              _buildNavCard(context,
                title: "Laporan", 
                subtitle: "Analisis & Riwayat",
                icon: Icons.analytics, 
                color: Colors.redAccent,
                onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const AdminReportPage()));
                },
              ),
              
            ],
          ),
          
          const SizedBox(height: 32),

          // 2. --- TAUTAN CEPAT STATUS PARKIR & RIWAYAT ---
          const Text("Akses Cepat Parkir",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: _buildNavCard(context,
                  title: "Status Parkir",
                  subtitle: "Lihat ketersediaan slot",
                  icon: Icons.local_parking_outlined,
                  color: Colors.purple,
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const ParkingStatusPage()));
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildNavCard(context,
                  title: "Riwayat Parkir",
                  subtitle: "Data masuk dan keluar",
                  icon: Icons.history,
                  color: Colors.teal,
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryPage()));
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  // --- HELPER UNTUK NAVIGASI (GRID CARD) ---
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
}