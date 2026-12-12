/// Modèle : une diffusion d'une émission (numéro + date).
class Diffusion {
  final int numero;
  final DateTime date;

  const Diffusion({required this.numero, required this.date});

  /// Date lisible, par exemple 2023-9-28
  String get dateFormatee => '${date.year}-${date.month}-${date.day}';
}