import 'package:flutter/material.dart';
import 'package:matematix/menu_screen.dart';

void main() {
  runApp(
    MaterialApp(
      title: 'Matematix',
      theme: ThemeData.dark(),
      home: const ChartsMenuScreen(),
      debugShowCheckedModeBanner: false,
    ),
  );
}
