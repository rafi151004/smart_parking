import 'package:flutter/material.dart';
// Import Halaman Admin
import 'admin_home_page.dart'; // Home Admin
import 'admin_monitoring_page.dart';
import 'admin_user_data_page.dart';
// Import Halaman User
import 'home_page.dart'; 
import 'history_page.dart';
import 'parking_status_page.dart';
import 'qr_scan_page.dart';
// Halaman Bersama
import 'profile_page.dart';


class DashboardPage extends StatefulWidget {
  // Menerima role dari halaman login
  final String role;
  const DashboardPage({super.key, required this.role});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  // late final List<Widget> _pages; - Harus menggunakan late karena diinisialisasi di initState
  late final List<Widget> _pages; 

  @override
  void initState() {
    super.initState();
    
    // Logika penentuan role di initState
    if (widget.role == "admin") {
      // DAFTAR HALAMAN ADMIN
      // FIX: Menghapus keyword 'const' dari list literal
      _pages = [
        // Urutan: Home Admin, Monitoring, User Data, Profile
        const AdminHomePage(),
        const AdminMonitoringPage(), 
        const AdminUserDataPage(),
        const ProfilePage(),
      ];
    } else {
      // DAFTAR HALAMAN USER
      // FIX: Menghapus keyword 'const' dari list literal
      _pages = [
        // Urutan: Home User, Parkir Status, Scan QR, History, Profile
        const HomePage(),
        const ParkingStatusPage(),
        const QRScanPage(),
        const HistoryPage(),
        const ProfilePage(),
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    // Logika penentuan item navigasi di build
    final List<BottomNavigationBarItem> navigationItems = widget.role == "admin"
        ? const [
            // Item Navigasi Admin
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.tv), label: "Monitoring"),
            BottomNavigationBarItem(icon: Icon(Icons.people), label: "User Data"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ]
        : const [
            // Item Navigasi User
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.local_parking), label: "Parkir Status"),
            BottomNavigationBarItem(icon: Icon(Icons.qr_code_scanner), label: "Scan QR"),
            BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      
      // Tampilkan halaman yang sesuai
      body: SafeArea(child: _pages[_selectedIndex]),
      
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: navigationItems, // Menggunakan list item yang sudah dipilih
      ),
    );
  }
}