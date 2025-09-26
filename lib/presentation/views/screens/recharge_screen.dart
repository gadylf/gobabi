import 'package:flutter/material.dart';
import 'package:gobabi/presentation/views/widgets/operator_bottom_sheet.dart';
import 'package:provider/provider.dart';
import '../../../app/theme/app_text_styles.dart';
import '../../../core/constants/app_colors.dart';
import '../../viewmodels/course_provider.dart';
import '../widgets/loading_dialog.dart';

class RechargeScreen extends StatefulWidget {
  const RechargeScreen({super.key});

  @override
  State<RechargeScreen> createState() => _RechargeScreenState();
}

class _RechargeScreenState extends State<RechargeScreen>
    with SingleTickerProviderStateMixin {
  final amountController = TextEditingController();
  bool showConfirmation = false;
  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _scale = Tween<double>(
      begin: 0.2,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    amountController.dispose();
    super.dispose();
  }

  void handleRecharge(String operatorImage) async {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const LoadingDialog(),
    );
    await Future.delayed(const Duration(seconds: 3));
    if (mounted) Navigator.of(context).pop(); // ferme le loading
    if (mounted) {
      setState(() {
        showConfirmation = true;
      });
      _controller.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final courseProvider = Provider.of<CourseProvider>(context);
    final operator = courseProvider.operator;
    bool showButton =
        operator != null &&
        amountController.text.trim().isNotEmpty &&
        double.tryParse(amountController.text.trim()) != null &&
        double.parse(amountController.text.trim()) > 0;

    return Scaffold(
      appBar: AppBar(title: Text("Recharger")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        child:
            showConfirmation
                ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ScaleTransition(
                        scale: _scale,
                        child: Container(
                          width: 150,
                          height: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Image.asset(
                              operator?['image'] ?? "assets/images/wave.png",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        "Rendez-vous sur l’application et confirmez\nl’opération en cliquant sur ce bouton",
                        textAlign: TextAlign.center,
                        style: AppTextStyles.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 32),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            final courseProvider = Provider.of<CourseProvider>(
                              context,
                              listen: false,
                            );
                            courseProvider.addPaymentHistory({
                              "type": "Recharge",
                              "operatorImage":
                                  courseProvider.operator?['image'] ??
                                  "assets/images/wave.png",
                              "phone": "+225 0909090909",
                              "amount": amountController.text,
                              "status": "Validé",
                              "date": DateTime.now(),
                            });
                            Navigator.of(context).pop();
                          },
                          child: const Text("Confirmez le paiement"),
                        ),
                      ),
                    ],
                  ),
                )
                : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        courseProvider.operator != null
                            ? courseProvider.operator!['label']
                            : "Ajouter un moyen de rechargement",
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      leading:
                          courseProvider.operator != null
                              ? Image.asset(
                                courseProvider.operator!['image'],
                                width: 36,
                                height: 36,
                              )
                              : null,
                      trailing: const Icon(
                        Icons.chevron_right,
                        color: Colors.black,
                      ),
                      onTap: () {
                        showOperatorBottomSheet(
                          context,
                          isRechargeScreen: true,
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    // Montant
                    Center(
                      child: TextField(
                        style: AppTextStyles.textTheme.titleLarge!.copyWith(
                          color: AppColors.primaryLight,
                          fontWeight: FontWeight.bold,
                        ),
                        controller: amountController,
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          hintText: "0",
                          hintStyle: AppTextStyles.textTheme.titleLarge!
                              .copyWith(
                                color: AppColors.primaryLight,
                                fontWeight: FontWeight.bold,
                              ),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.only(right: 20),
                            child: Text(
                              "XOF",
                              style: AppTextStyles.textTheme.titleLarge!
                                  .copyWith(color: AppColors.primaryLight),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (showButton)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            handleRecharge(
                              operator['image'] ?? "assets/images/wave.png",
                            );
                          },
                          child: const Text("Recharger"),
                        ),
                      ),
                  ],
                ),
      ),
    );
  }
}
