import 'package:flutter/material.dart';

import '../../../app/theme/app_text_styles.dart';
import '../widgets/bank_card_widget.dart';

class CardDetailScreen extends StatelessWidget {
  const CardDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ownerController = TextEditingController(text: "AHETO Da Yawa Livlic");
    final cardNumberController = TextEditingController(
      text: "**** **** **** ****",
    );
    final expiryController = TextEditingController(text: "08/29");
    final cvvController = TextEditingController(text: "146");

    return Scaffold(
      appBar: AppBar(title: const Text("Détails de la carte")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BankCardWidget(
              ownerName: ownerController.text,
              expiryDate: expiryController.text,
            ),
            const SizedBox(height: 28),
            Text("Nom du titulaire", style: AppTextStyles.textTheme.bodyMedium),
            const SizedBox(height: 8),
            TextField(
              controller: ownerController,
              readOnly: true,
              decoration: InputDecoration(
                hintText: "Owner’ name",
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              "Numéro de la carte",
              style: AppTextStyles.textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: cardNumberController,
              readOnly: true,
              decoration: InputDecoration(hintText: "********************"),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Date d’expiration",
                        style: AppTextStyles.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: expiryController,
                        readOnly: true,
                        decoration: InputDecoration(hintText: "MM/AA"),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("CVV", style: AppTextStyles.textTheme.bodyMedium),
                      const SizedBox(height: 8),
                      TextField(
                        controller: cvvController,
                        readOnly: true,
                        decoration: InputDecoration(hintText: "000"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Bouton modifier la carte
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Modifier la carte"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
