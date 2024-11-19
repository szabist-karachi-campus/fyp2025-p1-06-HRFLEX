import 'package:flutter/material.dart';
import 'package:hrflex/route/app_route.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HRFlex',
      theme: ThemeData(
        useMaterial3: true,
      ),
      initialRoute: "/",
      onGenerateRoute: AppRoute.onGeneratePageRoute,
    );
  }
}
