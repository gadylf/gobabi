import 'package:flutter/material.dart';
import 'package:gobabi/core/constants/app_colors.dart';

class HistoriqueContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        "Historique",
        style: Theme.of(context).textTheme.titleMedium!.copyWith(
          color: AppColors.primaryLight,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
