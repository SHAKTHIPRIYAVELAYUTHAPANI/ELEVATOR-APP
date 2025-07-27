import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';

class LogsScreen extends StatefulWidget {
  const LogsScreen({Key? key}) : super(key: key);

  @override
  State<LogsScreen> createState() => _LogsScreenState();
}

class _LogsScreenState extends State<LogsScreen> {
  final DatabaseReference _logsRef =
  FirebaseDatabase.instance.ref('resolved_logs');
  List<Map<dynamic, dynamic>> _logs = [];

  @override
  void initState() {
    super.initState();
    _fetchLogs();
  }

  void _fetchLogs() async {
    final snapshot = await _logsRef.get();
    final List<Map<dynamic, dynamic>> loadedLogs = [];

    if (snapshot.exists) {
      Map<dynamic, dynamic> values = snapshot.value as Map;
      values.forEach((key, value) {
        loadedLogs.add({
          'id': key,
          'message': value['message'],
          'timestamp': value['timestamp'],
        });
      });

      // Sort by latest
      loadedLogs.sort((a, b) =>
          DateTime.parse(b['timestamp']).compareTo(DateTime.parse(a['timestamp'])));
    }

    setState(() {
      _logs = loadedLogs;
    });
  }

  String _formatTimestamp(dynamic timestamp) {
    try {
      if (timestamp == null) return 'Unknown time';
      final date = DateTime.parse(timestamp.toString());
      return DateFormat('dd MMM yyyy, hh:mm a').format(date);
    } catch (_) {
      return 'Invalid time';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resolved Logs'),
      ),
      body: _logs.isEmpty
          ? const Center(child: Text('No logs found.'))
          : ListView.builder(
        itemCount: _logs.length,
        itemBuilder: (context, index) {
          final log = _logs[index];
          return Card(
            margin:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.check_circle_outline,
                  color: Colors.green),
              title: Text(log['message']),
              subtitle: Text(_formatTimestamp(log['timestamp'])),
            ),
          );
        },
      ),
    );
  }
}
