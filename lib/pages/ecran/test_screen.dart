// pages/ecran/test_screen.dart
// -------------------------------------------------------------
// test_screen.dart
// Écran de test pour vérifier la navigation et l'affichage.
// -------------------------------------------------------------
import 'package:flutter/material.dart'; // Widgets Flutter

/// Écran de test simple.
class TestScreen extends StatelessWidget {
  /// Constructeur de l'écran test.
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Affiche un message lors du build (debug)
    print('TestScreen ouvert !');
    // Scaffold : structure de base de l'écran
    return Scaffold(
      backgroundColor: Colors.green, // Fond vert pour repérer l'écran
      body: Center(
        child: Text(
          // Message de test pour vérifier la navigation
          'Écran de test - Si tu vois ça, la navigation marche',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}
