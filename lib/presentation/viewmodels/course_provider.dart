import 'package:flutter/material.dart';

class CourseProvider with ChangeNotifier {
  List<Map<String, dynamic>> paymentHistory = [
    {
      "type": "Recharge",
      "operatorImage": "assets/images/wave.png",
      "phone": "+225 0909090909",
      "amount": 1000,
      "status": "Echec",
      "date": DateTime.now(),
    },
    {
      "type": "Recharge",
      "operatorImage": "assets/images/wave.png",
      "phone": "+225 0909090909",
      "amount": 1000,
      "status": "Validé",
      "date": DateTime.now(),
    },
  ];
  // Exemple de propriétés d'une course
  String departureAddress = "Rue G37, 483";
  String? destinationAddress;
  double? price;
  String? courseStatus; // ex: "en attente", "en cours", "terminée"
  Map<String, dynamic>? operator;

  // Pour réinitialiser la course
  void resetCourse() {
    departureAddress = "Rue G37, 483";
    destinationAddress = null;
    price = null;
    courseStatus = null;
    notifyListeners();
  }

  // Pour mettre à jour le départ
  void setDeparture(String address) {
    departureAddress = address;
    notifyListeners();
  }

  // Pour mettre à jour la destination
  void setDestination(String address) {
    destinationAddress = address;
    notifyListeners();
  }

  // Pour mettre à jour le prix
  void setPrice(double value) {
    price = value;
    notifyListeners();
  }

  // Pour changer le statut de la course
  void setStatus(String status) {
    courseStatus = status;
    notifyListeners();
  }

  void setOperator(Map<String, dynamic> op) {
    operator = op;
    notifyListeners();
  }

  void addPaymentHistory(Map<String, dynamic> payment) {
    paymentHistory.insert(0, payment);
    notifyListeners();
  }
}
