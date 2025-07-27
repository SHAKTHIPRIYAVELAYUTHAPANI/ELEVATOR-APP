import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class InfoScreen extends StatefulWidget {
  const InfoScreen({super.key});

  @override
  State<InfoScreen> createState() => _InfoScreenState();
}

class _InfoScreenState extends State<InfoScreen> {
  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref('elevator_info');

  Map<String, dynamic> elevatorInfo = {};
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchElevatorInfo();
  }

  void fetchElevatorInfo() async {
    final snapshot = await _dbRef.get();
    if (snapshot.exists) {
      setState(() {
        elevatorInfo = Map<String, dynamic>.from(snapshot.value as Map);
        isLoading = false;
      });
    } else {
      setState(() {
        elevatorInfo = {};
        isLoading = false;
      });
    }
  }

  void showAddElevatorDialog() {
    final _nameController = TextEditingController();
    final _locationController = TextEditingController();
    final _lastServiceController = TextEditingController();
    final _technicianController = TextEditingController();
    final _capacityController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Elevator'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(labelText: 'Elevator Name'),
                ),
                TextField(
                  controller: _locationController,
                  decoration: const InputDecoration(labelText: 'Location'),
                ),
                TextField(
                  controller: _lastServiceController,
                  decoration: const InputDecoration(labelText: 'Last Service Date (YYYY-MM-DD)'),
                ),
                TextField(
                  controller: _technicianController,
                  decoration: const InputDecoration(labelText: 'Technician Contact'),
                ),
                TextField(
                  controller: _capacityController,
                  decoration: const InputDecoration(labelText: 'Capacity'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                String name = _nameController.text.trim();
                String location = _locationController.text.trim();
                String lastService = _lastServiceController.text.trim();
                String technician = _technicianController.text.trim();
                String capacity = _capacityController.text.trim();

                if (name.isNotEmpty &&
                    location.isNotEmpty &&
                    lastService.isNotEmpty &&
                    technician.isNotEmpty &&
                    capacity.isNotEmpty) {
                  await _dbRef.child(name).set({
                    'location': location,
                    'last_service_date': lastService,
                    'technician_contact': technician,
                    'capacity': capacity,
                  });

                  fetchElevatorInfo(); // Refresh list
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Elevator Info'),
        backgroundColor: Colors.blueAccent,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : elevatorInfo.isEmpty
          ? const Center(child: Text('No elevator info available.'))
          : ListView.builder(
        itemCount: elevatorInfo.length,
        itemBuilder: (context, index) {
          final elevatorName = elevatorInfo.keys.elementAt(index);
          final data = Map<String, dynamic>.from(elevatorInfo[elevatorName]);

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            elevation: 4,
            child: ListTile(
              title: Text(
                elevatorName,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("📍 Location: ${data['location']}"),
                  Text("🛠️ Last Serviced: ${data['last_service_date']}"),
                  Text("👷 Technician: ${data['technician_contact']}"),
                  Text("⚖️ Capacity: ${data['capacity']}"),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddElevatorDialog,
        child: const Icon(Icons.add),
        backgroundColor: Colors.blueAccent,
        tooltip: 'Add Elevator',
      ),
    );
  }
}
