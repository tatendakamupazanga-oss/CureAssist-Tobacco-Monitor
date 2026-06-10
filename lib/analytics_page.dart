import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:firebase_database/firebase_database.dart';

class AnalyticsPage extends StatelessWidget {
  AnalyticsPage({super.key});

  final DatabaseReference historyRef =
      FirebaseDatabase.instance.ref().child('history');

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: historyRef.onValue,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        final data =
            (snapshot.data! as DatabaseEvent)
                .snapshot
                .value;

        if (data == null) {
          return const Center(
            child: Text("No History Data"),
          );
        }

        final history =
            Map<dynamic, dynamic>.from(data as Map);

        List<FlSpot> temperatureSpots = [];
        List<FlSpot> humiditySpots = [];

        int index = 0;

        history.forEach((key, value) {
          final record =
              Map<dynamic, dynamic>.from(value);

          double temp =
              double.parse(
                record['temperature'].toString(),
              );

          double hum =
              double.parse(
                record['humidity'].toString(),
              );

          temperatureSpots.add(
            FlSpot(index.toDouble(), temp),
          );

          humiditySpots.add(
            FlSpot(index.toDouble(), hum),
          );

          index++;
        });

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [

              const Text(
                "Temperature Trend",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              SizedBox(
                height: 250,
                child: LineChart(
                  LineChartData(
                    borderData:
                        FlBorderData(show: true),
                    lineBarsData: [
                      LineChartBarData(
                        isCurved: true,
                        spots: temperatureSpots,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                "Humidity Trend",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              SizedBox(
                height: 250,
                child: LineChart(
                  LineChartData(
                    borderData:
                        FlBorderData(show: true),
                    lineBarsData: [
                      LineChartBarData(
                        isCurved: true,
                        spots: humiditySpots,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [

                      Text(
                        "History Records",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      Text(
                        "${history.length} Records Logged",
                      ),
                    ],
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