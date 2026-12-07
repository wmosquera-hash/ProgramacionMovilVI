import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/jewelry_provider.dart';
import 'screens/jewelry_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => JewelryProvider(),
      child: MaterialApp(debugShowCheckedModeBanner: false, home: JewelryScreen()),
    ),
  );
}