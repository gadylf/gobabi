class Address {
  final String id;
  final String label;
  final String address;
  final String? icon; // Peut être un nom d'icône ou un asset

  Address({
    required this.id,
    required this.label,
    required this.address,
    this.icon,
  });
}
