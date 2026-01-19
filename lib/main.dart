import 'package:flutter/material.dart';
import 'result_page.dart';

void main() {
  runApp(const VehicleBoxesApp());
}

class VehicleBoxesApp extends StatelessWidget {
  const VehicleBoxesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Vehicle Boxes",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Page"),
      ),
      body: Center(
        child: ElevatedButton.icon(
          onPressed: () {
            // Navigate to Result Page
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ResultPage(),
              ),
            );
          },
          icon: const Icon(Icons.cloud_download),
          label: const Text("Fetch Boxes from API"),
        ),
      ),
    );
  }
}
