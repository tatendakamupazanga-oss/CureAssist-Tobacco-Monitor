import 'package:flutter/material.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [

        AlertCard(
          icon: Icons.warning,
          title: "High Temperature",
          message: "Temperature exceeded 40°C",
          time: "10 Jun 2026 20:15",
        ),

        AlertCard(
          icon: Icons.water_drop,
          title: "Low Humidity",
          message: "Humidity dropped below 60%",
          time: "10 Jun 2026 20:18",
        ),

        AlertCard(
          icon: Icons.check_circle,
          title: "System Normal",
          message: "Conditions restored",
          time: "10 Jun 2026 20:25",
        ),
      ],
    );
  }
}

class AlertCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String time;

  const AlertCard({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, size: 35),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          "$message\n$time",
        ),
      ),
    );
  }
}