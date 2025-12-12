import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:cattle_tracking_app/screens/alert.dart';
import 'package:cattle_tracking_app/screens/cattle_list.dart';

class DashboardScreen extends StatefulWidget {
  DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late GoogleMapController _mapController;

  static const CameraPosition _initialCamera = CameraPosition(
    target: LatLng(12.9716, 77.5946),
    zoom: 14,
  );

  Future<void> _handleReturn(dynamic result) async {
    if (result is Map && result["centerOn"] is LatLng) {
      LatLng pos = result["centerOn"];
      _mapController.animateCamera(CameraUpdate.newLatLngZoom(pos, 16));
    }
  }

  Widget _drawerItem(IconData icon, String title, Widget page) {
    return Builder(
      builder: (context) {
        final width = MediaQuery.of(context).size.width;

        return ListTile(
          leading: Icon(icon, size: width * 0.06),
          title: Text(title, style: TextStyle(fontSize: width * 0.045)),
          onTap: () async {
            Navigator.pop(context);
            var result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => page),
            );
            await _handleReturn(result);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            Container(
              height: MediaQuery.of(context).size.height * 0.22,
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: Colors.green,
              alignment: Alignment.bottomLeft,
              child: Text(
                "Menu",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: MediaQuery.of(context).size.width * 0.06,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _drawerItem(Icons.dashboard, "Dashboard", DashboardScreen()),
                  _drawerItem(
                    Icons.pets,
                    "Cattle List",
                    const CattleListScreen(),
                  ),
                  _drawerItem(
                    Icons.warning_amber,
                    "Alerts",
                    const AlertsScreen(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      appBar: AppBar(
        title: const Text("Cattle Tracker"),
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AlertsScreen()),
              );
            },
          ),
        ],
      ),

      body: Column(
        children: [
          Expanded(
            child: GoogleMap(
              initialCameraPosition: _initialCamera,
              zoomControlsEnabled: false,
              onMapCreated: (controller) => _mapController = controller,
            ),
          ),

          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _StatCard(label: "Total", value: "3", icon: Icons.pets),
                _StatCard(
                  label: "Active",
                  value: "2",
                  icon: Icons.check_circle,
                ),
                _StatCard(
                  label: "Alerts",
                  value: "1",
                  icon: Icons.warning_amber,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final width = (MediaQuery.of(context).size.width - 32 - 24) / 3;

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Column(
        children: [
          Icon(icon, size: 24, color: Colors.green),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
