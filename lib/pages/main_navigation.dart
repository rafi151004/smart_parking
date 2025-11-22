import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'parking_status_page.dart';

class MainNavigation extends StatefulWidget {
const MainNavigation({super.key});

@override
State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
int currentIndex = 0;

final screens = const [
DashboardPage(),
ParkingStatusPage(),
Placeholder(), // nanti diganti Profile
];

@override
Widget build(BuildContext context) {
return Scaffold(
body: screens[currentIndex],
bottomNavigationBar: BottomNavigationBar(
currentIndex: currentIndex,
onTap: (value) {
setState(() {
currentIndex = value;
});
},
items: const [
BottomNavigationBarItem(
icon: Icon(Icons.dashboard),
label: "Dashboard",
),
BottomNavigationBarItem(
icon: Icon(Icons.local_parking),
label: "Status",
),
BottomNavigationBarItem(
icon: Icon(Icons.person),
label: "Profile",
),
],
),
);
}
}
