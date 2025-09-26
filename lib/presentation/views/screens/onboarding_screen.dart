import 'package:flutter/material.dart';
import 'package:gobabi/core/constants/app_colors.dart';

import '../../../app/theme/app_text_styles.dart';
import '../widgets/onboarding_dot.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
              itemCount: 2,
              controller: _controller,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/images/illus${index + 1}.png"),
                    const SizedBox(height: 200),
                  ],
                );
              },
            ),
            Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 16, right: 16),
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 300),
                      opacity: _currentPage == 0 ? 1.0 : 0.0,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          fixedSize: const Size(55, 10),
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          side: BorderSide(color: AppColors.primaryLight),
                          textStyle: AppTextStyles.textTheme.bodySmall!
                              .copyWith(color: AppColors.primaryLight),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          _currentPage == 1
                              ? null
                              : _controller.nextPage(
                                duration: const Duration(milliseconds: 400),
                                curve: Curves.ease,
                              );
                        },
                        child: const Text(
                          "Passer",
                          style: TextStyle(color: AppColors.primaryLight),
                        ),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                Container(
                  height: 285,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 32,
                  ),
                  decoration: BoxDecoration(color: AppColors.accentLight),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 400),
                        transitionBuilder:
                            (child, animation) => FadeTransition(
                              opacity: animation,
                              child: child,
                            ),
                        child: Text(
                          _currentPage == 0
                              ? "Réserver un trajet, n'importe où\net à tout moment"
                              : "Améliorez votre expérience de suivi\nde trajet",
                          textAlign: TextAlign.center,
                          style: Theme.of(
                            context,
                          ).textTheme.titleMedium!.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade600,
                          ),
                          key: ValueKey(_currentPage),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          2,
                          (index) => onboardingDot(
                            index: index,
                            currentPage: _currentPage,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if (_currentPage == 1) {
                              Navigator.of(
                                context,
                              ).pushReplacementNamed('/signInScreen');
                              return;
                            }
                            _controller.nextPage(
                              duration: const Duration(milliseconds: 400),
                              curve: Curves.ease,
                            );
                          },
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 400),
                            transitionBuilder:
                                (child, animation) => FadeTransition(
                                  opacity: animation,
                                  child: child,
                                ),
                            child: Text(
                              _currentPage == 0 ? "Continuer" : "Commencer",
                              key: ValueKey(_currentPage),
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
