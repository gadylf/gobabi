import 'package:flutter/material.dart';

void showTarifInfoDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder:
        (context) => Dialog(
          insetPadding: EdgeInsets.all(10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Les tarifs varient selon la demande, la circulation et la météo.\nEn effet, vue le nombre limité de chauffeurs, N.Taxi assurent que tous les utilisateurs aient la possibilité de partir quand ils le souhaitent.",
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: Colors.grey[800],
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 22),
                // Tarif normal
                _TarifRow(
                  icon: "assets/images/taxi.png",
                  badge: "assets/images/tn.png",
                  title: "Tarif normal",
                  titleColor: Color(0xFF7C4DFF),
                  description:
                      "Il y a plusieurs taxis disponibles et prêts pour des course.",
                ),
                const SizedBox(height: 10),
                // Tarif moins élevé
                _TarifRow(
                  icon: "assets/images/taxi.png",
                  badge: "assets/images/tme.png",
                  title: "Tarif moins élevé",
                  titleColor: Color(0xFF7C4DFF),
                  description:
                      "Le nombre de taxis disponibles est inférieur à la demande.",
                ),
                const SizedBox(height: 10),
                // Tarif élevé
                _TarifRow(
                  icon: "assets/images/taxi.png",
                  badge: "assets/images/te.png",
                  title: "Tarif élevé",
                  titleColor: Color(0xFF7C4DFF),
                  description:
                      "Les commandes affluent que de taxis disponibles.",
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text("OK j’ai compris"),
                  ),
                ),
              ],
            ),
          ),
        ),
  );
}

class _TarifRow extends StatelessWidget {
  final String icon;
  final String badge;
  final String title;
  final Color titleColor;
  final String description;

  const _TarifRow({
    required this.icon,
    required this.badge,
    required this.title,
    required this.titleColor,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: titleColor.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(30),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      child: Row(
        children: [
          Row(
            children: [
              Image.asset(icon),
              const SizedBox(width: 5),
              Image.asset(badge),
            ],
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall!.copyWith(color: titleColor),
              ),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.6,
                child: Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
