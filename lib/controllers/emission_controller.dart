import '../models/diffusion.dart';
import '../models/emission.dart';

/// Contrôleur : coordonne le modèle et la vue.
/// Il ne contient ni widget ni Navigator.
class EmissionController {
  // Liste privée des émissions
  final List<Emission> _emissions = [];

  /// Charge les données (ici : des données simulées).
  void loadEmissions() {
    _emissions.clear();
    _emissions.addAll(const [
      Emission(
        id: 1,
        tag: 'Streaming Documentaires',
        nom: 'Documentaires',
        chaine: 'Radio 4',
        image: 'assets/images/documentaires.jpeg',
      ),
      Emission(
        id: 2,
        tag: 'Streaming Mode',
        nom: 'Tendances Mode',
        chaine: 'Radio 3',
        image: 'assets/images/mode.jpeg',
      ),
      Emission(
        id: 3,
        tag: 'Streaming Enquetes',
        nom: 'Enquêtes Criminelles',
        chaine: 'Radio 2',
        image: 'assets/images/enquetes.jpeg',
      ),
      Emission(
        id: 4,
        tag: 'Streaming Foot',
        nom: 'Match de Foot',
        chaine: 'Radio 5',
        image: 'assets/images/foot.jpeg',
      ),
      Emission(
        id: 5,
        tag: 'Streaming Meteo',
        nom: 'Streaming Météo',
        chaine: 'Radio 1',
        image: 'assets/images/meteo.jpeg',
      ),
      Emission(
        id: 6,
        tag: 'Streaming News',
        nom: 'Que des news',
        chaine: 'Radio 4',
        image: 'assets/images/news.jpeg',
      ),
    ]);
  }

  /// Retourne la liste des émissions (copie non modifiable).
  List<Emission> getEmissions() => List.unmodifiable(_emissions);

  /// Appelé quand l'utilisateur choisit une émission.
  /// Il retourne l'émission : la navigation reste dans la vue.
  Emission onEmissionSelected(Emission emission) => emission;

  /// Retourne les diffusions d'une émission (générées par le modèle).
  List<Diffusion> getDiffusions(Emission emission) {
    return emission.genererDiffusions();
  }
}