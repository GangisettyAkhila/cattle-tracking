import 'package:flutter/material.dart';
import 'cattle_profile.dart';

class Cattle {
  final String id;
  final String name;
  final double lat;
  final double lng;
  final String breed;
  final int ageMonths;
  final int batteryPercent;
  final String imageAsset;

  Cattle({
    required this.id,
    required this.name,
    required this.lat,
    required this.lng,
    required this.breed,
    required this.ageMonths,
    required this.batteryPercent,
    this.imageAsset = 'images/cow_placeholder.png',
  });
}

class CattleListScreen extends StatelessWidget {
  const CattleListScreen({super.key});

  // Replace this with a Firebase stream/query later
  List<Cattle> _sampleData() => [
        Cattle(
          id: 'cow_001',
          name: 'Nandi',
          lat: 12.9716,
          lng: 77.5946,
          breed: 'Local',
          ageMonths: 36,
          batteryPercent: 78,
        ),
        Cattle(
          id: 'cow_002',
          name: 'Gauri',
          lat: 12.9728,
          lng: 77.5938,
          breed: 'Jersey',
          ageMonths: 48,
          batteryPercent: 62,
        ),
        Cattle(
          id: 'cow_003',
          name: 'Chotu',
          lat: 12.9702,
          lng: 77.5954,
          breed: 'Crossbreed',
          ageMonths: 24,
          batteryPercent: 91,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final items = _sampleData();
    return Scaffold(
      appBar: AppBar(title: const Text('Cattle List')),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 12),
        itemCount: items.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final c = items[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(c.imageAsset, width: 56, height: 56, fit: BoxFit.cover, errorBuilder: (_, __, ___) {
                return Container(
                  width: 56,
                  height: 56,
                  color: Colors.grey.shade200,
                  child: const Icon(Icons.pets, color: Colors.green),
                );
              }),
            ),
            title: Text(c.name, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text('${c.breed} • ${c.ageMonths} mo'),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('${c.batteryPercent}%', style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Icon(Icons.battery_full, color: c.batteryPercent > 50 ? Colors.green : Colors.orange, size: 18),
              ],
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CattleProfileScreen(cattle: c)),
              );
            },
          );
        },
      ),
    );
  }
}
