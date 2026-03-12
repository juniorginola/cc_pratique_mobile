// pages/ecran/now_playing_screen.dart
// -------------------------------------------------------------
// now_playing_screen.dart
// Écran affichant la chanson en cours de lecture.
// Permet de contrôler la lecture, voir l'artwork, le titre, l'artiste,
// et naviguer dans la chanson.
// -------------------------------------------------------------
import 'package:flutter/material.dart'; // Widgets Flutter
import 'package:google_fonts/google_fonts.dart'; // Polices personnalisées
import 'package:provider/provider.dart'; // Gestion d'état

import '../services/audio_player_service.dart'; // Service de lecture audio

/// Écran affichant la chanson en cours de lecture.
class NowPlayingScreen extends StatelessWidget {
  /// Constructeur de l'écran.
  const NowPlayingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Affiche un message lors du build (debug)
    print('NowPlayingScreen BUILD appelé !');

    // Récupère le service audio via Provider
    final playerService = Provider.of<AudioPlayerService>(context);

    // Scaffold : structure de base de l'écran
    return Scaffold(
      extendBodyBehindAppBar:
          true, // Permet d'étendre le fond derrière l'appbar
      backgroundColor: Colors.black, // Fond noir
      appBar: AppBar(
        backgroundColor: Colors.transparent, // AppBar transparente
        elevation: 0, // Pas d'ombre
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ), // Bouton retour
          onPressed: () => Navigator.pop(context), // Retour à l'écran précédent
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0), // Marge autour du contenu
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Artwork de la chanson (placeholder, cercle avec icône)
              Container(
                width: 280,
                height: 280,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[800],
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepOrangeAccent.withOpacity(0.3),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.music_note,
                  size: 140,
                  color: Colors.white54,
                ),
              ),

              const SizedBox(height: 40),

              // Titre de la chanson en cours
              Text(
                playerService.titreActuel ?? 'Aucune chanson',
                style: GoogleFonts.poppins(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),

              const SizedBox(height: 12),

              // Artiste de la chanson en cours
              Text(
                playerService.artisteActuel ?? 'Artiste inconnu',
                style: GoogleFonts.poppins(fontSize: 20, color: Colors.white70),
              ),

              const SizedBox(height: 40),

              // Barre de progression (seekbar)
              Slider(
                value: playerService.progression.clamp(
                  0.0,
                  1.0,
                ), // Position actuelle
                min: 0.0,
                max: 1.0,
                activeColor: Colors.deepOrangeAccent,
                inactiveColor: Colors.white24,
                thumbColor: Colors.deepOrangeAccent,
                onChanged: (value) {
                  // Permet d'avancer dans la chanson
                  if (playerService.dureeTotale != null) {
                    final nouvellePosition = Duration(
                      milliseconds:
                          (value * playerService.dureeTotale!.inMilliseconds)
                              .round(),
                    );
                    playerService.avancerA(nouvellePosition);
                  }
                },
              ),

              // Affiche la position actuelle et la durée totale
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      playerService.positionFormatee,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      playerService.dureeFormatee,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              // Contrôles de lecture (précédent, play/pause, suivant)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.skip_previous,
                      size: 60,
                      color: Colors.white70,
                    ),
                    onPressed: playerService.previous, // Chanson précédente
                  ),
                  const SizedBox(width: 40),
                  IconButton(
                    icon: Icon(
                      playerService.estEnLecture
                          ? Icons.pause_circle_filled
                          : Icons.play_circle_fill,
                      size: 80,
                      color: Colors.deepOrangeAccent,
                    ),
                    onPressed: playerService.playPause, // Play/Pause
                  ),
                  const SizedBox(width: 40),
                  IconButton(
                    icon: const Icon(
                      Icons.skip_next,
                      size: 60,
                      color: Colors.white70,
                    ),
                    onPressed: playerService.next, // Chanson suivante
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
