import 'package:flutter/material.dart';

class BarnViewPage extends StatelessWidget {
  const BarnViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Barn View"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            const Text(
              "Live Tobacco Barn Feed",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                "http://192.168.1.125/capture",
                height: 350,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text("Camera Status"),
                subtitle: Text("Online"),
              ),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: Icon(Icons.eco),
                title: Text("AI Stage"),
                subtitle: Text("Coming Soon"),
              ),
            ),

            const SizedBox(height: 10),

            Card(
              child: ListTile(
                leading: Icon(Icons.analytics),
                title: Text("Confidence"),
                subtitle: Text("Coming Soon"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}