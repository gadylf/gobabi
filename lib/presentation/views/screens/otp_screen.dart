import 'package:flutter/material.dart';
import 'package:gobabi/app/routes/app_router.dart';

import '../../../app/theme/app_text_styles.dart';
import '../widgets/loading_dialog.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/illus_otp.png',
                color: Theme.of(context).colorScheme.onPrimary,
              ),
              const SizedBox(height: 35),
              Text(
                "Nous vous avons envoyé un code OTP via SMS\nCopiez-le ici",
                textAlign: TextAlign.center,
                style: AppTextStyles.textTheme.bodySmall!.copyWith(),
              ),
              const SizedBox(height: 35),
              TextFormField(
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
                style: AppTextStyles.textTheme.bodyMedium!.copyWith(
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    textStyle: AppTextStyles.textTheme.bodyMedium!.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  onPressed: () async {
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => const LoadingDialog(),
                    );
                    await Future.delayed(const Duration(seconds: 5));
                    if (context.mounted) {
                      Navigator.pushNamed(
                        context,
                        AppRouter.createProfilScreen,
                      );
                    }
                  },
                  child: Text("Continuer"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
