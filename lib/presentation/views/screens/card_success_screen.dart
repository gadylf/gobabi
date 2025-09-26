import 'package:flutter/material.dart';
import 'package:gobabi/app/theme/app_text_styles.dart';

import '../../../app/routes/app_router.dart';

class CardSuccessScreen extends StatefulWidget {
  const CardSuccessScreen({super.key});

  @override
  State<CardSuccessScreen> createState() => _CardSuccessScreenState();
}

class _CardSuccessScreenState extends State<CardSuccessScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scale = Tween<double>(
      begin: 0.2,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          const SizedBox(height: 120),
          Center(
            child: ScaleTransition(
              scale: _scale,
              child: Image.asset("assets/images/checkicon.png"),
            ),
          ),
          const SizedBox(height: 32),
          Text(
            "Félicitation",
            style: AppTextStyles.textTheme.titleMedium!.copyWith(
              color: Colors.orange,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "Nouvelle carte ajoutée",
            style: AppTextStyles.textTheme.bodyMedium,
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(bottom: 32, left: 16, right: 16),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, AppRouter.cardDetailScreen);
                },
                child: const Text("Voir les détails de la carte"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
