import 'package:flutter/material.dart';
import '../models/parking_slot.dart';

class SlotCard extends StatelessWidget {
final ParkingSlot slot;
final VoidCallback onTap;

const SlotCard({super.key, required this.slot, required this.onTap});

@override
Widget build(BuildContext context) {
return GestureDetector(
onTap: onTap,
child: Card(
shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
elevation: 2,
child: Padding(
padding: const EdgeInsets.all(12.0),
child: Row(
children: [
Container(
width: 52,
height: 52,
decoration: BoxDecoration(
color: slot.occupied
? Colors.red.shade100
: Colors.green.shade100,
borderRadius: BorderRadius.circular(8),
),
child: Icon(
slot.occupied ? Icons.car_repair : Icons.local_parking,
size: 28,
color: slot.occupied ? Colors.red : Colors.green,
),
),
SizedBox(width: 12),
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Text(slot.label, style: TextStyle(fontWeight: FontWeight.bold)),
SizedBox(height: 6),
Text(
slot.occupied ? 'Occupied' : 'Available',
style: TextStyle(
color: slot.occupied ? Colors.red : Colors.green),
),
Text(
'${slot.distanceMeters} m away',
style: TextStyle(fontSize: 12, color: Colors.grey[600]),
),
],
),
)
],
),
),
),
);
}
}
