// models/sender_model.dart
class Sender {
  final String name;
  final String weight;
  final String packageContent;
  final String? imagePath;
  final String? initials;

  Sender({
    required this.name,
    required this.weight,
    required this.packageContent,
    this.imagePath,
    this.initials,
  });
}

// models/transport_stats.dart
class TransportStats {
  final int totalWeight;
  final double totalEarnings;

  TransportStats({required this.totalWeight, required this.totalEarnings});
}
