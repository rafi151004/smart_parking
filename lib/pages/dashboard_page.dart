import 'package:flutter/material.dart';
// Import Halaman User Saja
import 'history_page.dart';
import 'parking_status_page.dart';
import 'qr_scan_page.dart';
import 'profile_page.dart';
import 'home_page.dart'; // Home user

class DashboardPage extends StatefulWidget {
  final String role;
  const DashboardPage({super.key, required this.role});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  
  // Daftar Halaman User Saja
  late final List<Widget> _pages = const [
    HomePage(),          // 0: Home user (Halaman Default)
    ParkingStatusPage(), // 1: Status Parkir
    QRScanPage(),        // 2: Scan QR
    HistoryPage(),       // 3: History
    ProfilePage(),       // 4: Profile
  ];

  // Daftar Item Navigasi User Saja
  final List<BottomNavigationBarItem> _userItems = const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
    BottomNavigationBarItem(icon: Icon(Icons.local_parking), label: "Parkir Status"),
    BottomNavigationBarItem(icon: Icon(Icons.qr_code_scanner), label: "Scan QR"),
    BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
  ];

  @override
  void initState() {
    super.initState();
    // Logika Admin (if/else) sudah dihapus
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      
      // Tampilkan halaman User yang dipilih
      body: SafeArea(child: _pages[_selectedIndex]),
      
      // Bottom Navigation Bar menggunakan items User
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: _userItems, // Selalu gunakan item navigasi User
      ),
    );
  }
}