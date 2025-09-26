import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../app/routes/app_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../viewmodels/course_provider.dart';

void showOperatorBottomSheet(
  BuildContext context, {
  int? selectedIndex,
  bool? isRechargeScreen,
}) {
  final operators = [
    {"image": "assets/images/orange.png", "label": "Orange Money"},
    {"image": "assets/images/momo.png", "label": "Momo"},
    {"image": "assets/images/moov.png", "label": "Moov Money"},
    {"image": "assets/images/wave.png", "label": "Wave"},
  ];

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      final courseProvider = Provider.of<CourseProvider>(context);
      int? selected = operators.indexWhere(
        (element) => element["label"] == courseProvider.operator?['label'],
      );

      return StatefulBuilder(
        builder: (context, setState) {
          return Container(
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Text(
                  "Opérateur",
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: AppColors.primaryLight,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 18),
                ...List.generate(operators.length, (i) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Image.asset(
                      operators[i]["image"]!,
                      width: 36,
                      height: 36,
                    ),
                    title: Text(operators[i]["label"]!),
                    trailing: Radio<int>(
                      value: i,
                      groupValue: selected,
                      activeColor: AppColors.primaryLight,
                      onChanged: (val) {
                        setState(() => selected = val!);
                      },
                    ),
                    onTap: () {
                      setState(() {
                        selected = i;
                      });
                      courseProvider.setOperator(operators[i]);
                      Navigator.of(context).pop();
                      if (isRechargeScreen!) {
                        Navigator.pushNamed(
                          context,
                          AppRouter.operatorScreen,
                          arguments: operators[i],
                        );
                      }
                    },
                  );
                }),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text("Annuler"),
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
  );
}
