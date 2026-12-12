import 'dart:math';
import 'diffusion.dart';

/// Modèle : une émission de streaming (données et règles métier).
class Emission {
  final int id;
  final String tag; // identifiant unique pour l'animation Hero
  final String nom;
  final String chaine;
  final String image;

  const Emission({
    required this.id,
    required this.tag,
    required this.nom,
    required this.chaine,
    required this.image,
  });

  /// Génère des diffusions avec des dates aléatoires (logique métier).
  List<Diffusion> genererDiffusions({int nombre = 5}) {
    final random = Random();
    return List.generate(nombre, (i) {
      final date = DateTime(
        2023,
        random.nextInt(12) + 1,
        random.nextInt(28) + 1,
      );
      return Diffusion(numero: i + 1, date: date);
    });
  }
}