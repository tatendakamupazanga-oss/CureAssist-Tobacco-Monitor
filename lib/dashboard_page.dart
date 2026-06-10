import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  final DatabaseReference barnRef =
      FirebaseDatabase.instance.ref().child('barn');

  Color getTemperatureColor(double temp) {
    if (temp > 40) {
      return Colors.red;
    } else if (temp >= 30) {
      return Colors.orange;
    }
    return Colors.green;
  }

  Color getHumidityColor(double humidity) {
    if (humidity < 60 || humidity > 80) {
      return Colors.red;
    }
    return Colors.green;
  }

  Widget metricCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 40,
              color: color,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: barnRef.onValue,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final data =
            (snapshot.data! as DatabaseEvent).snapshot.value
                as Map<dynamic, dynamic>;

        final temp =
            double.parse(data['temperature'].toString());

        final humidity =
            double.parse(data['humidity'].toString());

        final bool attention =
            temp > 40 ||
            humidity < 60 ||
            humidity > 80;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Card(
                color: attention
                    ? Colors.red.shade100
                    : Colors.green.shade100,
                child: ListTile(
                  leading: Icon(
                    attention
                        ? Icons.warning
                        : Icons.check_circle,
                    color: attention
                        ? Colors.red
                        : Colors.green,
                  ),
                  title: Text(
                    attention
                        ? "Attention Required"
                        : "System Healthy",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(),
                childAspectRatio: 3.1,
                children: [
                  metricCard(
                    "Temperature",
                    "${temp.toStringAsFixed(1)} °C",
                    Icons.thermostat,
                    getTemperatureColor(temp),
                  ),

                  metricCard(
                    "Humidity",
                    "${humidity.toStringAsFixed(1)} %",
                    Icons.water_drop,
                    getHumidityColor(humidity),
                  ),

                  metricCard(
                    "Fan",
                    data['fanStatus'] ? "ON" : "OFF",
                    Icons.air,
                    data['fanStatus']
                        ? Colors.green
                        : Colors.grey,
                  ),

                  metricCard(
                    "Heater",
                    data['heaterStatus'] ? "ON" : "OFF",
                    Icons.local_fire_department,
                    data['heaterStatus']
                        ? Colors.orange
                        : Colors.grey,
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Card(
                elevation: 5,
                child: ListTile(
                  leading: const Icon(
                    Icons.eco,
                    color: Colors.green,
                  ),
                  title: const Text("Current Stage"),
                  subtitle: Text(
                    data['stage'],
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Card(
                elevation: 5,
                child: ListTile(
                  leading: const Icon(
                    Icons.psychology,
                    color: Colors.blue,
                  ),
                  title: const Text("AI Recommendation"),
                  subtitle: Text(
                    temp > 40
                        ? "Temperature is too high. Increase ventilation."
                        : humidity < 60
                            ? "Humidity is low. Check moisture retention."
                            : "Environmental conditions are acceptable.",
                  ),
                ),
              ),
    

              const SizedBox(height: 10),

              Card(
                elevation: 5,
                child: ListTile(
                  leading: const Icon(Icons.battery_full),
                  title: const Text("Battery Voltage"),
                  subtitle: Text(
                    "${data['batteryVoltage']} V",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}   
