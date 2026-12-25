import 'package:flutter/material.dart';

class ChemicalElement {
  final int atomicNumber;
  final String symbol;
  final String name;
  final String namePt;
  final int period;
  final int group;
  final Color color;
  final String category;
  final String atomicMass;
  final String state; // Gás, Líquido, Sólido, Sintético
  final String description;

  ChemicalElement({
    required this.atomicNumber,
    required this.symbol,
    required this.name,
    required this.namePt,
    required this.period,
    required this.group,
    required this.color,
    required this.category,
    this.atomicMass = '1.0',
    this.state = 'Sólido',
    this.description = 'Elemento químico da tabela periódica.',
  });
}
