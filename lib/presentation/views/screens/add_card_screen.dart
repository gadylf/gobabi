import 'package:flutter/material.dart';
import 'package:gobabi/app/theme/app_text_styles.dart';

import '../../../app/routes/app_router.dart';
import '../widgets/bank_card_widget.dart';

class AddCardScreen extends StatefulWidget {
  const AddCardScreen({super.key});

  @override
  State<AddCardScreen> createState() => _AddCardScreenState();
}

class _AddCardScreenState extends State<AddCardScreen> {
  final ownerController = TextEditingController();
  final cardNumberController = TextEditingController();
  final expiryController = TextEditingController();
  final cvvController = TextEditingController();

  bool get isFormValid =>
      ownerController.text.trim().isNotEmpty &&
      cardNumberController.text.trim().isNotEmpty &&
      expiryController.text.trim().isNotEmpty &&
      cvvController.text.trim().isNotEmpty;

  void _onFieldChanged() {
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    ownerController.addListener(_onFieldChanged);
    cardNumberController.addListener(_onFieldChanged);
    expiryController.addListener(_onFieldChanged);
    cvvController.addListener(_onFieldChanged);
  }

  @override
  void dispose() {
    ownerController.dispose();
    cardNumberController.dispose();
    expiryController.dispose();
    cvvController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ajouter une carte")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BankCardWidget(), const SizedBox(height: 28),
            // Nom du titulaire
            Text("Nom du titulaire", style: AppTextStyles.textTheme.bodyMedium),
            const SizedBox(height: 8),
            TextField(
              controller: ownerController,
              decoration: InputDecoration(hintText: "Owner’ name"),
            ),
            const SizedBox(height: 18),
            // Numéro de la carte
            Text(
              "Numéro de la carte",
              style: AppTextStyles.textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: cardNumberController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: "********************"),
            ),
            const SizedBox(height: 18),
            // Date d'expiration et CVV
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
                        keyboardType: TextInputType.number,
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
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(hintText: "000"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: !isFormValid ? Colors.grey.shade300 : null,
                ),
                onPressed:
                    isFormValid
                        ? () {
                          Navigator.pushNamed(
                            context,
                            AppRouter.cardSuccessScreen,
                          );
                        }
                        : null,
                child: Text(
                  "Enregistrer",
                  style:
                      !isFormValid
                          ? AppTextStyles.textTheme.bodyMedium!.copyWith(
                            color: Colors.grey,
                          )
                          : null,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
