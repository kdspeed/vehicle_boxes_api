import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'react_3d_view/react_3d_view.dart';

class React3DLoaderPage extends StatelessWidget {
  final String url;
  const React3DLoaderPage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("React 3D Loader")),
      body: kIsWeb
          ? React3DView(url: url)
          : const Center(
              child: Text(
                "React 3D loader works on Flutter Web.\n\nRun:\nflutter run -d chrome",
                textAlign: TextAlign.center,
              ),
            ),
    );
  }
}
