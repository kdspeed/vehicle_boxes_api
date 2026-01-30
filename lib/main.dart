import 'package:flutter/material.dart';
import 'pages/calc_result_page.dart';
import 'react_3d_loader_page.dart';

void main() {
  runApp(const VehicleBoxesApp());
}

class VehicleBoxesApp extends StatelessWidget {
  const VehicleBoxesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
  debugShowCheckedModeBanner: false,
  home: const HomePage(),

  routes: {
     "/react3d": (context) {
    final args = ModalRoute.of(context)?.settings.arguments;

    final url = args is String ? args : "http://localhost:3000/";

    return React3DLoaderPage(url: url);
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
      appBar: AppBar(title: const Text("HOME")),
      body: Center(
        child: ElevatedButton(
          child: const Text("Run 3D Calculation"),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CalcResultPage(
                  vehicleId: 98,
                  boxes: [
                    {"boxId": 1, "quantity": 100},
                    {"boxId": 2, "quantity": 100},
                    {"boxId": 3, "quantity": 100},
                    {"boxId": 5, "quantity": 100},//custom
                    {"boxId": 4, "quantity": 0},  //small
                    {"boxId": 6, "quantity": 100},  //xxl  
                    {"boxId": 7, "quantity": 100},  //small weights
                    {"boxId": 8, "quantity": 50},  //small weights-0.5
                    {"boxId": 9, "quantity": 200},  //small-medium
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
