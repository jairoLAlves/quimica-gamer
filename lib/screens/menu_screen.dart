import 'package:flutter/material.dart';

import '../data/elements_data.dart';
import '../services/progress_store.dart';
import 'balance_screen.dart';
import 'clue_quiz_screen.dart';
import 'game_screen.dart';
import 'study_screen.dart';
import 'symbol_quiz_screen.dart';

/// Menu principal do Química Gamer: um universo de modalidades sobre a
/// tabela periódica, 100% local, sem conta e sem nuvem. Novas
/// modalidades entram como novos cartões sem quebrar as existentes.
class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final _store = ProgressStore();
  Map<int, int> _bestDrag = {};

  @override
  void initState() {
    super.initState();
    _loadBest();
  }

  Future<void> _loadBest() async {
    final best = <int, int>{};
    for (var level = 1; level <= 5; level++) {
      best[level] = await _store.bestDragScore(level);
    }
    if (!mounted) return;
    setState(() => _bestDrag = best);
  }

  void _push(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen))
        .then((_) => _loadBest());
  }

  void _startDragGame(int level) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GameScreen(
          level: level,
          onBackToMenu: () => Navigator.pop(context),
          onNextLevel: level < 5 ? () => _startDragGame(level + 1) : null,
        ),
      ),
    ).then((_) => _loadBest());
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
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.1),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.2),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withValues(alpha: 0.2),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.science_rounded,
                    size: 54,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'QUÍMICA GAMER',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Aprenda química jogando — sem internet, sem conta, '
                  'no seu aparelho.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: 28),
                _sectionTitle('MODALIDADES'),
                _modalityCard(
                  icon: Icons.help_outline,
                  color: const Color(0xFFFF6EC7),
                  title: 'Qual é o elemento?',
                  subtitle: 'Veja o símbolo e acerte o nome entre 5 opções. '
                      'Famílias menores primeiro; 60% libera a próxima.',
                  onTap: () => _push(const SymbolQuizHomeScreen()),
                ),
                _modalityCard(
                  icon: Icons.lightbulb_outline,
                  color: Colors.amberAccent,
                  title: 'De qual elemento é a dica?',
                  subtitle: 'Uma informação sobre o elemento e 3 opções: do '
                      'fácil (família e estado) ao difícil (massa e posição).',
                  onTap: () => _push(const ClueQuizScreen()),
                ),
                _modalityCard(
                  icon: Icons.science_outlined,
                  color: Colors.tealAccent,
                  title: 'Laboratório: balancear equações',
                  subtitle: 'Ajuste os coeficientes até os átomos igualarem '
                      'dos dois lados.',
                  onTap: () => _push(const BalanceScreen()),
                ),
                _modalityCard(
                  icon: Icons.menu_book,
                  color: const Color(0xFF74C0FC),
                  title: 'Modo Estudo / Enciclopédia',
                  subtitle: 'Consulta livre dos 118 elementos, com filtros e '
                      'ficha completa de cada um.',
                  onTap: () => _push(
                      StudyScreen(onBackToMenu: () => Navigator.pop(context))),
                ),
                const SizedBox(height: 20),
                _sectionTitle('MONTAR A TABELA (ARRASTAR E SOLTAR)'),
                for (var level = 1; level <= 5; level++) _dragLevelCard(level),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Colors.white.withValues(alpha: 0.6),
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _modalityCard({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
        child: ListTile(
          onTap: onTap,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          leading: CircleAvatar(
            radius: 26,
            backgroundColor: color.withValues(alpha: 0.22),
            child: Icon(icon, color: color, size: 28),
          ),
          title: Text(
            title,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17),
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
          ),
          trailing: const Icon(Icons.arrow_forward_ios,
              color: Colors.white54, size: 18),
        ),
      ),
    );
  }

  Widget _dragLevelCard(int level) {
    final colors = [
      const Color(0xFFFF6EC7),
      const Color(0xFFA9E34D),
      const Color(0xFFFFA94D),
      const Color(0xFFFF6B6B),
      const Color(0xFF74C0FC),
    ];
    final best = _bestDrag[level] ?? 0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
        child: ListTile(
          onTap: () => _startDragGame(level),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: CircleAvatar(
            radius: 26,
            backgroundColor: colors[level - 1].withValues(alpha: 0.25),
            child: Text(
              '$level',
              style: TextStyle(
                color: colors[level - 1],
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ),
          title: Text(
            'Nível $level: ${ElementsData.getLevelName(level)}',
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            '${ElementsData.getLevelDescription(level)}'
            '${best > 0 ? ' • recorde: $best pts' : ''}',
            style: TextStyle(color: Colors.white.withValues(alpha: 0.7)),
          ),
          trailing: const Icon(Icons.drag_indicator, color: Colors.white54),
        ),
      ),
    );
  }
}
