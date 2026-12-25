import 'package:flutter/material.dart';

import '../data/elements_data.dart';
import '../models/chemical_element.dart';
import '../widgets/atom_view.dart';
import '../widgets/element_card.dart';

/// Tela inteira de um elemento: tudo o que o jogo sabe sobre ele,
/// com o átomo animado. É o destino do toque na caixa de informações
/// do modo consulta.
class ElementDetailScreen extends StatelessWidget {
  final ChemicalElement element;

  const ElementDetailScreen({super.key, required this.element});

  @override
  Widget build(BuildContext context) {
    final family =
        ElementsData.categoryNames[element.category] ?? element.category;
    final shells = electronShells(element.atomicNumber);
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
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        element.namePt,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    ElementCard(element: element, size: 64),
                  ],
                ),
                const SizedBox(height: 8),
                Center(child: AtomView(element: element, size: 230)),
                const SizedBox(height: 4),
                Text(
                  'Modelo de Bohr simplificado: ${element.atomicNumber} '
                  'prótons e ${element.atomicNumber} elétrons em '
                  '${shells.length} camada(s) (${shells.join(', ')}).',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.65),
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 20),
                _infoCard([
                  ('Símbolo', element.symbol),
                  ('Número atômico', '${element.atomicNumber}'),
                  ('Nome em português', element.namePt),
                  ('Nome em inglês', element.name),
                  ('Massa atômica', '${element.atomicMass} u'),
                  ('Família / grupo da tabela', family),
                  ('Período', '${element.period}'),
                  ('Grupo (coluna)', '${element.group}'),
                  ('Estado em condições normais', element.state),
                ]),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.06),
                    borderRadius: BorderRadius.circular(16),
                    border:
                        Border.all(color: Colors.white.withValues(alpha: 0.12)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.lightbulb_outline,
                              color: Colors.amberAccent, size: 20),
                          SizedBox(width: 8),
                          Text(
                            'Sobre este elemento',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        element.description,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 15,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoCard(List<(String, String)> rows) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++) ...[
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      rows[i].$1,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Flexible(
                    child: Text(
                      rows[i].$2,
                      textAlign: TextAlign.end,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (i < rows.length - 1)
              Divider(color: Colors.white.withValues(alpha: 0.08), height: 1),
          ],
        ],
      ),
    );
  }
}
