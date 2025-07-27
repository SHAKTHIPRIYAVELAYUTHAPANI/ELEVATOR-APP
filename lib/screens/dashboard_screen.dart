import 'package:flutter/material.dart';
import 'fault_screen.dart';
import 'info_screen.dart';
import 'logs_screen.dart';
import 'error_log_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Elevator Dashboard")),
      body: GridView.count(
        padding: const EdgeInsets.all(16.0),
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          _buildDashboardTile(
            context,
            title: "Faulty Elevator",
            icon: Icons.warning,
            color: Colors.red,
            screen: const FaultScreen(),
          ),
          _buildDashboardTile(
            context,
            title: "Elevator Info",
            icon: Icons.info,
            color: Colors.blue,
            screen: const InfoScreen(),
          ),
          _buildDashboardTile(
            context,
            title: "Resolved Logs",
            icon: Icons.history,
            color: Colors.green,
            screen: const LogsScreen(),
          ),
          _buildDashboardTile(
            context,
            title: "Error List",
            icon: Icons.list,
            color: Colors.orange,
            screen: const ErrorLogScreen(),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardTile(BuildContext context,
      {required String title,
        required IconData icon,
        required Color color,
        required Widget screen}) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => screen));
      },
      child: Card(
        elevation: 4,
        color: color.withOpacity(0.1),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 40, color: color),
              const SizedBox(height: 10),
              Text(title,
                  style: TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold, color: color)),
            ],
          ),
        ),
      ),
    );
  }
}
