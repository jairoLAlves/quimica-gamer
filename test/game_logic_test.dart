import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:quimica_gamer/data/equations_data.dart';
import 'package:quimica_gamer/game/quiz_engine.dart';
import 'package:quimica_gamer/services/progress_store.dart';
import 'package:quimica_gamer/widgets/atom_view.dart';

void main() {
  group('ProgressLogic (regra dos 60%)', () {
    test('passa com 60% ou mais, não passa abaixo', () {
      expect(ProgressLogic.passed(3, 5), isTrue);
      expect(ProgressLogic.passed(6, 10), isTrue);
      expect(ProgressLogic.passed(2, 5), isFalse);
      expect(ProgressLogic.passed(0, 0), isFalse);
    });

    test('primeira família sempre liberada; próxima exige 60% na anterior', () {
      final order = QuizEngine.familyOrder;
      expect(ProgressLogic.isUnlocked(0, {}, order), isTrue);
      expect(ProgressLogic.isUnlocked(1, {}, order), isFalse);
      expect(
        ProgressLogic.isUnlocked(1, {order[0]: 0.6}, order),
        isTrue,
      );
      expect(
        ProgressLogic.isUnlocked(1, {order[0]: 0.59}, order),
        isFalse,
      );
    });

    test('desafio final só libera com todas as famílias concluídas', () {
      final order = QuizEngine.familyOrder;
      final all = {for (final f in order) f: 0.8};
      expect(ProgressLogic.finalChallengeUnlocked(all, order), isTrue);
      all[order.last] = 0.5;
      expect(ProgressLogic.finalChallengeUnlocked(all, order), isFalse);
    });
  });

  group('QuizEngine', () {
    final engine = QuizEngine(Random(42));

    test('famílias ordenadas da menor para a maior', () {
      final order = QuizEngine.familyOrder;
      final sizes =
          order.map((f) => QuizEngine.elementsOfFamily(f).length).toList();
      final sorted = [...sizes]..sort();
      expect(sizes, sorted);
      expect(sizes.fold<int>(0, (a, b) => a + b), 118);
    });

    test('rodada de família: 1 pergunta por elemento, 5 opções únicas', () {
      for (final family in QuizEngine.familyOrder) {
        final round = engine.symbolRoundForFamily(family);
        expect(round.length, QuizEngine.elementsOfFamily(family).length);
        for (final question in round) {
          expect(question.options.length, 5);
          expect(question.options.toSet().length, 5);
          expect(question.options, contains(question.element));
          expect(question.element.category, family);
        }
      }
    });

    test('desafio final sorteia da tabela inteira com 5 opções', () {
      final round = engine.finalChallengeRound();
      expect(round.length, 40);
      for (final question in round) {
        expect(question.options.length, 5);
        expect(question.options, contains(question.element));
      }
    });

    test('rodada de dicas: 3 opções e dica sem entregar o nome no médio', () {
      for (final difficulty in ClueDifficulty.values) {
        final round = engine.clueRound(difficulty);
        expect(round.length, 10);
        for (final question in round) {
          expect(question.options.length, 3);
          expect(question.options, contains(question.element));
          expect(question.clue, isNotEmpty);
          if (difficulty == ClueDifficulty.medio) {
            expect(
              question.clue.toLowerCase(),
              isNot(contains(question.element.namePt.toLowerCase())),
            );
          }
        }
      }
    });
  });

  group('Balanceamento de equações', () {
    test('todas as equações têm solução conhecida que balanceia', () {
      // Coeficientes corretos (menores inteiros) de cada equação, na
      // ordem de EquationsData.all.
      const solutions = [
        [2, 1, 2], // H2 + O2 -> H2O
        [1, 1, 1], // C + O2 -> CO2
        [1, 3, 2], // N2 + H2 -> NH3
        [1, 2, 1, 2], // CH4 + O2 -> CO2 + H2O
        [2, 1, 2], // Na + Cl2 -> NaCl
        [2, 2, 1], // H2O2 -> H2O + O2
        [1, 3, 2, 3], // C2H6O + O2 -> CO2 + H2O
        [1, 1, 1, 1], // HCl + NaOH -> NaCl + H2O
        [1, 5, 3, 4], // C3H8 + O2 -> CO2 + H2O
        [6, 6, 1, 6], // fotossíntese
        [4, 3, 2], // Fe + O2 -> Fe2O3
        [1, 6, 6, 6], // glicose + O2 -> CO2 + H2O
      ];
      expect(solutions.length, EquationsData.all.length);
      for (var i = 0; i < EquationsData.all.length; i++) {
        final equation = EquationsData.all[i];
        expect(
          equation.isBalanced(solutions[i]),
          isTrue,
          reason: 'Equação "${equation.title}" deveria balancear com '
              '${solutions[i]}',
        );
      }
    });

    test('coeficientes todos 1 não balanceiam a formação da água', () {
      expect(EquationsData.all.first.isBalanced([1, 1, 1]), isFalse);
    });

    test('coeficiente zero ou negativo nunca balanceia', () {
      expect(EquationsData.all.first.isBalanced([0, 0, 0]), isFalse);
      expect(EquationsData.all.first.isBalanced([2, 1]), isFalse);
    });
  });

  group('Camadas eletrônicas (modelo de Bohr simplificado)', () {
    test('soma das camadas é o número atômico', () {
      for (var z = 1; z <= 118; z++) {
        final shells = electronShells(z);
        expect(shells.fold<int>(0, (a, b) => a + b), z);
      }
    });

    test('hidrogênio tem 1 camada com 1 elétron', () {
      expect(electronShells(1), [1]);
      expect(electronShells(2), [2]);
    });
  });
}
