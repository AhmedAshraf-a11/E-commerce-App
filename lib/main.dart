import 'package:ecommerce_app/routing/router_generator_config.dart';
import 'package:ecommerce_app/styling/theme_data.dart';
import 'package:ecommerce_app/utils/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_transitions/go_transitions.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    GoTransition.defaultCurve = Curves.easeInOut;
    GoTransition.defaultDuration = const Duration(milliseconds: 600);
    return ScreenUtilInit(
      designSize: Size(390, 844),
      builder: (context, child) {
        return MaterialApp.router(
          theme: AppThemes.lightTheme,
          routerConfig: RouterGeneratorConfig.goRouter,
        );
      },
    );
  }
}
