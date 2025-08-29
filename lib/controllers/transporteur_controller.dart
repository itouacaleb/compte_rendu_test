// controllers/transporteur_controller.dart
import 'package:flutter/material.dart';
import 'package:mondialgp/data/models/request.dart';
import 'package:mondialgp/data/models/sender_model.dart';
import 'package:mondialgp/widgets/transporteurs%20detail/status_dialog.dart';

class TransporteurController extends ChangeNotifier {
  final BuildContext context;
  String _currentStatus = "En préparation";

  TransporteurController(this.context);

  String get currentStatus => _currentStatus;

  void navigateBack() => Navigator.of(context).pop();

  void showOptions() {
    // Implémenter la logique des options
  }

  void changeStatus(String newStatus) {
    _currentStatus = newStatus;
    notifyListeners();
  }

  TransportStats getStats() {
    return TransportStats(totalWeight: 45, totalEarnings: 135);
  }

  String getStatus() => _currentStatus;

  List<Sender> getSenders() {
    return [
      Sender(
        name: "Camille Dupont",
        weight: "5Kg",
        packageContent: "Vêtement et accessoires",
        imagePath: 'assets/images/homme.png',
      ),
      Sender(
        name: "Hélène Martin",
        weight: "12Kg",
        packageContent: "Nourritures",
        initials: "H",
      ),
      Sender(
        name: "Clara Bernard",
        weight: "3Kg",
        packageContent: "Vêtement et accessoires",
        imagePath: 'assets/images/femme.png',
      ),
    ];
  }

  List<Request> getRequests() {
    return [
      Request(
        name: "Jean Dupuis",
        weight: "8Kg",
        packageContent: "Électronique",
        destination: "Paris",
      ),
      Request(
        name: "Marie Curie",
        weight: "6Kg",
        packageContent: "Livres",
        destination: "Lyon",
      ),
    ];
  }

  // Méthode pour afficher le dialogue de changement de statut
  void showStatusDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatusDialog(
          currentStatus: _currentStatus,
          onStatusChanged: changeStatus,
        );
      },
    );
  }
}
