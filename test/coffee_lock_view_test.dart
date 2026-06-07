import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:asfasfasf/views/coffee_lock_view.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Widget buildTestableWidget(Widget child) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (context, _) => GetMaterialApp(
        home: child,
      ),
    );
  }

  testWidgets('CoffeeLockView transitions correct on No clicks',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(buildTestableWidget(const CoffeeLockView()));
    await tester.pump();

    // Initial state
    expect(find.text('Do you want to drink coffee together name ? ☕'),
        findsOneWidget);
    expect(find.text('Yes! ☕'), findsOneWidget);
    expect(find.text('No 😢'), findsOneWidget);

    // Click No
    await tester.tap(find.text('No 😢'));
    await tester.pump(const Duration(milliseconds: 600));

    // Are you sure state
    expect(find.text('Are you sure name? 🥺'), findsOneWidget);
    expect(find.text("No, I'm sure"), findsOneWidget);

    // Click "No, I'm sure" (meaning Yes, I am sure about saying no)
    await tester.tap(find.text("No, I'm sure"));
    await tester.pump(const Duration(milliseconds: 600));

    // You don't have another option state
    expect(find.text("You don't have another option name! 🤫"), findsOneWidget);
    expect(find.text('Okay, Yes! 💖'), findsOneWidget);
    expect(find.text("No, I'm sure"), findsNothing);
    expect(find.text('No 😢'), findsNothing);
  });
}
