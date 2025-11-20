//import 'package:basic_widgets_and_layouts/widgets/columnwidgets.dart';
//import 'package:basic_widgets_and_layouts/widgets/iconwidgets.dart';
//import 'package:basic_widgets_and_layouts/widgets/rowwidgets.dart';
//import 'package:basic_widgets_and_layouts/widgets/containerwidgets.dart';
import 'package:my_app/widgets/alignwidgets.dart';
//import 'package:basic_widgets_and_layouts/widgets/marginwidgets.dart';
//import 'package:basic_widgets_and_layouts/widgets/paddingwidgets.dart';
//import 'package:basic_widgets_and_layouts/widgets/textwidgets.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const BasicLayouts());
}

class BasicLayouts extends StatelessWidget {
  const BasicLayouts({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: AlignWidget(),
      debugShowCheckedModeBanner: false,
    );
  }
}