import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../viewmodels/connectivity_provider.dart';
import 'no_connection_alert.dart';

class ConnectivityWrapper extends StatelessWidget {
  final Widget child;

  const ConnectivityWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Consumer<ConnectivityProvider>(
      builder: (context, connectivityProvider, _) {
        if (connectivityProvider.isOnline) {
          return child;
        } else {
          return const NoConnectionAlert();
        }
      },
    );
  }
}
