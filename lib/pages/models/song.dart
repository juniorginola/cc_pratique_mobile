// pages/models/song.dart
// -------------------------------------------------------------
// song.dart
// Modèle de données pour une chanson.
// -------------------------------------------------------------
/// Représente une chanson dans l'application.
class Song {
  /// Chemin du fichier audio dans les assets.
  final String cheminAsset;

  /// Titre de la chanson.
  final String titre;

  /// Nom de l'artiste.
  final String artiste;
  // Plus tard : chemin de l'image de couverture
  // String? cheminImageCover;

  /// Constructeur pour créer une chanson.
  Song({required this.cheminAsset, required this.titre, required this.artiste});
}
