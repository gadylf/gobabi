import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:gobabi/app/routes/app_router.dart';
import 'package:gobabi/app/theme/app_text_styles.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../viewmodels/course_provider.dart';

void showAccountManagementSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => DraggableManagementAccount(),
  );
}

class DraggableManagementAccount extends StatelessWidget {
  const DraggableManagementAccount({super.key});

  @override
  Widget build(BuildContext context) {
    final paymentHistory = context.watch<CourseProvider>().paymentHistory;
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.6,
      maxChildSize: 0.95,
      expand: true,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 70),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: 100,
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                        ),
                        padding: const EdgeInsets.all(10),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Align(
                              alignment: Alignment.topLeft,
                              child: InkWell(
                                child: Icon(
                                  TablerIcons.x,
                                  color: Theme.of(context).colorScheme.surface,
                                ),
                                onTap: () => Navigator.of(context).pop(),
                              ),
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    TablerIcons.help,
                                    color:
                                        Theme.of(context).colorScheme.surface,
                                    size: 24,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    "Assistance",
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium!.copyWith(
                                      color:
                                          Theme.of(context).colorScheme.surface,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        bottom: -45,
                        left: 20,
                        child: Image.asset(
                          height: 100,
                          width: 100,
                          "assets/images/gmobileb.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      Container(
                        height: 130,
                        padding: EdgeInsets.all(15),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: AppColors.primaryLight.withValues(alpha: 0.2),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "O XOF",
                              style: AppTextStyles.textTheme.titleLarge!
                                  .copyWith(
                                    color: AppColors.primaryLight,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Powered by",
                                  style: AppTextStyles.textTheme.bodySmall,
                                ),
                                Row(
                                  children: [
                                    Container(
                                      height: 16,
                                      width: 16,
                                      color: Colors.grey,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      "Bank GO BABI",
                                      style: AppTextStyles.textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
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
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Text(
                            "Historiques",
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        color: Colors.grey[200],
                        child: Center(
                          child: Text(
                            "Aujourd'hui",
                            style: Theme.of(context).textTheme.bodySmall!
                                .copyWith(color: Colors.black),
                          ),
                        ),
                      ),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: paymentHistory.length,
                        itemBuilder: (context, index) {
                          final item = paymentHistory[index];
                          final isSuccess = item["status"] == "Validé";
                          return ListTile(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRouter.rechargeDetailScreen,
                                arguments: item,
                              );
                            },
                            contentPadding: EdgeInsets.zero,
                            leading: Image.asset(
                              item["operatorImage"],
                              fit: BoxFit.contain,
                            ),
                            title: Text(
                              item["type"],
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            subtitle: Text(
                              "De ${item["phone"]}",
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            trailing: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "${item["amount"]} XOF",
                                  style: AppTextStyles.textTheme.bodyMedium!
                                      .copyWith(
                                        color:
                                            isSuccess
                                                ? Colors.green
                                                : Colors.red,
                                      ),
                                ),
                                Text(
                                  item["status"],

                                  style: AppTextStyles.textTheme.bodySmall!
                                      .copyWith(
                                        color:
                                            isSuccess
                                                ? Colors.green
                                                : Colors.red,
                                      ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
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
