// lib/models/demandeur_home_data.dart
class DemandeurHomeData {
  final String colisNumero;
  final String colisStatut;

  final String departVille;
  final String departAeroport;
  final String departDate;
  final String departImage;

  final String arriveVille;
  final String arriveAeroport;
  final String arriveDate;
  final String arriveImage;

  final String transporteurNom;
  final String transporteurImage;
  final double transporteurNote;
  final int transporteurAvis;
  final bool transporteurCertifie;

  final String contenant;
  final List<String> photos;

  DemandeurHomeData({
    required this.colisNumero,
    required this.colisStatut,
    required this.departVille,
    required this.departAeroport,
    required this.departDate,
    required this.departImage,
    required this.arriveVille,
    required this.arriveAeroport,
    required this.arriveDate,
    required this.arriveImage,
    required this.transporteurNom,
    required this.transporteurImage,
    required this.transporteurNote,
    required this.transporteurAvis,
    required this.transporteurCertifie,
    required this.contenant,
    required this.photos,
  });
}

// 🔹 Exemple de données fictives
final demandeurHomeDummy = DemandeurHomeData(
  colisNumero: "Colis N° 45095348",
  colisStatut: "En transit",

  departVille: "Dakar, Sénégal",
  departAeroport: "Aéroport International Blaise Diagne",
  departDate: "Mer. 18 Août 2025, 10:30 AM",
  departImage: "assets/images/dakar.png",

  arriveVille: "France, Paris",
  arriveAeroport: "Aéroport Paris-Charles-de-Gaulle (CDG)",
  arriveDate: "Jeu. 19 Août 2025, 17:15",
  arriveImage: "assets/images/france.png",

  transporteurNom: "Camille Dubois",
  transporteurImage: "assets/images/Frame.png",
  transporteurNote: 5,
  transporteurAvis: 12,
  transporteurCertifie: true,

  contenant: "Vêtements, cosmétiques",
  photos: ["assets/images/Frame2.png"],
);
