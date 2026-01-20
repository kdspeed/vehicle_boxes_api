import 'package:flutter/material.dart';
import 'result_page.dart';
import 'react_3d_loader_page.dart';
import 'package:cargo_3d_container/shared/init_cache.dart';

void main() {
   initBoxesCache();   // ✅ load stored boxes into memory cache
  runApp(const VehicleBoxesApp());
}

class VehicleBoxesApp extends StatelessWidget {
  const VehicleBoxesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Vehicle Boxes",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const HomePage(),
      routes: {
        "/result": (_) => const ResultPage(),

        "/react3d": (context) {
          final url = ModalRoute.of(context)!.settings.arguments as String?;
          return React3DLoaderPage(url: url ?? "http://localhost:3000/");
        },
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home Page")),
      body: Center(
        child: ElevatedButton.icon(
          onPressed: () => Navigator.pushNamed(context, "/result"),
          icon: const Icon(Icons.cloud_download),
          label: const Text("Fetch Boxes from API"),
        ),
      ),
    );
  }
}
