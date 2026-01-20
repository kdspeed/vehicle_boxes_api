import 'package:flutter/material.dart';

class React3DView extends StatelessWidget {
  final String url;
  const React3DView({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text("React iframe view is available only on Flutter Web."),
    );
  }
}
