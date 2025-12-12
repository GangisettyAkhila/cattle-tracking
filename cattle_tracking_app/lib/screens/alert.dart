import 'package:flutter/material.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sampleAlerts = [
      {
        "name": "Nandi",
        "type": "Low Battery",
        "time": "2 min ago",
        "color": Colors.orange,
      },
      {
        "name": "Gauri",
        "type": "Out of Safe Zone",
        "time": "10 min ago",
        "color": Colors.red,
      },
      {
        "name": "Chotu",
        "type": "No Movement Detected",
        "time": "1 hr ago",
        "color": Colors.amber,
      }
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Alerts"),
        centerTitle: true,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: sampleAlerts.length,
        itemBuilder: (context, index) {
          final a = sampleAlerts[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: (a["color"] as Color).withOpacity(0.15),
                  ),
                  child: Icon(Icons.warning_amber,
                      color: a["color"] as Color, size: 26),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        a["name"] as String,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        a["type"] as String,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                ),

                Text(
                  a["time"] as String,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
