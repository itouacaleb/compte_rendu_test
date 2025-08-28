enum ShipmentStatus { toPrepare, inTransit, delivered }

class Announcement {
  final String id;
  final String originCountry;
  final String destinationCountry;
  final double maxWeightKg;
  final double pricePerKg;
  final String gp; // identifiant GP
  ShipmentStatus status;
  final int deliveredCount;
  final int canceledCount;

  Announcement({
    required this.id,
    required this.originCountry,
    required this.destinationCountry,
    required this.maxWeightKg,
    required this.pricePerKg,
    required this.gp,
    required this.status,
    required this.deliveredCount,
    required this.canceledCount,
  });
}
