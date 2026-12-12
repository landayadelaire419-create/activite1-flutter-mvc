import 'package:flutter/material.dart';
import '../models/diffusion.dart';
import '../models/emission.dart';

/// Vue : détail d'une émission. Aucune logique métier ici.
class DetailPage extends StatelessWidget {
  final Emission emission;
  final List<Diffusion> diffusions;

  const DetailPage(
      {super.key, required this.emission, required this.diffusions});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.favorite), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Hero(
            tag: emission.tag,
            child: Image.asset(
              emission.image,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            width: double.infinity,
            color: Colors.deepPurple,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(emission.nom,
                    style: const TextStyle(fontSize: 24, color: Colors.white)),
                Text(emission.chaine,
                    style:
                        const TextStyle(fontSize: 12, color: Colors.white70)),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: diffusions
                  .map((d) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                                'Diffusion ${d.numero}  -  Date: ${d.dateFormatee}'),
                            const SizedBox(width: 8),
                            const Icon(Icons.volume_up),
                          ],
                        ),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}