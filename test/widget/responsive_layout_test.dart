import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kantin/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> setScreen(WidgetTester tester, Size logicalSize) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = logicalSize;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const NusaKantinApp());
    await tester.pumpAndSettle();
  }

  testWidgets('layout compact pada ukuran HP', (tester) async {
    await setScreen(tester, const Size(390, 844));
    expect(find.text('Jelajahi menu'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('layout expanded pada ukuran tablet', (tester) async {
    await setScreen(tester, const Size(1024, 768));
    expect(find.text('Jelajahi menu'), findsOneWidget);
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('halaman pesanan aman pada landscape', (tester) async {
    await setScreen(tester, const Size(844, 390));
    await tester.tap(find.text('Pesanan'));
    await tester.pumpAndSettle();
    expect(find.text('Pesanan saya'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
