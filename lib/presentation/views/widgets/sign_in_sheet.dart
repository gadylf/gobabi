import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:gobabi/app/routes/app_router.dart';
import 'package:gobabi/core/constants/app_colors.dart';

import '../../../app/theme/app_text_styles.dart';

class SignInSheet extends StatefulWidget {
  const SignInSheet({super.key});

  @override
  State<SignInSheet> createState() => _SignInSheetState();
}

class _SignInSheetState extends State<SignInSheet> {
  String selectedCountry = 'CI';
  final Map<String, Map<String, String>> countries = {
    'CI': {'name': 'Côte d\'Ivoire', 'flag': '🇨🇮', 'dial': '+225'},
    'FR': {'name': 'France', 'flag': '🇫🇷', 'dial': '+33'},
    'SN': {'name': 'Sénégal', 'flag': '🇸🇳', 'dial': '+221'},
    'ML': {'name': 'Mali', 'flag': '🇲🇱', 'dial': '+223'},
  };
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      minChildSize: 0.5,
      maxChildSize: 0.8,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.accentLight,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Text(
                  "Connexion ou inscrisption",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.textTheme.titleMedium!.copyWith(
                    color: AppColors.primaryLight,
                  ),
                ),
                Text(
                  "Nous vous enverrons un SMS pour confirmer votre numéro. Les frais\nstandards d'envoi de messages et d'échange de données s'appliquent",
                  textAlign: TextAlign.center,
                  style: AppTextStyles.textTheme.bodySmall!.copyWith(
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.grey.shade400, width: 1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 16,
                                top: 16,
                                bottom: 12,
                              ),
                              child: Text(
                                "Sélectionnez un pays",
                                style: AppTextStyles.textTheme.bodyMedium!
                                    .copyWith(color: AppColors.primaryLight),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: selectedCountry,
                                icon: Icon(
                                  TablerIcons.chevron_down,
                                  size: 18,
                                  color: Colors.grey.shade600,
                                ),
                                items:
                                    countries.entries.map((entry) {
                                      return DropdownMenuItem<String>(
                                        value: entry.key,
                                        child: Row(
                                          children: [
                                            Text(
                                              entry.value['flag']!,
                                              style: AppTextStyles
                                                  .textTheme
                                                  .titleMedium!
                                                  .copyWith(
                                                    color:
                                                        AppColors.primaryLight,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                onChanged: (value) {
                                  if (value != null) {
                                    setState(() {
                                      selectedCountry = value;
                                    });
                                  }
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Divider(
                        height: 1,
                        thickness: 1,
                        color: Colors.grey,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 16,
                          top: 12,
                          bottom: 8,
                        ),
                        child: Row(
                          children: [
                            Text(
                              countries[selectedCountry]!['dial']!,
                              style: AppTextStyles.textTheme.bodyMedium!
                                  .copyWith(color: AppColors.primaryLight),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                keyboardType: TextInputType.phone,
                                style: AppTextStyles.textTheme.bodyMedium!
                                    .copyWith(color: AppColors.primaryLight),
                                decoration: const InputDecoration(
                                  hintText: "Numéro de téléphone",
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                  isDense: true,
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 8,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRouter.otpScreen);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryLight,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                    ),
                    child: const Text("Continuer"),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
