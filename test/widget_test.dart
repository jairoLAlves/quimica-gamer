import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quimica_gamer/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('App renders MenuScreen with title and levels',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 500));

    // Verify main title and subtitle
    expect(find.text('QUÍMICA GAMER'), findsOneWidget);
    expect(find.textContaining('Aprenda química jogando'), findsOneWidget);

    // Verify modalities and level cards
    expect(find.text('Qual é o elemento?'), findsOneWidget);
    expect(find.text('Modo Estudo / Enciclopédia'), findsOneWidget);
    expect(find.text('Nível 1: Gases Nobres'), findsOneWidget);
    await tester.ensureVisible(find.text('Nível 5: Tabela Periódica Completa'));
    expect(find.text('Nível 5: Tabela Periódica Completa'), findsOneWidget);
  });

  testWidgets('Navigating to StudyScreen displays search bar and elements',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 500));

    final studyCard = find.text('Modo Estudo / Enciclopédia');
    expect(studyCard, findsOneWidget);
    await tester.ensureVisible(studyCard);
    await tester.tap(studyCard);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    // Verify StudyScreen title and search bar
    expect(find.text('Modo Estudo'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);

    // Verify category chips
    expect(find.text('Gases Nobres'), findsWidgets);
  });

  testWidgets('Navigating to Level 1 GameScreen displays elements pool',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 500));

    final level1Card = find.text('Nível 1: Gases Nobres');
    expect(level1Card, findsOneWidget);
    await tester.ensureVisible(level1Card);
    await tester.tap(level1Card);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    // Verify GameScreen header and level title
    expect(find.text('Nível 1: Gases Nobres'), findsOneWidget);
    expect(find.byIcon(Icons.lightbulb), findsOneWidget);
  });
}
