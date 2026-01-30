import 'package:flutter/material.dart';


class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Result Page")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.view_in_ar, size: 80, color: Colors.indigo),
              const SizedBox(height: 20),

              const Text(
                "3D Container Ready",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text(
                "Click below to open React 3D Viewer",
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.open_in_browser),
                  label: const Text("Open 3D Container"),
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      "/react3d",
                      arguments: "http://localhost:3000/",
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
