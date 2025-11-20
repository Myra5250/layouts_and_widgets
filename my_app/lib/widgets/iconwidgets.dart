import 'package:flutter/material.dart';

class IconWidget extends StatelessWidget {
  const IconWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Icon Widget"),
      ),
      body: Icon(
        Icons.phone,
        size: 40,
        color: Colors.blue,
      ),
    );
  }
}