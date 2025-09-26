import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'app/routes/app_router.dart';
import 'app/theme/app_theme.dart';
import 'app/theme/theme_provider.dart';
import 'presentation/viewmodels/connectivity_provider.dart';
import 'presentation/viewmodels/course_provider.dart';
import 'presentation/views/widgets/connectivity_wrapper.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => CourseProvider()),
        ChangeNotifierProvider(create: (_) => ConnectivityProvider()),
      ],
      child: App(child: const MyApp()),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (BuildContext context, ThemeProvider value, Widget? child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Gobabi',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: value.themeMode,
          builder: (context, child) {
            return ConnectivityWrapper(child: child!);
          },
          onGenerateRoute: AppRouter.generateRoute,
          initialRoute: '/',
        );
      },
    );
  }
}
