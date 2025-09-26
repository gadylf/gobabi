import 'package:flutter/material.dart';
import 'package:gobabi/app/theme/app_text_styles.dart';

class RechargeDetailScreen extends StatelessWidget {
  final Map<String, dynamic> recharge;

  const RechargeDetailScreen({super.key, required this.recharge});

  @override
  Widget build(BuildContext context) {
    final isSuccess = recharge["status"] == "Validé";
    return Scaffold(
      appBar: AppBar(title: const Text("Détails")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        child: Column(
          children: [
            Image.asset(
              recharge["operatorImage"],
              fit: BoxFit.cover,
              width: 64,
              height: 64,
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Montant rechargé",
                    style: AppTextStyles.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "${recharge["amount"]} XOF",
                    style: AppTextStyles.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "ID de transaction",
                        style: AppTextStyles.textTheme.bodySmall,
                      ),
                      Text(
                        recharge["transactionId"] ?? "43758495 U 373457T",
                        style: AppTextStyles.textTheme.bodySmall!.copyWith(
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              color: Colors.grey[200],
              child: Center(
                child: Text(
                  "Détail de la transaction",
                  style: AppTextStyles.textTheme.bodySmall!.copyWith(
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Détails
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Statut", style: AppTextStyles.textTheme.bodySmall),
                Text(
                  recharge["status"],
                  style: AppTextStyles.textTheme.bodySmall!.copyWith(
                    color: isSuccess ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Date", style: AppTextStyles.textTheme.bodySmall),
                Text(
                  recharge["date"] != null
                      ? "${recharge["date"].day.toString().padLeft(2, '0')}/${recharge["date"].month.toString().padLeft(2, '0')}/${recharge["date"].year}"
                      : "",
                  style: AppTextStyles.textTheme.bodySmall!.copyWith(
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Ancien solde", style: AppTextStyles.textTheme.bodySmall),
                Text(
                  "0 FCFA",
                  style: AppTextStyles.textTheme.bodySmall!.copyWith(
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Nouveau solde", style: AppTextStyles.textTheme.bodySmall),
                Text(
                  "${recharge["amount"]} FCFA",
                  style: AppTextStyles.textTheme.bodySmall!.copyWith(
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
