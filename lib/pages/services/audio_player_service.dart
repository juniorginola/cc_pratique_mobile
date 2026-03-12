// pages/services/audio_player_service.dart
// -------------------------------------------------------------
// audio_player_service.dart
// Service central pour gérer la lecture audio, playlist, et état du player.
// -------------------------------------------------------------
import 'package:flutter/material.dart'; // Widgets Flutter
import 'package:just_audio/just_audio.dart'; // Package audio
import '../models/song.dart'; // Modèle de chanson

/// Service qui gère la lecture audio, playlist et état du player.
class AudioPlayerService extends ChangeNotifier {
  /// Instance du player audio.
  final AudioPlayer _player = AudioPlayer();

  /// Constructeur : initialise les streams et écoute les changements.
  AudioPlayerService() {
    // Écoute les changements d'état (play/pause/completed)
    _player.playerStateStream.listen((_) {
      notifyListeners(); // Met à jour l'UI
    });

    // Met à jour la position en temps réel (seekbar avance)
    _player.positionStream.listen((_) {
      notifyListeners();
    });

    // Met à jour la durée totale
    _player.durationStream.listen((_) {
      notifyListeners();
    });

    // Fin de chanson → passe à la suivante automatiquement
    _player.processingStateStream.listen((state) {
      if (state == ProcessingState.completed) {
        next(); // Passe à la suivante quand une chanson finit
      }
    });
  }

  // Playlist et index actuel
  List<Song> _playlist = []; // Liste des chansons
  int _currentIndex = -1; // Index de la chanson actuelle

  /// Playlist actuelle
  List<Song> get playlist => _playlist;

  /// Index de la chanson en cours
  int get currentIndex => _currentIndex;

  /// Chanson en cours
  Song? get currentSong =>
      _currentIndex >= 0 && _currentIndex < _playlist.length
      ? _playlist[_currentIndex]
      : null;

  // Getters pour titre et artiste (utilisés partout dans l'UI)
  /// Titre de la chanson actuelle
  String? get titreActuel => currentSong?.titre;

  /// Artiste de la chanson actuelle
  String? get artisteActuel => currentSong?.artiste;

  /// Indique si le player est en lecture
  bool get estEnLecture => _player.playing;

  /// Position actuelle dans la chanson
  Duration get position => _player.position;

  /// Durée totale de la chanson
  Duration? get dureeTotale => _player.duration;

  /// Charge une playlist et joue directement une chanson
  Future<void> setPlaylistAndPlay({
    required List<Song> songs,
    int startIndex = 0,
  }) async {
    if (songs.isEmpty) {
      debugPrint('Playlist vide, impossible de jouer');
      return;
    }

    _playlist = songs;
    _currentIndex = startIndex.clamp(0, songs.length - 1);

    final song = _playlist[_currentIndex];
    await jouerDepuisAssets(
      cheminAsset: song.cheminAsset,
      titre: song.titre,
      artiste: song.artiste,
    );

    notifyListeners();
  }

  /// Joue la chanson suivante
  Future<void> next() async {
    if (_playlist.isEmpty) {
      debugPrint('Next impossible : playlist vide');
      return; // Sortie immédiate si vide
    }

    if (_currentIndex >= _playlist.length - 1) {
      _currentIndex = 0; // Boucle au début
    } else {
      _currentIndex++;
    }

    final song = _playlist[_currentIndex];
    await jouerDepuisAssets(
      cheminAsset: song.cheminAsset,
      titre: song.titre,
      artiste: song.artiste,
    );

    notifyListeners();
  }

  /// Joue la chanson précédente
  Future<void> previous() async {
    if (_playlist.isEmpty) {
      debugPrint('Previous impossible : playlist vide');
      return; // Sortie immédiate si vide
    }

    if (_currentIndex <= 0) {
      _currentIndex = _playlist.length - 1; // Boucle à la fin
    } else {
      _currentIndex--;
    }

    final song = _playlist[_currentIndex];
    await jouerDepuisAssets(
      cheminAsset: song.cheminAsset,
      titre: song.titre,
      artiste: song.artiste,
    );

    notifyListeners();
  }

  /// Joue une chanson depuis les assets (appelée par set/next/prev)
  Future<void> jouerDepuisAssets({
    required String cheminAsset,
    required String titre,
    required String artiste,
  }) async {
    try {
      await _player.setAsset(cheminAsset); // Charge le fichier audio
      await _player.play(); // Lance la lecture
      notifyListeners(); // Met à jour play/pause/seekbar
    } catch (e) {
      debugPrint('Erreur lecture : $e');
    }
  }

  /// Play / Pause
  Future<void> playPause() async {
    if (_player.playing) {
      await _player.pause(); // Met en pause
    } else {
      await _player.play(); // Lance la lecture
    }
    notifyListeners();
  }

  /// Seek (avancer dans la chanson)
  Future<void> avancerA(Duration position) async {
    await _player.seek(position); // Avance à la position donnée
    notifyListeners(); // Met à jour la seekbar
  }

  /// Format temps écoulé (mm:ss)
  String get positionFormatee {
    final minutes = position.inMinutes.toString().padLeft(2, '0');
    final seconds = (position.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  /// Format durée totale (mm:ss)
  String get dureeFormatee {
    if (dureeTotale == null) return '--:--';
    final minutes = dureeTotale!.inMinutes.toString().padLeft(2, '0');
    final seconds = (dureeTotale!.inSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  /// Progression 0.0 à 1.0 pour la seekbar
  double get progression {
    if (dureeTotale == null || dureeTotale!.inMilliseconds == 0) return 0.0;
    return position.inMilliseconds / dureeTotale!.inMilliseconds;
  }

  @override
  void dispose() {
    // Libère le player audio
    _player.dispose();
    super.dispose();
  }
}
