import 'package:delivery/core/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../core/app_colors.dart';
import '../core/app_routes.dart';
import '../core/app_sizes.dart';
import '../core/app_texts.dart';
import '../core/network/local_storage.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // The delay belongs here: build() runs again on every rebuild, so a timer
    // started there fired once per rebuild and pushed a new route each time.
    Future.delayed(const Duration(seconds: 5), _openNextScreen);
  }

  void _openNextScreen() {
    if (!mounted) return;

    final isDriverLogged = SharedPrefs.getData(key: 'driver_token');
    final isLogged = SharedPrefs.getData(key: 'token');

    final String route;
    if (isDriverLogged != null) {
      route = AppRoutes.home;
    } else if (isLogged != null) {
      route = AppRoutes.staffHome;
    } else {
      route = AppRoutes.login;
    }
    Navigator.pushReplacementNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              AppImages.logo,
              width: 100.w,
              height: 130.h,
            ),
            Text(
              'مكتب أجوان',
              style: TextStyle(
                fontFamily: AppTexts.fontFamily,
                fontSize: AppSizes.fontSize24.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
