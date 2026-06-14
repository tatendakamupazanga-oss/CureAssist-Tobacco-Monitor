import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'stage_theme.dart';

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
print("STAGE FROM FIREBASE = ${data['stage']}");
String currentStage = data['stage'].toString();

Color stageColor = getStageColor(currentStage);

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

      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFF8B5E3C),
              Color(0xFFD4A373),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Column(
          children: [
            Text(
              "🌿 CureAssist",
              style: TextStyle(
                color: Colors.white,
                fontSize: 34,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 5),
            Text(
              "AI-Powered Tobacco Curing Monitor",
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),
         
          ],
        ),
      ),
    
  
  
             Container(
  width: double.infinity,
 padding: const EdgeInsets.symmetric(
  vertical: 20,
  horizontal: 24,
),

  decoration: BoxDecoration(
    color: stageColor,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: stageColor.withOpacity(0.3),
        blurRadius: 15,
        offset: const Offset(0, 5),
      ),
    ],
  ),

  child: Column(
    children: [
      const Text(
        "🌿 CURRENT CURING STAGE",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.5,
        ),
      ),

      const SizedBox(height: 15),

      Text(
        data['stage'].toString().toUpperCase(),
        style: const TextStyle(
          color: Colors.white,
          fontSize: 46,
          fontWeight: FontWeight.bold,
        ),
      ),
const SizedBox(height: 10),
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: const [
    Icon(
      Icons.circle,
      color: Colors.lightGreenAccent,
      size: 12,
    ),
    SizedBox(width: 8),
    Text(
      "LIVE",
      style: TextStyle(
        color: Colors.white70,
      ),
    ),
  ],
),

Text(
  "System Active",
  style: TextStyle(
    color: Colors.white70,
    fontSize: 14,
  ),
),

Container(
  padding: const EdgeInsets.symmetric(
    horizontal: 16,
    vertical: 8,
  ),
  decoration: BoxDecoration(
    color: Colors.white.withOpacity(0.15),
    borderRadius: BorderRadius.circular(30),
  ),
  child: Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(
        attention
            ? Icons.warning_amber_rounded
            : Icons.check_circle,
        color: Colors.white,
        size: 18,
      ),

      const SizedBox(width: 8),

      Text(
        attention
            ? "Attention Required"
            : "System Healthy",
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  ),
),
    ],
  ),
),   

            const SizedBox(height: 10),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(),
                childAspectRatio: 4.0,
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
