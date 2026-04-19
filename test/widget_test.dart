import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_shop_case/providers/providers.dart';
import 'package:flutter_shop_case/widgets/main_navigation_wrapper.dart';

void main() {
  testWidgets('App loads MainNavigationWrapper when unauthenticated',
      (WidgetTester tester) async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => ThemeProvider()..init(),
          ),
          ChangeNotifierProvider(
            create: (_) => AuthProvider(),
          ),
          ChangeNotifierProvider(
            create: (_) => ProductProvider(),
          ),
          ChangeNotifierProvider(
            create: (_) => CartProvider(),
          ),
          ChangeNotifierProvider(
            create: (_) => NavigationProvider(),
          ),
        ],
        child: const MaterialApp(
          home: MainNavigationWrapper(),
        ),
      ),
    );

    await tester.pump();

    // Verify the app loaded (no exceptions thrown)
    expect(find.byType(MainNavigationWrapper), findsOneWidget);
  });

  testWidgets('CartProvider starts empty', (WidgetTester tester) async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});

    final cartProvider = CartProvider();

    expect(cartProvider.items, isEmpty);
    expect(cartProvider.totalItems, 0);
    expect(cartProvider.totalPrice, 0.0);
  });

  testWidgets('ThemeProvider defaults to system', (WidgetTester tester) async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});

    final themeProvider = ThemeProvider();

    expect(themeProvider.themeMode, ThemeMode.system);
  });
}
