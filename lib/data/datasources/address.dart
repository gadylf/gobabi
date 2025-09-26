import '../models/address_model.dart';

final List<Address> mockAddresses = [
  Address(
    id: '1',
    label: 'Domicile',
    address: 'Rue G37, 483 Cocody, Abidjan',
    icon: 'home', // ou un asset si tu préfères
  ),
  Address(
    id: '2',
    label: 'Travail',
    address: 'Immeuble Alpha, Plateau, Abidjan',
    icon: 'work',
  ),
  Address(
    id: '3',
    label: 'Ecole',
    address: 'Lycée Moderne, Yopougon, Abidjan',
    icon: 'school',
  ),
];
