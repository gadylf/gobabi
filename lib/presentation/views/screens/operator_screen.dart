import 'package:flutter/material.dart';
import 'package:flutter_tabler_icons/flutter_tabler_icons.dart';
import 'package:gobabi/presentation/viewmodels/course_provider.dart';
import 'package:gobabi/presentation/views/widgets/operator_bottom_sheet.dart';
import 'package:provider/provider.dart';

class OperatorScreen extends StatelessWidget {
  const OperatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final phoneController = TextEditingController(text: "+225");
    final courseProvider = Provider.of<CourseProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Opérateur")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Image.asset(
                courseProvider.operator!['image'],
                width: 36,
                height: 36,
              ),
              title: Text(
                courseProvider.operator!['label'],
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              trailing: const Icon(
                TablerIcons.chevron_right,
                color: Colors.black,
              ),
              onTap: () {
                showOperatorBottomSheet(context);
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(hintText: "+225"),
            ),
            const Spacer(),
            // Bouton continuer
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text("Continuer"),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
