import 'package:flutter/material.dart';
import 'controllers/emission_controller.dart';
import 'views/home_page.dart';

void main() {
  // Le contrôleur est créé ici, puis passé à la vue
  final controller = EmissionController()..loadEmissions();
  runApp(MonApplication(controller: controller));
}

class MonApplication extends StatelessWidget {
  final EmissionController controller;

  const MonApplication({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Streaming MVC',
      home: HomePage(controller: controller),
    );
  }
}