import 'package:flutter/material.dart';
import 'package:flutter_cube/flutter_cube.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("3D Load Result"),
      ),
      body: Center(
        child: Cube(
          onSceneCreated: (Scene scene) {
            scene.world.add(
              Object(
                fileName: 'assets/models/container.obj',
                scale: Vector3(5.0, 2.0, 2.5), // container shape
                position: Vector3(0, 0, 0),
              ),
            );

            scene.camera.zoom = 10;
          },
        ),
      ),
    );
  }
}
