import 'package:flutter/material.dart';

import '../data/equations_data.dart';
import '../services/progress_store.dart';

/// Modalidade complementar — Laboratório: balancear equações.
///
/// Ajuste os coeficientes (números na frente das substâncias) até os
/// átomos de cada elemento serem iguais dos dois lados: nada se cria,
/// nada se perde. O contador mostra ao vivo o que falta.
class BalanceScreen extends StatefulWidget {
  const BalanceScreen({super.key});

  @override
  State<BalanceScreen> createState() => _BalanceScreenState();
}

class _BalanceScreenState extends State<BalanceScreen> {
  int _equationIndex = 0;
  late List<int> _coefficients;
  int _solved = 0;
  bool _checked = false;

  ChemicalEquation get _equation => EquationsData.all[_equationIndex];

  @override
  void initState() {
    super.initState();
    _resetCoefficients();
  }

  void _resetCoefficients() {
    _coefficients = List.filled(_equation.termCount, 1);
    _checked = false;
  }

  void _change(int index, int delta) {
    setState(() {
      final next = _coefficients[index] + delta;
      if (next >= 1 && next <= 12) {
        _coefficients[index] = next;
        _checked = false;
      }
    });
  }

  Future<void> _check() async {
    setState(() => _checked = true);
    if (_equation.isBalanced(_coefficients)) {
      _solved++;
      await ProgressStore().saveBalanceSolved(_solved);
    }
  }

  void _next() {
    setState(() {
      _equationIndex = (_equationIndex + 1) % EquationsData.all.length;
      _resetCoefficients();
    });
  }

  @override
  Widget build(BuildContext context) {
    final balanced = _checked && _equation.isBalanced(_coefficients);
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
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Laboratório: balancear',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Iguale os átomos dos dois lados da equação.',
                            style:
                                TextStyle(fontSize: 13, color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                    Chip(
                      avatar: const Icon(Icons.science, size: 16),
                      label: Text(
                          '${_equationIndex + 1}/${EquationsData.all.length}'),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  _equation.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.amberAccent,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _equation.explanation,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70, height: 1.4),
                ),
                const SizedBox(height: 24),
                _buildEquation(),
                const SizedBox(height: 24),
                _buildAtomCounter(),
                const SizedBox(height: 24),
                if (balanced) ...[
                  const Text(
                    'Equação balanceada! Os átomos se conservaram.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.greenAccent,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 14),
                  FilledButton(
                    onPressed: _next,
                    child: const Text('Próxima equação'),
                  ),
                ] else ...[
                  if (_checked)
                    const Padding(
                      padding: EdgeInsets.only(bottom: 14),
                      child: Text(
                        'Ainda não balanceou. Olhe o contador: qual '
                        'elemento está sobrando ou faltando?',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.orangeAccent),
                      ),
                    ),
                  FilledButton(
                    onPressed: _check,
                    child: const Text('Conferir'),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton(
                    onPressed: () => setState(_resetCoefficients),
                    child: const Text('Recomeçar esta equação'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEquation() {
    final widgets = <Widget>[];
    var index = 0;
    void addSide(List<Substance> substances) {
      for (var i = 0; i < substances.length; i++) {
        if (i > 0) widgets.add(_operator('+'));
        widgets.add(_term(index++, substances[i]));
      }
    }

    addSide(_equation.reactants);
    widgets.add(_operator('→'));
    addSide(_equation.products);

    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      runSpacing: 12,
      children: widgets,
    );
  }

  Widget _operator(String symbol) => Text(
        symbol,
        style: const TextStyle(
            color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
      );

  Widget _term(int index, Substance substance) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: () => _change(index, 1),
                icon: const Icon(Icons.add_circle_outline,
                    color: Colors.greenAccent, size: 20),
              ),
              Text(
                '${_coefficients[index]}',
                style: const TextStyle(
                  color: Colors.amberAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: () => _change(index, -1),
                icon: const Icon(Icons.remove_circle_outline,
                    color: Colors.redAccent, size: 20),
              ),
            ],
          ),
          const SizedBox(width: 6),
          Text(
            substance.formula,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAtomCounter() {
    final counts = _equation.atomCounts(_coefficients);
    final symbols = {...counts.left.keys, ...counts.right.keys}.toList()
      ..sort();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Column(
        children: [
          const Text(
            'Contador de átomos',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          for (final symbol in symbols)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 40,
                    child: Text(symbol,
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  Text('${counts.left[symbol] ?? 0}',
                      style: const TextStyle(color: Colors.white70)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Icon(
                      counts.left[symbol] == counts.right[symbol]
                          ? Icons.check_circle
                          : Icons.cancel,
                      size: 18,
                      color: counts.left[symbol] == counts.right[symbol]
                          ? Colors.greenAccent
                          : Colors.redAccent,
                    ),
                  ),
                  Text('${counts.right[symbol] ?? 0}',
                      style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
