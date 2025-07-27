import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class FaultScreen extends StatefulWidget {
  const FaultScreen({super.key});

  @override
  State<FaultScreen> createState() => _FaultScreenState();
}

class _FaultScreenState extends State<FaultScreen> {
  final DatabaseReference _faultsRef =
  FirebaseDatabase.instance.ref().child('faults');

  Map<String, dynamic> faultData = {};
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _listenForFaults();
  }

  void _listenForFaults() {
    _faultsRef.onValue.listen((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;

      if (data != null) {
        setState(() {
          faultData = data.map((key, value) => MapEntry(
              key.toString(), Map<String, dynamic>.from(value)));
          loading = false;
        });
      } else {
        setState(() {
          faultData = {};
          loading = false;
        });
      }
    });
  }

  Color _getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'high':
        return Colors.red.shade300;
      case 'medium':
        return Colors.orange.shade300;
      case 'low':
        return Colors.yellow.shade600;
      default:
        return Colors.grey.shade300;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Current Faults')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : faultData.isEmpty
          ? const Center(child: Text("✅ No faults reported!"))
          : ListView.builder(
        itemCount: faultData.length,
        itemBuilder: (context, index) {
          String elevator = faultData.keys.elementAt(index);
          Map<String, dynamic> info = faultData[elevator];
          String message = info['message'] ?? 'Unknown issue';
          String severity = info['severity'] ?? 'Unknown';

          return Card(
            color: _getSeverityColor(severity),
            child: ListTile(
              leading: const Icon(Icons.warning_amber_rounded),
              title: Text("$elevator"),
              subtitle: Text("$message\nSeverity: $severity"),
            ),
          );
        },
      ),
    );
  }
}
