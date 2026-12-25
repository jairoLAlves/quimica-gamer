import 'package:flutter/material.dart';

import '../data/elements_data.dart';
import '../game/quiz_engine.dart';
import '../models/chemical_element.dart';
import '../services/progress_store.dart';
import '../widgets/element_card.dart';

/// Modalidade 1 — "Qual é o elemento pelo símbolo?"
///
/// Mostra só o símbolo e 5 opções de nome, geradas dentro de uma única
/// família. Acertar revela número atômico, nome e símbolo. Com 60% ou
/// mais a próxima família é liberada e o maior acerto fica salvo. Ao
/// concluir todas as famílias, o desafio final com a tabela inteira é
/// liberado (jogar é escolha do aluno).
class SymbolQuizHomeScreen extends StatefulWidget {
  const SymbolQuizHomeScreen({super.key});

  @override
  State<SymbolQuizHomeScreen> createState() => _SymbolQuizHomeScreenState();
}

class _SymbolQuizHomeScreenState extends State<SymbolQuizHomeScreen> {
  final _store = ProgressStore();
  final _families = QuizEngine.familyOrder;
  Map<String, double> _best = {};
  double _bestFinal = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final best = await _store.bestByFamily(_families);
    final bestFinal = await _store.bestFinalChallenge();
    if (!mounted) return;
    setState(() {
      _best = best;
      _bestFinal = bestFinal;
      _loading = false;
    });
  }

  Future<void> _playFamily(String family) async {
    final engine = QuizEngine();
    final result = await Navigator.push<({int correct, int total})>(
      context,
      MaterialPageRoute(
        builder: (_) => _SymbolQuizPlayScreen(
          title: ElementsData.categoryNames[family] ?? family,
          questions: engine.symbolRoundForFamily(family),
        ),
      ),
    );
    if (result != null) {
      await _store.saveFamilyResult(family, result.correct, result.total);
      await _load();
    }
  }

  Future<void> _playFinal() async {
    final engine = QuizEngine();
    final result = await Navigator.push<({int correct, int total})>(
      context,
      MaterialPageRoute(
        builder: (_) => _SymbolQuizPlayScreen(
          title: 'Desafio Final — Tabela Inteira',
          questions: engine.finalChallengeRound(),
        ),
      ),
    );
    if (result != null) {
      await _store.saveFinalChallenge(result.correct, result.total);
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final finalUnlocked =
        ProgressLogic.finalChallengeUnlocked(_best, _families);
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1a1a2e), Color(0xFF16213e), Color(0xFF0f3460)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Qual é o elemento?',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Veja o símbolo e acerte o nome. Famílias '
                            'menores primeiro; 60% libera a próxima.',
                            style:
                                TextStyle(fontSize: 13, color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: _loading
                    ? const Center(child: CircularProgressIndicator())
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                        children: [
                          for (var i = 0; i < _families.length; i++)
                            _familyTile(i),
                          const SizedBox(height: 16),
                          _finalTile(finalUnlocked),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _familyTile(int index) {
    final family = _families[index];
    final name = ElementsData.categoryNames[family] ?? family;
    final count = QuizEngine.elementsOfFamily(family).length;
    final best = _best[family] ?? 0;
    final unlocked = ProgressLogic.isUnlocked(index, _best, _families);
    final completed = best >= ProgressLogic.passRatio;
    final color = ElementsData.categoryColors[family] ?? Colors.blueAccent;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.white.withValues(alpha: unlocked ? 0.08 : 0.03),
        borderRadius: BorderRadius.circular(16),
        child: ListTile(
          enabled: unlocked,
          onTap: unlocked ? () => _playFamily(family) : null,
          leading: CircleAvatar(
            backgroundColor: color.withValues(alpha: unlocked ? 1 : 0.35),
            child: Icon(
              completed
                  ? Icons.check
                  : unlocked
                      ? Icons.play_arrow
                      : Icons.lock,
              color: Colors.white,
            ),
          ),
          title: Text(
            '${index + 1}. $name',
            style: TextStyle(
              color: unlocked ? Colors.white : Colors.white38,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            unlocked
                ? '$count elementos'
                    '${best > 0 ? ' • maior acerto: ${(best * 100).round()}%' : ''}'
                : 'Conclua a família anterior com 60% para liberar',
            style: TextStyle(color: unlocked ? Colors.white70 : Colors.white38),
          ),
          trailing: completed
              ? const Icon(Icons.emoji_events, color: Colors.amberAccent)
              : null,
        ),
      ),
    );
  }

  Widget _finalTile(bool unlocked) {
    return Material(
      color: unlocked
          ? Colors.amberAccent.withValues(alpha: 0.16)
          : Colors.white.withValues(alpha: 0.03),
      borderRadius: BorderRadius.circular(16),
      child: ListTile(
        enabled: unlocked,
        onTap: unlocked ? _playFinal : null,
        leading: CircleAvatar(
          backgroundColor:
              unlocked ? Colors.amber : Colors.white.withValues(alpha: 0.2),
          child: Icon(unlocked ? Icons.emoji_events : Icons.lock,
              color: Colors.white),
        ),
        title: Text(
          'Desafio Final — Tabela Inteira',
          style: TextStyle(
            color: unlocked ? Colors.white : Colors.white38,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          unlocked
              ? '40 elementos sorteados dos 118. Acerte 60% ou mais!'
                  '${_bestFinal > 0 ? ' Maior acerto: ${(_bestFinal * 100).round()}%' : ''}'
              : 'Liberado ao concluir todas as famílias com 60%',
          style: TextStyle(color: unlocked ? Colors.white70 : Colors.white38),
        ),
      ),
    );
  }
}

class _SymbolQuizPlayScreen extends StatefulWidget {
  final String title;
  final List<SymbolQuestion> questions;

  const _SymbolQuizPlayScreen({required this.title, required this.questions});

  @override
  State<_SymbolQuizPlayScreen> createState() => _SymbolQuizPlayScreenState();
}

class _SymbolQuizPlayScreenState extends State<_SymbolQuizPlayScreen> {
  int _index = 0;
  int _correct = 0;
  ChemicalElement? _answered;

  SymbolQuestion get _question => widget.questions[_index];
  bool get _finished => _index >= widget.questions.length;

  void _answer(ChemicalElement option) {
    if (_answered != null) return;
    setState(() {
      _answered = option;
      if (option == _question.element) _correct++;
    });
  }

  void _next() {
    setState(() {
      _answered = null;
      _index++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1a1a2e), Color(0xFF16213e), Color(0xFF0f3460)],
          ),
        ),
        child: SafeArea(
          child: _finished ? _buildResult() : _buildQuestion(),
        ),
      ),
    );
  }

  Widget _buildQuestion() {
    final element = _question.element;
    final revealed = _answered != null;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, color: Colors.white),
              ),
              Expanded(
                child: Text(
                  widget.title,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Text(
                '${_index + 1}/${widget.questions.length}',
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: (_index + (revealed ? 1 : 0)) / widget.questions.length,
            backgroundColor: Colors.white.withValues(alpha: 0.12),
            color: Colors.amberAccent,
          ),
          const SizedBox(height: 28),
          const Text(
            'Qual é o nome deste elemento?',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 15),
          ),
          const SizedBox(height: 16),
          Center(
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    element.color.withValues(alpha: 0.95),
                    element.color.withValues(alpha: 0.55),
                  ],
                ),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: element.color.withValues(alpha: 0.45),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (revealed)
                    Text(
                      '${element.atomicNumber}',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600),
                    ),
                  Text(
                    element.symbol,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 56,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (revealed)
                    Text(
                      element.namePt,
                      style: const TextStyle(color: Colors.white, fontSize: 17),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 28),
          for (final option in _question.options) ...[
            _optionButton(option),
            const SizedBox(height: 10),
          ],
          if (revealed) ...[
            const SizedBox(height: 6),
            Text(
              _answered == element
                  ? 'Acertou! ${element.namePt} (${element.symbol}), '
                      'número atômico ${element.atomicNumber}.'
                  : 'Era ${element.namePt} (${element.symbol}), '
                      'número atômico ${element.atomicNumber}.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: _answered == element
                    ? Colors.greenAccent
                    : Colors.orangeAccent,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: _next,
              child: Text(_index + 1 >= widget.questions.length
                  ? 'Ver resultado'
                  : 'Próximo'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _optionButton(ChemicalElement option) {
    final revealed = _answered != null;
    final isCorrect = option == _question.element;
    final isChosen = option == _answered;
    Color? background;
    if (revealed && isCorrect) background = Colors.green.shade700;
    if (revealed && isChosen && !isCorrect) background = Colors.red.shade700;
    return FilledButton.tonal(
      onPressed: revealed ? null : () => _answer(option),
      style: FilledButton.styleFrom(
        backgroundColor: background,
        disabledBackgroundColor: background,
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      child: Text(
        option.namePt,
        style: const TextStyle(fontSize: 16, color: Colors.white),
      ),
    );
  }

  Widget _buildResult() {
    final total = widget.questions.length;
    final ratio = total == 0 ? 0.0 : _correct / total;
    final passed = ProgressLogic.passed(_correct, total);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              passed ? Icons.emoji_events : Icons.refresh,
              size: 72,
              color: passed ? Colors.amberAccent : Colors.white70,
            ),
            const SizedBox(height: 16),
            Text(
              passed ? 'Família concluída!' : 'Quase lá!',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Você acertou $_correct de $total '
              '(${(ratio * 100).round()}%).'
              '${passed ? ' A próxima fase foi liberada.' : ' Precisa de 60% para liberar a próxima — tente de novo!'}',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 15),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () =>
                  Navigator.pop(context, (correct: _correct, total: total)),
              child: const Text('Voltar às famílias'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Cartão de elemento revelado (usado em outras telas se necessário).
Widget revealedElementCard(ChemicalElement element) =>
    ElementCard(element: element, size: 80);
