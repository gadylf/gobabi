import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class CarTypeSelector extends StatefulWidget {
  final List<Map<String, dynamic>> carTypes;
  const CarTypeSelector({super.key, required this.carTypes});

  @override
  State<CarTypeSelector> createState() => CarTypeSelectorState();
}

class CarTypeSelectorState extends State<CarTypeSelector> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: widget.carTypes.length,
        separatorBuilder: (_, __) => const SizedBox(width: 18),
        itemBuilder: (context, index) {
          final car = widget.carTypes[index];
          final selected = selectedIndex == index;
          return GestureDetector(
            onTap: () => setState(() => selectedIndex = index),
            child: Container(
              width: 140,
              decoration: BoxDecoration(
                border: Border.all(
                  color:
                      selected ? AppColors.primaryLight : Colors.grey.shade300,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Expanded(child: Image.asset(car["image"])),
                  Container(
                    width: double.infinity,
                    height: 50,
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight.withValues(alpha: 0.08),
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(20),
                      ),
                    ),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            car["label"],
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          Text(
                            car["price"],
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium!.copyWith(
                              color: AppColors.primaryLight,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
