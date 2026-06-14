import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'firebase_options.dart';
import 'navigation_page.dart';
import 'stage_theme.dart';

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
  brightness: Brightness.light,
  primarySwatch:  Colors.green,
),

darkTheme: ThemeData(
  brightness: Brightness.dark,

  primaryColor: const Color(0xFF8B5E3C),

  scaffoldBackgroundColor: const Color(0xFF121212),

  cardColor: const Color(0xFF1E1E1E),

  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF1E1E1E),
    foregroundColor: Colors.white,
  ),
),

themeMode: ThemeMode.system,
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
  backgroundColor: Colors.brown, // Use the stage color for the AppBar
  elevation: 0,
  centerTitle: true,

  title: const Column(
    children: [

      Text(
        "🌿 CureAssist",
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),

      Text(
        "AI Tobacco Curing Monitor",
        style: TextStyle(
          fontSize: 12,
        ),
      ),
   
Text(
  "Connected to Barn",
  style: TextStyle(
    color: Colors.white70,
    fontSize: 12,
  ),
),
      ],
  ),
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

String currentStage = data['stage'].toString();

Color stageColor = getStageColor(currentStage);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [

        Container(
  padding: const EdgeInsets.all(20),

  decoration: BoxDecoration(
    color: stageColor,
    borderRadius: BorderRadius.circular(20),
  ),

  child: Column(
    children: [

      const Text(
        "CURRENT CURING STAGE",
        style: TextStyle(
          color: Colors.white,
        ),
      ),

      const SizedBox(height: 10),

      Text(
        data['stage'],
        style: const TextStyle(
          color: Colors.white,
          fontSize: 42,
          letterSpacing: 1.5,
          fontWeight: FontWeight.bold,
        ),
      ),
    ],
  ),
),
                
              dashboardCard(
                "🌡 Temperature",
                "${data['temperature']} °C",
              ),

              dashboardCard(
                "💧 Humidity",
                "${data['humidity']} %",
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
  elevation: 8,

  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(20),
  ),
      child: ListTile(
        subtitle: Text(
    value,
    style: const TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
  ),
),
      ),
    );
  }
}