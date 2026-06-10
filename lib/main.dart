import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'firebase_options.dart';
import 'navigation_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tobacco Monitor',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: NavigationPage(),
    );
  }

}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    DatabaseReference barnRef =
        FirebaseDatabase.instance.ref().child('barn');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tobacco Curing Dashboard'),
      ),
      body: StreamBuilder(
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

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [

              dashboardCard(
                "🌡 Temperature",
                "${data['temperature']} °C",
              ),

              dashboardCard(
                "💧 Humidity",
                "${data['humidity']} %",
              ),

              dashboardCard(
                "🍂 Current Stage",
                "${data['stage']}",
              ),

              dashboardCard(
                "🌀 Fan Status",
                data['fanStatus'] ? "ON" : "OFF",
              ),

              dashboardCard(
                "🔥 Heater Status",
                data['heaterStatus'] ? "ON" : "OFF",
              ),

              dashboardCard(
                "🔋 Battery Voltage",
                "${data['batteryVoltage']} V",
              ),
            ],
          );
        },
      ),
    );
  }

  Widget dashboardCard(String title, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 4,
      child: ListTile(
        title: Text(title),
        subtitle: Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}