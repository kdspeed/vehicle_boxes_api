import 'dart:convert';

import 'package:flutter/material.dart';
import 'box_model.dart';
import 'box_service.dart';

import 'package:cargo_3d_container/shared/boxes_cache.dart';
import 'package:cargo_3d_container/utils/web_storage.dart';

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

  void open3DViewer(List<BoxModel> boxes) {
    final boxesJson = jsonEncode(boxes.map((b) => b.toJson()).toList());

    // ✅ Store in cache so iframe can postMessage it
    boxesJsonCache = boxesJson; 

     saveBoxesToStorage(boxesJson); //stores data in local storage

    Navigator.pushNamed(
      context,
      "/react3d",
      arguments: "http://localhost:3000/",
    );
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
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Text(
                    "Error: ${snapshot.error}",
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              ),
            );
          }

          // Empty
          final boxes = snapshot.data ?? [];
          if (boxes.isEmpty) {
            return const Center(child: Text("No data found"));
          }

          // ✅ Button + list
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.view_in_ar),
                    label: const Text("View 3D Container"),
                    onPressed: () => open3DViewer(boxes),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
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
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
