import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'cattle_list.dart';

class CattleProfileScreen extends StatelessWidget {
  final Cattle cattle;
  const CattleProfileScreen({super.key, required this.cattle});

  @override
  Widget build(BuildContext context) {
    final LatLng pos = LatLng(cattle.lat, cattle.lng);

    return Scaffold(
      appBar: AppBar(title: Text(cattle.name)),
      body: Column(
        children: [
          SizedBox(
            height: 220,
            child: Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: CameraPosition(target: pos, zoom: 16),
                  markers: {
                    Marker(markerId: MarkerId(cattle.id), position: pos, infoWindow: InfoWindow(title: cattle.name))
                  },
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                ),
                Positioned(
                  left: 16,
                  top: 16,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      cattle.imageAsset,
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 72,
                        height: 72,
                        color: Colors.grey.shade100,
                        child: const Icon(Icons.pets, size: 40, color: Colors.green),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(cattle.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Chip(label: Text(cattle.breed)),
                    const SizedBox(width: 8),
                    Chip(label: Text('${cattle.ageMonths} mo')),
                    const SizedBox(width: 8),
                    Chip(label: Text('Battery ${cattle.batteryPercent}%')),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.location_on, color: Colors.green),
                    const SizedBox(width: 6),
                    Expanded(child: Text('Lat: ${cattle.lat.toStringAsFixed(5)}, Lng: ${cattle.lng.toStringAsFixed(5)}')),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context, {'centerOn': pos});
                      },
                      child: const Text('Center on map'),
                    )
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(),
                const SizedBox(height: 6),
                const Text('Health & Notes', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                const Text('No recent alerts. Temperature and motion within normal limits.'),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          // TODO: implement send alert
                        },
                        icon: const Icon(Icons.warning_amber_rounded),
                        label: const Text('Mark Alert'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      onPressed: () {
                        // TODO: implement call farmer or show contact
                      },
                      icon: const Icon(Icons.call),
                      label: const Text('Call'),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
