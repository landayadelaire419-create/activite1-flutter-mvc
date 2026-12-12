import 'package:flutter/material.dart';
import '../controllers/emission_controller.dart';
import '../models/emission.dart';
import 'detail_page.dart';
import 'grille_emissions.dart';

/// Vue : page d'accueil. Elle demande les données au contrôleur.
class HomePage extends StatelessWidget {
  final EmissionController controller;

  const HomePage({super.key, required this.controller});

  void _ouvrirDetail(BuildContext context, Emission emission) {
    final choisie = controller.onEmissionSelected(emission);
    final diffusions = controller.getDiffusions(choisie);
    // La navigation est une responsabilité de la vue
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(emission: choisie, diffusions: diffusions),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        leading: IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        title: const Text(
          'Vos émissions en streaming',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.list), onPressed: () {}),
        ],
      ),
      body: GrilleEmissions(
        emissions: controller.getEmissions(),
        onTap: (e) => _ouvrirDetail(context, e),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}