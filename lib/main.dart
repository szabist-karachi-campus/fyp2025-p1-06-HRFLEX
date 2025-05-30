import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:hrflex/route/app_route.dart';
import 'package:hrflex/services/notification_service.dart';
import 'package:hrflex/services/revenueCat_service.dart';

Future<void> main() async {
  await dotenv.load(fileName: '.env');
  WidgetsFlutterBinding.ensureInitialized();
  FlutterForegroundTask.init;
    final navigatorKey = GlobalKey<NavigatorState>();
  OneSignalNotificationServices(navigatorKey: navigatorKey).initalOneSignal();
   await RevenueCatService.initialize();  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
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
