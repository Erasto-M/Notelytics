import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:notelytics/app/app.bottomsheets.dart';
import 'package:notelytics/app/app.dialogs.dart';
import 'package:notelytics/app/app.locator.dart';
import 'package:notelytics/app/app.router.dart';
import 'package:notelytics/firebase_options.dart';
import 'package:notelytics/ui/common/app_theme.dart';
import 'package:sizer/sizer.dart';
import 'package:stacked_services/stacked_services.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await setupLocator();
  setupDialogUi();
  setupBottomSheetUi();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(builder: (context, orientation, deviceType) {
      return MaterialApp(
        initialRoute: Routes.startupView,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        onGenerateRoute: StackedRouter().onGenerateRoute,
        navigatorKey: StackedService.navigatorKey,
        navigatorObservers: [StackedService.routeObserver],
      );
    });
  }
}
