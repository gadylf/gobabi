import 'package:flutter/material.dart';
import 'package:gobabi/app/theme/app_text_styles.dart';

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Adresse")),
      body: Stack(
        children: [
          SizedBox.expand(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/map2.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Positioned(
            top: 70,
            right: 31,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Image.asset("assets/images/route.png"),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Image.asset("assets/images/destination.png"),
                ),
                Positioned(
                  bottom: -70,
                  right: 70,
                  child: Image.asset("assets/images/pickup.png"),
                ),
                Positioned(
                  bottom: 50,
                  right: -20,
                  child: Image.asset("assets/images/taxi1.png"),
                ),
                Positioned(
                  bottom: 50,
                  right: 220,
                  child: Image.asset("assets/images/taxi2.png"),
                ),
                Positioned(
                  bottom: 58,
                  right: 90,
                  child: Image.asset("assets/images/taxi3.png"),
                ),
                Positioned(
                  bottom: -28,
                  left: 18,
                  child: Image.asset("assets/images/taxi4.png"),
                ),
                Positioned(
                  bottom: -66,
                  right: 223,
                  child: Image.asset("assets/images/taxi5.png"),
                ),
                Positioned(
                  top: -40,
                  right: 238,
                  child: Image.asset("assets/images/taxi6.png"),
                ),
              ],
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: DraggableScrollableSheet(
              initialChildSize: 0.52,
              minChildSize: 0.52,
              maxChildSize: 0.9,
              expand: true,
              builder: (context, scrollController) {
                return Container(
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(32),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, -2),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: SingleChildScrollView(
                    controller: scrollController,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Rue F3 M’Badon",
                          style: AppTextStyles.textTheme.titleMedium!.copyWith(
                            color: Colors.grey,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
