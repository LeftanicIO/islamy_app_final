import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:islamiapp/main.dart';
import 'package:islamiapp/models/sura_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1080, 1920);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(const MyApp());
  await tester.pump();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('all 114 surahs are available', () {
    expect(SuraModel.allSuras, hasLength(114));
    expect(SuraModel.allSuras.first.suraNameEn, 'Al-Fatiha');
    expect(SuraModel.allSuras.last.suraNameEn, 'An-Nas');
    expect(SuraModel.allSuras.first.ayasCount, '7');
  });

  testWidgets('home screen shows the main tabs', (tester) async {
    await pumpApp(tester);

    expect(find.text('Quran'), findsOneWidget);
    expect(find.text('Hadeth'), findsOneWidget);
    expect(find.text('Tasbeh'), findsOneWidget);
    expect(find.text('Radio'), findsOneWidget);
    expect(find.text('Time'), findsOneWidget);
    expect(find.text('Search Surah'), findsOneWidget);
    expect(find.text('Surah List'), findsOneWidget);
  });

  testWidgets('search filters the surah list', (tester) async {
    await pumpApp(tester);

    await tester.enterText(find.byType(TextField), 'Al-Baqarah');
    await tester.pump();

    expect(find.widgetWithText(ListTile, 'Al-Baqarah'), findsOneWidget);
    expect(find.widgetWithText(ListTile, 'Al-Fatiha'), findsNothing);
  });

  testWidgets('opening a surah shows its content', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.widgetWithText(ListTile, 'Al-Fatiha'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('الفاتحه'), findsOneWidget);
    expect(find.byType(ListView), findsWidgets);
  });

  testWidgets('tasbeeh counter increments', (tester) async {
    await pumpApp(tester);

    await tester.tap(find.text('Tasbeh'));
    await tester.pump();

    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.text('0'));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });
}
