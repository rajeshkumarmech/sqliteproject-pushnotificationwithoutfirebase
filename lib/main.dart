import 'package:flutter/material.dart';
import 'package:sqlproject/apiscreen.dart';
import 'package:sqlproject/homescreen.dart';
import 'package:sqlproject/pushnotification/pushnotification.dart';

void main() {
  runApp(app());
}

class app extends StatelessWidget {
  const app({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Pushnotification(),
    );
  }
}
