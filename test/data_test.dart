import 'package:flutter_test/flutter_test.dart';
import 'package:quimica_gamer/data/elements_data.dart';

void main() {
  group('ElementsData Unit Tests', () {
    test('Should contain all 118 elements', () {
      expect(ElementsData.allElements.length, equals(118));

      // Check atomic numbers from 1 to 118
      final atomicNumbers =
          ElementsData.allElements.map((e) => e.atomicNumber).toSet();
      expect(atomicNumbers.length, equals(118));
      for (int i = 1; i <= 118; i++) {
        expect(atomicNumbers.contains(i), isTrue,
            reason: 'Missing atomic number $i');
      }
    });

    test('Level 1 should return 7 Noble Gases', () {
      final level1 = ElementsData.getLevelElements(1);
      expect(level1.length, equals(7));
      expect(level1.every((e) => e.category == 'gases_nobres'), isTrue);
      expect(level1.map((e) => e.symbol),
          containsAll(['He', 'Ne', 'Ar', 'Kr', 'Xe', 'Rn', 'Og']));
    });

    test('Level 2 should return 7 Semimetals', () {
      final level2 = ElementsData.getLevelElements(2);
      expect(level2.length, equals(7));
      expect(level2.every((e) => e.category == 'semimetais'), isTrue);
      expect(level2.map((e) => e.symbol),
          containsAll(['B', 'Si', 'Ge', 'As', 'Sb', 'Te', 'Po']));
    });

    test('Level 3 should return 12 Alkali & Earth Metals', () {
      final level3 = ElementsData.getLevelElements(3);
      expect(level3.length, equals(12));
      expect(
          level3.map((e) => e.symbol),
          containsAll([
            'Li', 'Na', 'K', 'Rb', 'Cs', 'Fr', // Alkali
            'Be', 'Mg', 'Ca', 'Sr', 'Ba', 'Ra' // Alkaline Earth
          ]));
    });

    test('Level 4 should return 13 Halogens & Non-Metals', () {
      final level4 = ElementsData.getLevelElements(4);
      expect(level4.length, equals(13));
    });

    test('Level 5 should return all 118 elements', () {
      final level5 = ElementsData.getLevelElements(5);
      expect(level5.length, equals(118));
    });

    test('Search functionality should return matching elements', () {
      final searchHelium = ElementsData.searchElements('He', null);
      expect(searchHelium.any((e) => e.symbol == 'He'), isTrue);

      final searchHidrogenio = ElementsData.searchElements('Hidrogênio', null);
      expect(searchHidrogenio.any((e) => e.symbol == 'H'), isTrue);

      final search79 = ElementsData.searchElements('79', null);
      expect(search79.length, equals(1));
      expect(search79.first.symbol, equals('Au'));
    });

    test('Category filter should filter elements correctly', () {
      final gases = ElementsData.searchElements('', 'gases_nobres');
      expect(gases.length, equals(7));
      expect(gases.every((e) => e.category == 'gases_nobres'), isTrue);
    });
  });
}
