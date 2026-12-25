import 'dart:math';

import '../data/elements_data.dart';
import '../models/chemical_element.dart';

/// Uma pergunta do quiz de símbolos: mostra o símbolo, 5 opções de nome.
class SymbolQuestion {
  final ChemicalElement element;
  final List<ChemicalElement> options; // inclui o elemento certo

  const SymbolQuestion(this.element, this.options);
}

/// Uma pergunta do quiz de dicas: uma informação sobre o elemento e
/// 3 opções de elementos.
class ClueQuestion {
  final ChemicalElement element;
  final String clue;
  final List<ChemicalElement> options;

  const ClueQuestion(this.element, this.clue, this.options);
}

enum ClueDifficulty { facil, medio, dificil }

/// Geração pura das perguntas (testável, sem UI).
class QuizEngine {
  final Random _random;

  QuizEngine([Random? random]) : _random = random ?? Random();

  /// Famílias ordenadas da mais fácil para a mais difícil: a ideia do
  /// projeto é que famílias com menos elementos são mais fáceis, porque a
  /// rodada termina mais rápido.
  static List<String> get familyOrder {
    final counts = <String, int>{};
    for (final e in ElementsData.allElements) {
      counts[e.category] = (counts[e.category] ?? 0) + 1;
    }
    final families = counts.keys.toList()
      ..sort((a, b) {
        final bySize = counts[a]!.compareTo(counts[b]!);
        if (bySize != 0) return bySize;
        return (ElementsData.categoryNames[a] ?? a)
            .compareTo(ElementsData.categoryNames[b] ?? b);
      });
    return families;
  }

  static List<ChemicalElement> elementsOfFamily(String family) =>
      ElementsData.allElements.where((e) => e.category == family).toList();

  /// Rodada de uma família: uma pergunta por elemento da família, com
  /// 5 opções de nome sorteadas da própria família (se a família tiver
  /// menos de 5 elementos, completa com elementos de fora).
  List<SymbolQuestion> symbolRoundForFamily(String family) {
    final pool = elementsOfFamily(family);
    final questions = pool.map((element) {
      final options = _pickOptions(element, pool, 5);
      return SymbolQuestion(element, options);
    }).toList()
      ..shuffle(_random);
    return questions;
  }

  /// Desafio final: elementos sorteados de toda a tabela.
  List<SymbolQuestion> finalChallengeRound({int questions = 40}) {
    final pool = List<ChemicalElement>.from(ElementsData.allElements)
      ..shuffle(_random);
    final chosen = pool.take(questions.clamp(1, pool.length)).toList();
    return chosen.map((element) {
      final options = _pickOptions(element, ElementsData.allElements, 5);
      return SymbolQuestion(element, options);
    }).toList();
  }

  List<ChemicalElement> _pickOptions(
      ChemicalElement correct, List<ChemicalElement> pool, int count) {
    final distractors = pool.where((e) => e != correct).toList()
      ..shuffle(_random);
    final options = <ChemicalElement>[correct];
    for (final candidate in distractors) {
      if (options.length >= count) break;
      options.add(candidate);
    }
    if (options.length < count) {
      final extra = ElementsData.allElements
          .where((e) => !options.contains(e))
          .toList()
        ..shuffle(_random);
      for (final candidate in extra) {
        if (options.length >= count) break;
        options.add(candidate);
      }
    }
    options.shuffle(_random);
    return options;
  }

  /// Rodada de dicas com 3 opções. A dica é montada só com dados reais do
  /// elemento (descrição, estado, família, massa, posição) — nada inventado.
  List<ClueQuestion> clueRound(ClueDifficulty difficulty,
      {int questions = 10}) {
    final pool = List<ChemicalElement>.from(ElementsData.allElements)
      ..shuffle(_random);
    final chosen = pool.take(questions.clamp(1, pool.length)).toList();
    return chosen.map((element) {
      return ClueQuestion(
        element,
        clueFor(element, difficulty),
        _pickOptions(element, ElementsData.allElements, 3),
      );
    }).toList();
  }

  String clueFor(ChemicalElement element, ClueDifficulty difficulty) {
    final family =
        ElementsData.categoryNames[element.category] ?? element.category;
    switch (difficulty) {
      case ClueDifficulty.facil:
        // Ex.: "Qual destes elementos é um gás nobre e está no estado gasoso?"
        return 'Este elemento pertence à família "$family" e, em condições '
            'normais, é ${element.state.toLowerCase()}. Qual é ele?';
      case ClueDifficulty.medio:
        // A descrição/curiosidade sem entregar o nome.
        return _hideName(element.description, element);
      case ClueDifficulty.dificil:
        return 'Massa atômica aproximada de ${element.atomicMass} u, '
            'período ${element.period}, grupo ${element.group}. '
            'Qual é o elemento?';
    }
  }

  String _hideName(String text, ChemicalElement element) {
    var result = text;
    for (final name in [element.namePt, element.name]) {
      if (name.isEmpty) continue;
      result = result.replaceAll(
          RegExp(RegExp.escape(name), caseSensitive: false), 'este elemento');
    }
    return result;
  }
}
