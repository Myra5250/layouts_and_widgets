import 'package:flutter/material.dart';

class RowWidget extends StatelessWidget {
  const RowWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Row widget"),
      ),
      body: Row(
         mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
          Icon(Icons.home),
          Text("Home"),
          Icon(Icons.settings),
          Text("Settings")
          ],
      ),
    );
  }
}