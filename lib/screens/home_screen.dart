import 'package:flutter/material.dart';
import '../models/parking_slot.dart';
import '../widgets/slot_card.dart';
import '../widgets/status_card.dart';

class HomeScreen extends StatelessWidget {
HomeScreen({super.key});

final List<ParkingSlot> slots = List.generate(
12,
(i) => ParkingSlot(
id: i + 1,
label: 'Slot ${i + 1}',
occupied: i % 3 == 0,
distanceMeters: 50 + i * 10,
),
);

@override
Widget build(BuildContext context) {
final available = slots.where((s) => !s.occupied).length;
final occupied = slots.length - available;

return Scaffold(
  appBar: AppBar(
    title: Text('Smart Parking — Home'),
  ),
  body: Padding(
    padding: const EdgeInsets.all(16.0),
    child: Column(
      children: [
        // Status Card Row
        Row(
          children: [
            Expanded(
              child: StatusCard(
                title: 'Available',
                value: '$available',
                icon: Icons.check_circle_outline,
                subtitle: 'Slots free',
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: StatusCard(
                title: 'Occupied',
                value: '$occupied',
                icon: Icons.local_parking,
                subtitle: 'Taken',
              ),
            ),
          ],
        ),

        SizedBox(height: 16),

        // Grid Slot
        Expanded(
          child: GridView.builder(
            itemCount: slots.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (_, i) {
              return SlotCard(
                slot: slots[i],
                onTap: () {},
              );
            },
          ),
        )
      ],
    ),
  ),
);

}
}
