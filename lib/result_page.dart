import 'package:flutter/material.dart';
import 'box_model.dart';
import 'box_service.dart';


class ResultPage extends StatefulWidget {
  const ResultPage({super.key});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  late Future<List<BoxModel>> boxFuture;

  @override
  void initState() {
    super.initState();
    boxFuture = BoxService.fetchBoxes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Result Page (Boxes)"),
      ),
      body: FutureBuilder<List<BoxModel>>(
        future: boxFuture,
        builder: (context, snapshot) {
          // Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // Error
          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error: ${snapshot.error}",
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          // Empty
          final boxes = snapshot.data ?? [];
          if (boxes.isEmpty) {
            return const Center(child: Text("No data found"));
          }

          // Data display
          return ListView.builder(
            itemCount: boxes.length,
            itemBuilder: (context, index) {
              final box = boxes[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(box.id.toString()),
                  ),
                  title: Text(box.boxType),
                  subtitle: Text(
                    "L: ${box.length}, B: ${box.breadth}, H: ${box.height}\nMax Weight: ${box.maxWeight}",
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
