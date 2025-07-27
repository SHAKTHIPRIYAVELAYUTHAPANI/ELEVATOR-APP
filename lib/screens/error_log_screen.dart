import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class ErrorLogScreen extends StatefulWidget {
  const ErrorLogScreen({super.key});

  @override
  State<ErrorLogScreen> createState() => _ErrorLogScreenState();
}

class _ErrorLogScreenState extends State<ErrorLogScreen> {
  final DatabaseReference _faultsRef =
  FirebaseDatabase.instance.ref('faults');
  List<Map<String, String>> _errors = [];

  @override
  void initState() {
    super.initState();
    _fetchFaults();
  }

  void _fetchFaults() async {
    final snapshot = await _faultsRef.get();
    final List<Map<String, String>> loadedErrors = [];

    if (snapshot.exists) {
      Map<dynamic, dynamic> values = snapshot.value as Map;
      values.forEach((key, value) {
        String message = value is String ? value : value['message'] ?? '';
        loadedErrors.add({'elevator': key.toString(), 'message': message});
      });
    }

    setState(() {
      _errors = loadedErrors;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Error List')),
      body: _errors.isEmpty
          ? const Center(child: Text('No errors found.'))
          : ListView.builder(
        itemCount: _errors.length,
        itemBuilder: (context, index) {
          final error = _errors[index];
          return Card(
            margin:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading:
              const Icon(Icons.error_outline, color: Colors.orange),
              title: Text(error['elevator'] ?? 'Unknown Elevator'),
              subtitle: Text(error['message'] ?? 'No message'),
            ),
          );
        },
      ),
    );
  }
}
