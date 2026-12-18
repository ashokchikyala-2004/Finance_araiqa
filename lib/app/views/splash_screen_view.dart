// my_new_app/lib/app/views/splash_screen_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/splash_screen_controller.dart';
import '../theme/app_theme.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    // Start navigation timer in controller
    controller.startTimer(context);

    final customTheme = CustomTheme.of(context);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: customTheme.bgColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 60),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(
                "assets/images/logo.png", // Replace with your app's logo
                width: MediaQuery.of(context).size.width * 0.6,
              ),
              const Spacer(),
              Image.asset(
                "assets/images/app_icon.png", // Replace with your app's icon
                width: MediaQuery.of(context).size.width * 0.8,
              ),
              const Spacer(),
              Image.asset(
                "assets/images/vision.png", // Replace with your vision image
                width: MediaQuery.of(context).size.width * 0.35,
              ),
              const Expanded(child: SizedBox()),
              Image.asset(
                "assets/images/bg_bottom.png", // Replace with your background image
                width: MediaQuery.of(context).size.width,
                fit: BoxFit.cover,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
