// models/request_model.dart
class Request {
  final String name;
  final String weight;
  final String packageContent;
  final String destination;

  Request({
    required this.name,
    required this.weight,
    required this.packageContent,
    required this.destination,
  });
}
