/// Uma substância de uma equação: fórmula exibida e átomos por elemento.
class Substance {
  final String formula; // ex.: 'H₂O'
  final Map<String, int> atoms; // ex.: {'H': 2, 'O': 1}

  const Substance(this.formula, this.atoms);
}

/// Equação para balancear ajustando os coeficientes (números na frente).
class ChemicalEquation {
  final String title;
  final String explanation;
  final List<Substance> reactants;
  final List<Substance> products;

  const ChemicalEquation({
    required this.title,
    required this.explanation,
    required this.reactants,
    required this.products,
  });

  int get termCount => reactants.length + products.length;

  /// Conta os átomos de cada lado para os coeficientes dados.
  /// [coefficients] segue a ordem: reagentes e depois produtos.
  ({Map<String, int> left, Map<String, int> right}) atomCounts(
      List<int> coefficients) {
    Map<String, int> count(List<Substance> substances, int offset) {
      final result = <String, int>{};
      for (var i = 0; i < substances.length; i++) {
        final coefficient = coefficients[offset + i];
        substances[i].atoms.forEach((symbol, amount) {
          result[symbol] = (result[symbol] ?? 0) + amount * coefficient;
        });
      }
      return result;
    }

    return (
      left: count(reactants, 0),
      right: count(products, reactants.length),
    );
  }

  bool isBalanced(List<int> coefficients) {
    if (coefficients.length != termCount) return false;
    if (coefficients.any((c) => c < 1)) return false;
    final counts = atomCounts(coefficients);
    final symbols = {...counts.left.keys, ...counts.right.keys};
    return symbols.every((s) => counts.left[s] == counts.right[s]);
  }
}

/// Equações reais, do fácil ao difícil (modalidade complementar de
/// laboratório: balancear é a porta de entrada da estequiometria).
class EquationsData {
  static const List<ChemicalEquation> all = [
    ChemicalEquation(
      title: 'Formação da água',
      explanation: 'Hidrogênio e oxigênio se combinam para formar água. '
          'Conte os átomos de H e de O dos dois lados.',
      reactants: [
        Substance('H₂', {'H': 2}),
        Substance('O₂', {'O': 2}),
      ],
      products: [
        Substance('H₂O', {'H': 2, 'O': 1}),
      ],
    ),
    ChemicalEquation(
      title: 'Formação do gás carbônico',
      explanation: 'O carbono queima no oxigênio e forma CO₂.',
      reactants: [
        Substance('C', {'C': 1}),
        Substance('O₂', {'O': 2}),
      ],
      products: [
        Substance('CO₂', {'C': 1, 'O': 2}),
      ],
    ),
    ChemicalEquation(
      title: 'Síntese da amônia',
      explanation: 'Nitrogênio e hidrogênio formam amônia (NH₃), base dos '
          'fertilizantes. É o processo de Haber.',
      reactants: [
        Substance('N₂', {'N': 2}),
        Substance('H₂', {'H': 2}),
      ],
      products: [
        Substance('NH₃', {'N': 1, 'H': 3}),
      ],
    ),
    ChemicalEquation(
      title: 'Combustão do metano',
      explanation:
          'O metano (gás natural) queima e forma gás carbônico e água.',
      reactants: [
        Substance('CH₄', {'C': 1, 'H': 4}),
        Substance('O₂', {'O': 2}),
      ],
      products: [
        Substance('CO₂', {'C': 1, 'O': 2}),
        Substance('H₂O', {'H': 2, 'O': 1}),
      ],
    ),
    ChemicalEquation(
      title: 'Formação do sal de cozinha',
      explanation: 'Sódio metálico reage com cloro gasoso e forma o cloreto de '
          'sódio, o sal de cozinha.',
      reactants: [
        Substance('Na', {'Na': 1}),
        Substance('Cl₂', {'Cl': 2}),
      ],
      products: [
        Substance('NaCl', {'Na': 1, 'Cl': 1}),
      ],
    ),
    ChemicalEquation(
      title: 'Decomposição da água oxigenada',
      explanation: 'A água oxigenada (H₂O₂) se decompõe em água e oxigênio — '
          'é a espuma que aparece ao limpar um machucado.',
      reactants: [
        Substance('H₂O₂', {'H': 2, 'O': 2}),
      ],
      products: [
        Substance('H₂O', {'H': 2, 'O': 1}),
        Substance('O₂', {'O': 2}),
      ],
    ),
    ChemicalEquation(
      title: 'Combustão do etanol',
      explanation: 'O álcool combustível queima formando CO₂ e água.',
      reactants: [
        Substance('C₂H₆O', {'C': 2, 'H': 6, 'O': 1}),
        Substance('O₂', {'O': 2}),
      ],
      products: [
        Substance('CO₂', {'C': 1, 'O': 2}),
        Substance('H₂O', {'H': 2, 'O': 1}),
      ],
    ),
    ChemicalEquation(
      title: 'Neutralização ácido-base',
      explanation: 'Ácido clorídrico e soda cáustica se neutralizam formando '
          'sal e água.',
      reactants: [
        Substance('HCl', {'H': 1, 'Cl': 1}),
        Substance('NaOH', {'Na': 1, 'O': 1, 'H': 1}),
      ],
      products: [
        Substance('NaCl', {'Na': 1, 'Cl': 1}),
        Substance('H₂O', {'H': 2, 'O': 1}),
      ],
    ),
    ChemicalEquation(
      title: 'Combustão do propano',
      explanation: 'O propano é o gás de botijão de cozinha (GLP).',
      reactants: [
        Substance('C₃H₈', {'C': 3, 'H': 8}),
        Substance('O₂', {'O': 2}),
      ],
      products: [
        Substance('CO₂', {'C': 1, 'O': 2}),
        Substance('H₂O', {'H': 2, 'O': 1}),
      ],
    ),
    ChemicalEquation(
      title: 'Fotossíntese (resumo)',
      explanation: 'A planta usa gás carbônico e água, com luz do Sol, para '
          'produzir glicose e liberar oxigênio.',
      reactants: [
        Substance('CO₂', {'C': 1, 'O': 2}),
        Substance('H₂O', {'H': 2, 'O': 1}),
      ],
      products: [
        Substance('C₆H₁₂O₆', {'C': 6, 'H': 12, 'O': 6}),
        Substance('O₂', {'O': 2}),
      ],
    ),
    ChemicalEquation(
      title: 'Ferrugem (formação do óxido de ferro)',
      explanation: 'O ferro reage com o oxigênio do ar e forma a ferrugem '
          '(Fe₂O₃).',
      reactants: [
        Substance('Fe', {'Fe': 1}),
        Substance('O₂', {'O': 2}),
      ],
      products: [
        Substance('Fe₂O₃', {'Fe': 2, 'O': 3}),
      ],
    ),
    ChemicalEquation(
      title: 'Combustão da glicose (respiração celular)',
      explanation: 'No corpo, a glicose é queimada com oxigênio para gerar '
          'energia — é o inverso da fotossíntese.',
      reactants: [
        Substance('C₆H₁₂O₆', {'C': 6, 'H': 12, 'O': 6}),
        Substance('O₂', {'O': 2}),
      ],
      products: [
        Substance('CO₂', {'C': 1, 'O': 2}),
        Substance('H₂O', {'H': 2, 'O': 1}),
      ],
    ),
  ];
}
