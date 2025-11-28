import 'package:ecommerce_app/routing/app_routes.dart';
import 'package:ecommerce_app/styling/app_assets.dart';
import 'package:ecommerce_app/utils/service_locator.dart';
import 'package:ecommerce_app/utils/storage_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> animation;

  @override
  void initState() {
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1, microseconds: 500),
    )..repeat(reverse: true);
    animation = CurvedAnimation(
      parent: animationController,
      curve: Curves.easeInOut,
    );
    waitAnimationAndNavigate();
    super.initState();
  }

  @override
  dispose() {
    animationController.dispose();
    super.dispose();
  }

  waitAnimationAndNavigate() async {
    await Future.delayed(const Duration(seconds: 3));
    sl<StorageHelper>().getToken().then((value) {
      if (value != null && value.isNotEmpty) {
        context.pushReplacementNamed(AppRoutes.mainScreen);
      } else {
        context.pushReplacementNamed(AppRoutes.loginScreen);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ScaleTransition(
          scale: animation,
          child: Image.asset(AppAssets.logo, width: 200.w, height: 200.h),
        ),
      ),
    );
  }
}
