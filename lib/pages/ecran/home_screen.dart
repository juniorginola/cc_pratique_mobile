// pages/ecran/home_screen.dart
// -------------------------------------------------------------
// home_screen.dart
// Écran principal de l'application musicale VenantVibes.
// Affiche la liste des chansons, permet de lancer la playlist,
// et affiche le mini-player en bas de l'écran.
// -------------------------------------------------------------
import 'package:flutter/material.dart'; // Widgets Flutter
import 'package:provider/provider.dart'; // Gestion d'état
import 'package:google_fonts/google_fonts.dart'; // Polices personnalisées

import '../services/audio_player_service.dart'; // Service de lecture audio
import '../widgets/glass_card.dart'; // Carte effet glass
import '../widgets/glass_mini_player.dart'; // Mini-player effet glass
import '../models/song.dart'; // Modèle de chanson

/// Écran principal affichant la liste des chansons et le mini-player.
class HomeScreen extends StatelessWidget {
  /// Constructeur de l'écran principal.
  HomeScreen({super.key});

  /// Liste des chansons disponibles dans l'application.
  /// Chaque chanson est définie par son chemin, titre et artiste.
  final List<Song> mesChansons = [
    Song(
      cheminAsset: 'assets/audio/bestfriend.mp3',
      titre: 'Best Friend',
      artiste: '50 Cent',
    ),
    Song(
      cheminAsset: 'assets/audio/candy.mp3',
      titre: 'Candy Shop',
      artiste: '50 Cent ft. Olivia',
    ),
    Song(
      cheminAsset: 'assets/audio/manymen.mp3',
      titre: 'Many Men (Wish Death)',
      artiste: '50 Cent',
    ),
    Song(
      cheminAsset: 'assets/audio/birthday.mp3',
      titre: 'It\'s Your Birthday',
      artiste: '50 Cent',
    ),
    Song(
      cheminAsset: 'assets/audio/lonely.mp3',
      titre: 'Lonely At The Top',
      artiste: 'Asake',
    ),
    Song(
      cheminAsset: 'assets/audio/avant.mp3',
      titre: 'Avant qu\'elle parte',
      artiste: 'Lomepal',
    ),
    Song(
      cheminAsset: 'assets/audio/fire.mp3',
      titre: 'Fire',
      artiste: 'Ayo & Youssoupha',
    ),
    Song(
      cheminAsset: 'assets/audio/bio.mp3',
      titre: 'BB BIO',
      artiste: 'Bad Nova',
    ),
    Song(
      cheminAsset: 'assets/audio/barbare.mp3',
      titre: 'Barbare Révolté',
      artiste: 'Unknown / Local',
    ),
    Song(
      cheminAsset: 'assets/audio/moi.mp3',
      titre: 'C\'est tout moi',
      artiste: 'Black M',
    ),
    Song(
      cheminAsset: 'assets/audio/deranger.mp3',
      titre: 'Déranger',
      artiste: 'Unknown / Local',
    ),
    Song(
      cheminAsset: 'assets/audio/wild.mp3',
      titre: 'Wild Thoughts',
      artiste: 'DJ Khaled ft. Rihanna & Bryson Tiller',
    ),
    Song(
      cheminAsset: 'assets/audio/eternite.mp3',
      titre: 'Éternité',
      artiste: 'Fally Ipupa',
    ),
    Song(
      cheminAsset: 'assets/audio/mh.mp3',
      titre: 'MH',
      artiste: 'Fally Ipupa',
    ),
    Song(
      cheminAsset: 'assets/audio/thermis.mp3',
      titre: 'Thémistocle',
      artiste: 'GIMS',
    ),
    Song(
      cheminAsset: 'assets/audio/all.mp3',
      titre: 'All Of Me',
      artiste: 'John Legend',
    ),
    Song(
      cheminAsset: 'assets/audio/secret.mp3',
      titre: 'Secret Africain',
      artiste: 'Magic System',
    ),
    Song(
      cheminAsset: 'assets/audio/triller.mp3',
      titre: 'Thriller',
      artiste: 'Michael Jackson',
    ),
    Song(
      cheminAsset: 'assets/audio/nat1.mp3',
      titre: 'Grief And Sorrow',
      artiste: 'Naruto OST',
    ),
    Song(
      cheminAsset: 'assets/audio/nat2.mp3',
      titre: 'Opening 11 - Assault Rock',
      artiste: 'Naruto Shippuden',
    ),
    Song(
      cheminAsset: 'assets/audio/nat3.mp3',
      titre: 'Opening 14 - Size of the Moon',
      artiste: 'Naruto Shippuden',
    ),
    Song(
      cheminAsset: 'assets/audio/nat4.mp3',
      titre: 'Opening 3 - Blue Bird',
      artiste: 'Naruto Shippuden',
    ),
    Song(
      cheminAsset: 'assets/audio/nat5.mp3',
      titre: 'Opening 5 - Hotaru no Hikari',
      artiste: 'Naruto Shippuden',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Scaffold : structure de base de l'écran
    return Scaffold(
      body: Stack(
        children: [
          // Fond gradient vibrant pour un effet visuel moderne
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.fromARGB(255, 128, 107, 107), // Couleurs personnalisées
                  Color.fromARGB(255, 77, 58, 48),
                  Color.fromARGB(255, 71, 69, 75),
                  Color.fromARGB(255, 35, 29, 48),
                ],
              ),
            ),
          ),

          // SafeArea : évite les zones non utilisables (notch, barre de statut)
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20), // Marge autour du contenu
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Titre principal de l'application
                  Text(
                    'VenantVibes',
                    style: GoogleFonts.poppins(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Bouton pour jouer toute la playlist
                  ElevatedButton(
                    onPressed: () {
                      // Récupère le service audio et lance la playlist complète
                      final player = Provider.of<AudioPlayerService>(
                        context,
                        listen: false,
                      );
                      player.setPlaylistAndPlay(
                        songs: mesChansons,
                        startIndex: 0, // joue la première chanson
                      );
                    },
                    child: const Text('▶️ Jouer toute la playlist (test)'),
                  ),

                  const SizedBox(
                    height: 30,
                  ), // Espace pour une future section "Pour toi"
                  // Sous-titre pour la liste de chansons
                  const Text(
                    'Mes Sons',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Affiche le nombre de chansons chargées
                  Text(
                    'Nombre de chansons : ${mesChansons.length}',
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.yellowAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Liste des chansons avec ListView.builder
                  ListView.builder(
                    shrinkWrap: true, // Permet d'intégrer dans le scroll
                    physics:
                        const NeverScrollableScrollPhysics(), // Désactive le scroll interne
                    itemCount: mesChansons.length,
                    itemBuilder: (context, index) {
                      final song = mesChansons[index]; // Récupère la chanson
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: GlassCard(
                          height: 80,
                          child: InkWell(
                            // InkWell : effet ripple au clic
                            onTap: () {
                              // Lance la chanson sélectionnée et toute la playlist
                              final player = Provider.of<AudioPlayerService>(
                                context,
                                listen: false,
                              );
                              player.setPlaylistAndPlay(
                                songs: mesChansons,
                                startIndex: index, // démarre à l'index cliqué
                              );
                              // Optionnel : ouvrir le grand player
                              // Navigator.push(context, MaterialPageRoute(builder: (_) => const NowPlayingScreen()));
                            },
                            borderRadius: BorderRadius.circular(
                              24,
                            ), // Effet ripple rond
                            child: ListTile(
                              tileColor: Colors.black.withOpacity(
                                0.2,
                              ), // Couleur de fond
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Container(
                                  width: 50,
                                  height: 50,
                                  color: Colors.grey[800],
                                  child: const Icon(
                                    Icons.music_note,
                                    color: Colors.white54,
                                  ),
                                ),
                              ),
                              // Titre de la chanson
                              title: Text(
                                song.titre,
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              // Artiste de la chanson
                              subtitle: Text(
                                song.artiste,
                                style: GoogleFonts.poppins(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                              trailing: const Icon(
                                Icons.play_arrow,
                                color: Colors.deepOrangeAccent,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(
                    height: 220,
                  ), // Espace en bas pour le mini-player
                ],
              ),
            ),
          ),

          // Mini-player en bas de l'écran
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: GlassMiniPlayer(), // Widget mini-player
          ),
        ],
      ),
    );
  }
}
