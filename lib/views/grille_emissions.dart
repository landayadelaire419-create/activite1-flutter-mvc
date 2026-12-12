import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';
import '../models/emission.dart';
import 'carte_emission.dart';

/// Vue : grille d'émissions. Reçoit la liste et un callback onTap.
class GrilleEmissions extends StatelessWidget {
  final List<Emission> emissions;
  final void Function(Emission) onTap;

  const GrilleEmissions(
      {super.key, required this.emissions, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: ResponsiveGridList(
        desiredItemWidth: 150,
        minSpacing: 10,
        children: emissions
            .map((e) => CarteEmission(emission: e, onTap: () => onTap(e)))
            .toList(),
      ),
    );
  }
}