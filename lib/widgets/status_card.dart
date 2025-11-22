import 'package:flutter/material.dart';

class StatusCard extends StatelessWidget {
final String title;
final String value;
final IconData icon;
final String subtitle;

const StatusCard({
super.key,
required this.title,
required this.value,
required this.icon,
required this.subtitle,
});

@override
Widget build(BuildContext context) {
return Card(
elevation: 2,
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
child: Padding(
padding: const EdgeInsets.all(12.0),
child: Row(
children: [
Container(
padding: EdgeInsets.all(10),
decoration: BoxDecoration(
color: Colors.indigo.shade50,
borderRadius: BorderRadius.circular(10),
),
child: Icon(icon, size: 28, color: Colors.indigo),
),
SizedBox(width: 12),
Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(title, style: TextStyle(fontSize: 14)),
SizedBox(height: 4),
Text(value,
style:
TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
SizedBox(height: 4),
Text(subtitle,
style: TextStyle(fontSize: 12, color: Colors.grey[600])),
],
)
],
),
),
);
}
}
