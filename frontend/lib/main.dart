import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_foreground_task/flutter_foreground_task.dart';
import 'package:hrflex/route/app_route.dart';
import 'package:hrflex/services/notification_service.dart';
import 'package:hrflex/services/revenueCat_service.dart';

final notificationService = OneSignalNotificationServices();

Future<void> main() async {
  await dotenv.load(fileName: '.env');
  WidgetsFlutterBinding.ensureInitialized();
  FlutterForegroundTask.init;
  await RevenueCatService.initialize();
  await FlutterDownloader.initialize(
    debug: kDebugMode,
    ignoreSsl:
        false, // set to true ONLY if you're using self-signed certificates
  );

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    notificationService.initialize();

    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    return MaterialApp(
      navigatorKey: OneSignalNotificationServices.navigatorKey,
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
