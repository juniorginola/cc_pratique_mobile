// -------------------------------------------------------------
// main.dart
// Point d'entrée de l'application VenantVibes.
// Initialise le Provider pour le service audio et lance l'app.
// -------------------------------------------------------------
import 'package:flutter/material.dart'; // Widgets Flutter
import 'package:google_fonts/google_fonts.dart'; // Polices personnalisées
import 'package:provider/provider.dart'; // Gestion d'état
import 'pages/services/audio_player_service.dart'; // Service de lecture audio
import 'pages/ecran/splash_screen.dart'; // Écran de démarrage

/// Fonction principale : lance l'application.
void main() {
  runApp(
    // ChangeNotifierProvider : fournit le service audio à toute l'app
    ChangeNotifierProvider(
      create: (_) => AudioPlayerService(), // Instance du service audio
      child: const VenantVibesApp(), // Widget racine de l'app
    ),
  );
}

/// Widget racine de l'application.
class VenantVibesApp extends StatelessWidget {
  /// Constructeur du widget principal.
  const VenantVibesApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp : configuration globale de l'app
    return MaterialApp(
      title: 'VenantVibes', // Nom de l'app
      debugShowCheckedModeBanner: false, // Désactive le bandeau debug
      theme: ThemeData(
        brightness: Brightness.dark, // Thème sombre
        scaffoldBackgroundColor: Colors.black, // Fond noir
        textTheme: GoogleFonts.poppinsTextTheme(), // Police Poppins
      ),
      home: SplashScreen(), // Écran de démarrage
    );
  }
}
