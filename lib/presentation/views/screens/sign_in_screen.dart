import 'package:flutter/material.dart';
import 'package:gobabi/app/theme/app_text_styles.dart';
import 'package:gobabi/core/constants/app_colors.dart';
import 'package:gobabi/presentation/views/widgets/sign_in_sheet.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Stack(
            fit: StackFit.expand,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 100),
                  Image.asset('assets/images/illus_sign_in.png'),
                  const SizedBox(height: 20),
                  Text(
                    "Direction,\n Vous êtes arrivé !",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.textTheme.titleLarge!.copyWith(
                      color: AppColors.primaryLight,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 200),
              SignInSheet(),
            ],
          ),
        ),
      ),
    );
  }
}
