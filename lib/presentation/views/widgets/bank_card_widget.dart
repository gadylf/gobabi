import 'package:flutter/material.dart';

import '../../../app/theme/app_text_styles.dart';

class BankCardWidget extends StatelessWidget {
  final String? ownerName;
  final String? expiryDate;

  const BankCardWidget({
    super.key,
    this.ownerName = "Owner’s name",
    this.expiryDate = "MM/AA",
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.hardEdge,

      children: [
        Container(
          width: double.infinity,
          height: 220,
          decoration: BoxDecoration(
            color: const Color(0xFFEDEDED),
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        Positioned(
          top: -130,
          right: -100,
          child: Container(
            height: 250,
            width: 250,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.withValues(alpha: 0.3),
            ),
          ),
        ),
        Positioned(
          top: -130,
          right: 40,
          child: Container(
            height: 250,
            width: 250,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.withValues(alpha: 0.3),
            ),
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          bottom: 0,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset("assets/images/visablack.png"),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "**** **** **** ****",
                    style: AppTextStyles.textTheme.titleLarge!.copyWith(
                      color: Colors.black.withValues(alpha: 0.7),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Titulaire",
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                        SizedBox(height: 2),
                        Text(
                          ownerName!,
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Date d'expiration",
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                        SizedBox(height: 2),
                        Text(
                          expiryDate!,
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                      ],
                    ),
                    Image.asset("assets/images/biometric.png"),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
