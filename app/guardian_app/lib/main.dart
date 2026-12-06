import 'package:flutter/material.dart';

void main() {
  runApp(const GuardianApp());
}

class GuardianApp extends StatelessWidget {
  const GuardianApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Women Safety Guardian',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),
        useMaterial3: true,
      ),
      home: const TrackerHomeScreen(),
    );
  }
}

class TrackerHomeScreen extends StatefulWidget {
  const TrackerHomeScreen({super.key});

  @override
  State<TrackerHomeScreen> createState() => _TrackerHomeScreenState();
}

class _TrackerHomeScreenState extends State<TrackerHomeScreen> {
  // Agreed device-to-server JSON sample state
  final Map<String, dynamic> latestPayload = {
    'device_id': 'W001',
    'lat': 31.4504,
    'lng': 73.1350,
    'battery': 85,
    'alert': true,
    'time': '2026-12-06T23:05:00Z',
  };

  bool get isAlertActive => latestPayload['alert'] == true;

  void _toggleAlertStatus() {
    setState(() {
      latestPayload['alert'] = !isAlertActive;
      latestPayload['time'] = DateTime.now().toUtc().toIso8601String();
    });
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = isAlertActive ? Colors.red.shade700 : Colors.green.shade700;
    final statusBg = isAlertActive ? Colors.red.shade50 : Colors.green.shade50;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Guardian Live Tracker'),
        backgroundColor: statusColor,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: statusBg,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: statusColor),
              ),
              child: Row(
                children: [
                  Icon(
                    isAlertActive ? Icons.warning_amber_rounded : Icons.verified_user,
                    color: statusColor,
                    size: 36,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isAlertActive ? 'EMERGENCY ALERT ACTIVE' : 'STATUS: SAFE',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: statusColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text('Device ID: ${latestPayload['device_id']}'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Latest Telemetry',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const Divider(),
                    Text('Latitude: ${latestPayload['lat']}'),
                    Text('Longitude: ${latestPayload['lng']}'),
                    Text('Battery: ${latestPayload['battery']}%'),
                    Text('Timestamp: ${latestPayload['time']}'),
                  ],
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton.icon(
              onPressed: _toggleAlertStatus,
              icon: Icon(isAlertActive ? Icons.check_circle : Icons.sos),
              label: Text(isAlertActive ? 'Mark as Safe (Test)' : 'Simulate SOS Alert'),
              style: ElevatedButton.styleFrom(
                backgroundColor: isAlertActive ? Colors.green.shade700 : Colors.red.shade700,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}