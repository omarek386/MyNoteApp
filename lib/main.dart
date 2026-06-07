import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'views/home_page.dart';
import 'views/coffee_lock_view.dart';
import 'constants/app_strings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final isUnlocked = prefs.getBool('app_unlocked') ?? false;

  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]).then((_) {
    runApp(MyApp(isUnlocked: isUnlocked));
  });
}

class MyApp extends StatelessWidget {
  final bool isUnlocked;
  const MyApp({super.key, required this.isUnlocked});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: AppStrings.appTitle,
          theme: ThemeData(
            appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFFF5C65)),
            floatingActionButtonTheme: const FloatingActionButtonThemeData(
              backgroundColor: Color(0xFFFF5C65),
            ),
          ),
          home: isUnlocked ? HomePage() : const CoffeeLockView(),
        );
      },
    );
  }
}
