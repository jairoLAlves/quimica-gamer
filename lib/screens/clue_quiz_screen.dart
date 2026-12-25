import 'package:flutter/material.dart';

import '../data/elements_data.dart';
import '../game/quiz_engine.dart';
import '../models/chemical_element.dart';
import 'element_detail_screen.dart';

/// Modalidade 2 — "De qual elemento é esta dica?"
///
/// Mostra uma informação sobre o elemento (família e estado no fácil,
/// curiosidade/uso no médio, massa e posição no difícil) e 3 opções de
/// elementos. Ao responder, revela o elemento e permite abrir a ficha
/// completa dele.
class ClueQuizScreen extends StatefulWidget {
  const ClueQuizScreen({super.key});

  @override
  State<ClueQuizScreen> createState() => _ClueQuizScreenState();
}

class _ClueQuizScreenState extends State<ClueQuizScreen> {
  ClueDifficulty _difficulty = ClueDifficulty.facil;
  List<ClueQuestion> _questions = [];
  int _index = 0;
  int _correct = 0;
  ChemicalElement? _answered;
  bool _started = false;

  void _start(ClueDifficulty difficulty) {
    setState(() {
      _difficulty = difficulty;
      _questions = QuizEngine().clueRound(difficulty);
      _index = 0;
      _correct = 0;
      _answered = null;
      _started = true;
    });
  }

  bool get _finished => _started && _index >= _questions.length;

  void _answer(ChemicalElement option) {
    if (_answered != null) return;
    setState(() {
      _answered = option;
      if (option == _questions[_index].element) _correct++;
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
          child: !_started
              ? _buildDifficultyPicker()
              : _finished
                  ? _buildResult()
                  : _buildQuestion(),
        ),
      ),
    );
  }

  Widget _header(String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'De qual elemento é a dica?',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(subtitle,
                    style:
                        const TextStyle(fontSize: 13, color: Colors.white70)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDifficultyPicker() {
    return Column(
      children: [
        _header('Leia a informação e escolha o elemento certo.'),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _difficultyTile(
                ClueDifficulty.facil,
                'Fácil',
                'Dica de família e estado físico. Ex.: "é um gás nobre '
                    'e está no estado gasoso".',
                Icons.sentiment_satisfied_alt,
                Colors.greenAccent,
              ),
              _difficultyTile(
                ClueDifficulty.medio,
                'Médio',
                'Curiosidade e uso do elemento no dia a dia, sem dizer '
                    'o nome dele.',
                Icons.psychology_alt,
                Colors.amberAccent,
              ),
              _difficultyTile(
                ClueDifficulty.dificil,
                'Difícil',
                'Massa atômica, período e grupo. Para quem já conhece '
                    'a tabela de cor.',
                Icons.local_fire_department,
                Colors.redAccent,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _difficultyTile(ClueDifficulty difficulty, String title,
      String subtitle, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        child: ListTile(
          onTap: () => _start(difficulty),
          leading: CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.25),
            child: Icon(icon, color: color),
          ),
          title: Text(title,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold)),
          subtitle:
              Text(subtitle, style: const TextStyle(color: Colors.white70)),
          trailing: const Icon(Icons.play_arrow, color: Colors.white70),
        ),
      ),
    );
  }

  Widget _buildQuestion() {
    final question = _questions[_index];
    final element = question.element;
    final revealed = _answered != null;
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => setState(() => _started = false),
                icon: const Icon(Icons.close, color: Colors.white),
              ),
              Expanded(
                child: Text(
                  'Dicas — ${_difficulty.name}',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold),
                ),
              ),
              Text('${_index + 1}/${_questions.length}',
                  style: const TextStyle(color: Colors.white70)),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
            ),
            child: Column(
              children: [
                const Icon(Icons.lightbulb_outline,
                    color: Colors.amberAccent, size: 34),
                const SizedBox(height: 12),
                Text(
                  question.clue,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 17, height: 1.45),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          for (final option in question.options) ...[
            _optionButton(option, element),
            const SizedBox(height: 10),
          ],
          if (revealed) ...[
            const SizedBox(height: 6),
            Text(
              _answered == element
                  ? 'Acertou! É o ${element.namePt} (${element.symbol}).'
                  : 'Era o ${element.namePt} (${element.symbol}), da '
                      'família ${ElementsData.categoryNames[element.category]}.',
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
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ElementDetailScreen(element: element),
                      ),
                    ),
                    child: const Text('Ver ficha do elemento'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: () => setState(() {
                      _answered = null;
                      _index++;
                    }),
                    child: Text(_index + 1 >= _questions.length
                        ? 'Ver resultado'
                        : 'Próxima dica'),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _optionButton(ChemicalElement option, ChemicalElement correct) {
    final revealed = _answered != null;
    Color? background;
    if (revealed && option == correct) background = Colors.green.shade700;
    if (revealed && option == _answered && option != correct) {
      background = Colors.red.shade700;
    }
    return FilledButton.tonal(
      onPressed: revealed ? null : () => _answer(option),
      style: FilledButton.styleFrom(
        backgroundColor: background,
        disabledBackgroundColor: background,
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      child: Text(
        '${option.namePt} (${option.symbol})',
        style: const TextStyle(fontSize: 16, color: Colors.white),
      ),
    );
  }

  Widget _buildResult() {
    final total = _questions.length;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.emoji_events, size: 72, color: Colors.amberAccent),
            const SizedBox(height: 16),
            const Text(
              'Rodada concluída!',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Você acertou $_correct de $total dicas '
              'no nível ${_difficulty.name}.',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 15),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => _start(_difficulty),
              child: const Text('Jogar de novo'),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () => setState(() => _started = false),
              child: const Text('Trocar de nível'),
            ),
          ],
        ),
      ),
    );
  }
}
