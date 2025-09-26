import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:gobabi/core/constants/app_colors.dart';
import 'package:gobabi/presentation/views/widgets/show_account_management_sheet.dart';
import 'package:provider/provider.dart';
import '../../../app/routes/app_router.dart';
import '../../viewmodels/course_provider.dart';

void showPaymentModeSheet(BuildContext context) {
  final courseProvider = Provider.of<CourseProvider>(context, listen: false);
  final paymentMethods = [
    {"image": "assets/images/orange.png", "label": "Orange Money"},
    {"image": "assets/images/momo.png", "label": "Momo"},
    {"image": "assets/images/moov.png", "label": "Moov Money"},
    {"image": "assets/images/wave.png", "label": "Wave"},
    {"image": "assets/images/visa.png", "label": "Carte de crédit prépayé"},
    {"image": "assets/images/gmobile.png", "label": "Go’2 Money"},
  ];
  int? selectedIndex = paymentMethods.indexWhere(
    (element) => element["label"] == courseProvider.operator?['label'],
  );

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.55,
        maxChildSize: 0.85,
        builder: (context, scrollController) {
          return StatefulBuilder(
            builder: (context, setState) {
              return Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, -2),
                    ),
                  ],
                ),
                padding: const EdgeInsets.fromLTRB(15, 12, 15, 0),
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 40,
                        height: 4,
                        margin: const EdgeInsets.only(bottom: 10),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      Row(
                        children: [
                          InkWell(
                            child: const Icon(
                              TablerIcons.x,
                              color: Colors.grey,
                            ),
                            onTap: () => Navigator.of(context).pop(),
                          ),
                          Expanded(
                            child: Center(
                              child: Text(
                                "Mode de paiement",
                                style: Theme.of(context).textTheme.titleMedium!
                                    .copyWith(color: AppColors.primaryLight),
                              ),
                            ),
                          ),
                          const SizedBox(width: 40),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Transactions mobiles",
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(fontWeight: FontWeight.normal),
                        ),
                      ),
                      const SizedBox(height: 10),
                      // Liste des moyens de paiement mobiles
                      ...List.generate(
                        5,
                        (i) => _PaymentTile(
                          image: paymentMethods[i]["image"]!,
                          label: paymentMethods[i]["label"]!,
                          selected: selectedIndex == i,
                          onTap: () {
                            if (i == 4) {
                              Navigator.pushNamed(
                                context,
                                AppRouter.addCardScreen,
                              );
                            } else {
                              setState(() {
                                selectedIndex = i;
                                courseProvider.setOperator(paymentMethods[i]);
                              });
                            }
                          },
                        ),
                      ),
                      const SizedBox(height: 18),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Autre compte",
                          style: Theme.of(context).textTheme.titleMedium!
                              .copyWith(fontWeight: FontWeight.normal),
                        ),
                      ),
                      const SizedBox(height: 10),
                      _PaymentTile(
                        image: paymentMethods[5]["image"]!,
                        label: paymentMethods[5]["label"]!,
                        selected: selectedIndex == 5,
                        onTap: () {
                          setState(() {
                            selectedIndex = 5;
                          });
                        },
                      ),
                      const SizedBox(height: 18),
                      // Solde et bouton gérer
                      Stack(
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              vertical: 16,
                              horizontal: 18,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryLight.withValues(
                                alpha: 0.07,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Center(
                              child: Text(
                                "0 XOF",
                                style: Theme.of(
                                  context,
                                ).textTheme.titleMedium!.copyWith(
                                  color: Colors.grey[700],
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 10,
                            top: 0,
                            bottom: 0,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: ElevatedButton(
                                onPressed: () {
                                  showAccountManagementSheet(context);
                                },
                                child: const Text("Gérer"),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      // Bouton recharger
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              AppRouter.rechargeScreen,
                            );
                          },
                          icon: const Icon(
                            TablerIcons.credit_card,
                            size: 20,
                            color: Colors.white,
                          ),
                          label: const Text("Recharger votre compte"),
                        ),
                      ),
                      const SizedBox(height: 18),
                    ],
                  ),
                ),
              );
            },
          );
        },
      );
    },
  );
}

class _PaymentTile extends StatelessWidget {
  final String image;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _PaymentTile({
    required this.image,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.asset(image, width: 36, height: 36),
      title: Text(label, style: Theme.of(context).textTheme.bodyMedium),
      trailing: AnimatedOpacity(
        opacity: selected ? 1 : 1,
        duration: Duration(milliseconds: 300),
        child: Icon(
          selected ? TablerIcons.circle_check : TablerIcons.circle,
          color: selected ? AppColors.primaryLight : Colors.grey,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 2),
      onTap: onTap,
    );
  }
}
