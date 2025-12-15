import 'package:flutter/material.dart';
// Import Halaman Admin
import 'admin_home_page.dart'; // Home Admin (Pusat Navigasi)
import 'admin_monitoring_page.dart';
import 'admin_user_data_page.dart';
import 'profile_page.dart'; // Profile (digunakan bersama)


class DashboardPage extends StatefulWidget {
  // role tetap diperlukan, meskipun kali ini kita hanya fokus pada 'admin'
  final String role; 
  const DashboardPage({super.key, required this.role});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  
  // Daftar Halaman Admin
  final List<Widget> _adminPages = const [
    AdminDashboardPage(),  // 0: Home Admin (pusat navigasi)
    AdminMonitoringPage(), // 1: Monitoring
    AdminUserDataPage(),   // 2: Data User
    ProfilePage(),         // 3: Profile (bersama)
  ];

  // Daftar Item Navigasi Admin
  final List<BottomNavigationBarItem> _adminItems = const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
    BottomNavigationBarItem(icon: Icon(Icons.tv), label: "Monitoring"),
    BottomNavigationBarItem(icon: Icon(Icons.people), label: "User Data"),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
  ];

  @override
  Widget build(BuildContext context) {
    // Karena kita fokus hanya Admin, kita bisa langsung menggunakan list Admin.
    // (Penting: Pastikan kode login sudah menjamin bahwa DashboardPage hanya dipanggil
    // jika widget.role memang 'admin' jika Anda ingin menghapus pengecekan role di sini)
    
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      
      // Tampilkan halaman yang dipilih dari list Admin
      body: SafeArea(child: _adminPages[_selectedIndex]), 
      
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: _adminItems,
      ),
    );
  }
}