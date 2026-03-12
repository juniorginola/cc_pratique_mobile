// pages/widgets/glass_mini_player.dart
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../services/audio_player_service.dart';
import 'glass_card.dart';
import 'seek_bar_mini.dart';
import '../ecran/test_screen.dart';

// IMPORTANT : ajuste ce chemin selon l'emplacement réel de ton fichier now_playing_screen.dart
// Exemples possibles :
// '../ecran/now_playing_screen.dart'   (si lib/ecran/)
// '../screens/now_playing_screen.dart' (si lib/screens/)
// '../now_playing_screen.dart'         (si lib/ directement)
import '../ecran/now_playing_screen.dart';

class GlassMiniPlayer extends StatelessWidget {
  const GlassMiniPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    final playerService = Provider.of<AudioPlayerService>(context);

    // DEBUG MASSIF : on print TOUT à chaque rebuild
    print('--- GlassMiniPlayer RECONSTRUIT ---');
    print('currentSong: ${playerService.currentSong?.titre ?? "null"}');
    print('estEnLecture: ${playerService.estEnLecture}');
    print('playlist length: ${playerService.playlist.length}');
    print('titreActuel: ${playerService.titreActuel ?? "null"}');
    print('---');

    // VERSION TEST : on affiche TOUJOURS le mini-player une fois qu'une chanson a été lancée
    // (on supprime la condition pour forcer l'affichage et voir si c'est ça le blocage)
    // Si tu veux remettre la condition plus tard, remets : if (playerService.currentSong == null) return SizedBox.shrink();

    return Material(
      // ← Material aide pour les taps et ripple
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        splashColor: Colors.deepOrangeAccent.withOpacity(0.6),
        highlightColor: Colors.deepOrangeAccent.withOpacity(0.4),

        onTap: () {
          print('TAP sur mini-player → tentative ouverture Now Playing');

          try {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (ctx) {
                  print('Construction de NowPlayingScreen...');
                  return const NowPlayingScreen();
                },
              ),
            );
            print('Navigator.push exécuté OK');
          } catch (e, stack) {
            print('ERREUR FATALE Navigator.push : $e');
            print('Stack trace : $stack');
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Erreur ouverture Now Playing : $e'),
                // backgroundColor: Colors.red,
              ),
            );
          }
        },

        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: GlassCard(
            height: 140,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  ClipOval(
                    child: Container(
                      width: 54,
                      height: 54,
                      color: Colors.grey[800],
                      child: const Icon(
                        Icons.music_note,
                        size: 30,
                        color: Colors.white54,
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          playerService.titreActuel ?? 'Aucune chanson',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          playerService.artisteActuel ??
                              'Sélectionne une chanson',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.white70,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),

                        const SizedBox(height: 4),

                        SeekBarMini(
                          progression: playerService.progression,
                          tempsEcoule: playerService.positionFormatee,
                          tempsTotal: playerService.dureeFormatee,
                          onChanged: (value) {
                            if (playerService.dureeTotale != null) {
                              final nouvellePosition = Duration(
                                milliseconds:
                                    (value *
                                            playerService
                                                .dureeTotale!
                                                .inMilliseconds)
                                        .round(),
                              );
                              playerService.avancerA(nouvellePosition);
                            }
                          },
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    icon: Icon(
                      playerService.estEnLecture
                          ? Icons.pause_circle_filled
                          : Icons.play_circle_fill,
                      size: 44,
                      color: Colors.deepOrangeAccent,
                    ),
                    onPressed: () {
                      print('Bouton pause/play tapé');
                      playerService.playPause();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
