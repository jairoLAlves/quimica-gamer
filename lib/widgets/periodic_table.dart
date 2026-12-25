import 'package:flutter/material.dart';
import '../models/chemical_element.dart';
import '../data/elements_data.dart';
import 'element_card.dart';

class PeriodicTableSlot extends StatelessWidget {
  final ChemicalElement? element;
  final int period;
  final int group;
  final double slotSize;
  final bool showEmpty;
  final bool highlight;
  final bool isHinted;
  final Function(ChemicalElement element, int slotPeriod, int slotGroup)
      onElementDropped;
  final Function(ChemicalElement) onElementRemoved;

  const PeriodicTableSlot({
    super.key,
    this.element,
    required this.period,
    required this.group,
    this.slotSize = 50,
    this.showEmpty = true,
    this.highlight = false,
    this.isHinted = false,
    required this.onElementDropped,
    required this.onElementRemoved,
  });

  @override
  Widget build(BuildContext context) {
    return DragTarget<ChemicalElement>(
      onWillAcceptWithDetails: (details) {
        // Accept any dragged element if slot is empty and is a target slot for current level
        return element == null && showEmpty;
      },
      onAcceptWithDetails: (details) {
        onElementDropped(details.data, period, group);
      },
      builder: (context, candidateData, rejectedData) {
        final isHovering = candidateData.isNotEmpty;

        if (element != null) {
          return GestureDetector(
            onTap: () => onElementRemoved(element!),
            child: ElementCard(
              element: element!,
              size: slotSize,
              isPlaced: true,
              showAtomicNumber: false,
            ),
          );
        }

        return Container(
          width: slotSize,
          height: slotSize,
          decoration: BoxDecoration(
            color: isHovering
                ? Colors.green.withValues(alpha: 0.3)
                : (isHinted
                    ? Colors.amber.withValues(alpha: 0.3)
                    : (highlight
                        ? Colors.white.withValues(alpha: 0.1)
                        : Colors.white.withValues(alpha: 0.05))),
            borderRadius: BorderRadius.circular(slotSize * 0.2),
            border: Border.all(
              color: isHovering
                  ? Colors.greenAccent
                  : (isHinted
                      ? Colors.amberAccent
                      : (highlight
                          ? Colors.white.withValues(alpha: 0.4)
                          : Colors.white.withValues(alpha: 0.15))),
              width: isHovering || isHinted ? 2 : 1,
            ),
            boxShadow: isHinted
                ? [
                    BoxShadow(
                      color: Colors.amber.withValues(alpha: 0.4),
                      blurRadius: 8,
                      spreadRadius: 1,
                    )
                  ]
                : null,
          ),
          child: showEmpty
              ? Center(
                  child: Text(
                    '$period,$group',
                    style: TextStyle(
                      fontSize: slotSize * 0.2,
                      color: isHinted
                          ? Colors.amberAccent
                          : Colors.white.withValues(alpha: 0.25),
                      fontWeight:
                          isHinted ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                )
              : null,
        );
      },
    );
  }
}

class PeriodicTable extends StatelessWidget {
  final int level;
  final Map<String, ChemicalElement> placedElements;
  final List<ChemicalElement> targetElements;
  final double slotSize;
  final String? hintSlotKey;
  final Function(ChemicalElement element, int slotPeriod, int slotGroup)
      onElementDropped;
  final Function(ChemicalElement) onElementRemoved;

  const PeriodicTable({
    super.key,
    required this.level,
    required this.placedElements,
    required this.targetElements,
    this.slotSize = 50,
    this.hintSlotKey,
    required this.onElementDropped,
    required this.onElementRemoved,
  });

  @override
  Widget build(BuildContext context) {
    Widget tableContent;
    switch (level) {
      case 1:
        tableContent = _buildNobleGasesTable();
        break;
      case 2:
        tableContent = _buildSemimetalsTable();
        break;
      case 3:
        tableContent = _buildAlkaliTable();
        break;
      case 4:
        tableContent = _buildHalogensAndNonMetalsTable();
        break;
      case 5:
        tableContent = _buildFullTable();
        break;
      default:
        tableContent = _buildNobleGasesTable();
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        tableContent,
        const SizedBox(height: 16),
        _buildCategoryLegend(),
      ],
    );
  }

  Widget _buildNobleGasesTable() {
    final periods = [1, 2, 3, 4, 5, 6, 7];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Grupo 18 - Gases Nobres',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white.withValues(alpha: 0.9),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              children: periods.map((period) {
                final key = '$period-18';
                final isHinted = hintSlotKey == key;
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Container(
                        width: 50,
                        height: slotSize,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 8),
                        child: Text(
                          'P$period',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white.withValues(alpha: 0.7),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      PeriodicTableSlot(
                        element: placedElements[key],
                        period: period,
                        group: 18,
                        slotSize: slotSize,
                        showEmpty: true,
                        highlight: targetElements
                            .any((e) => e.period == period && e.group == 18),
                        isHinted: isHinted,
                        onElementDropped: onElementDropped,
                        onElementRemoved: onElementRemoved,
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSemimetalsTable() {
    final semimetalPositions = [
      [2, 13],
      [3, 14],
      [4, 14],
      [4, 15],
      [5, 15],
      [5, 16],
      [6, 16]
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Semimetais - Metaloides',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white.withValues(alpha: 0.9),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: semimetalPositions.map((pos) {
            final period = pos[0];
            final group = pos[1];
            final key = '$period-$group';
            final isHinted = hintSlotKey == key;

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'P$period G$group',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
                const SizedBox(height: 4),
                PeriodicTableSlot(
                  element: placedElements[key],
                  period: period,
                  group: group,
                  slotSize: slotSize,
                  showEmpty: true,
                  highlight: true,
                  isHinted: isHinted,
                  onElementDropped: onElementDropped,
                  onElementRemoved: onElementRemoved,
                ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildAlkaliTable() {
    final alkaliPositions = [
      // Metais Alcalinos (Grupo 1, P2-P7)
      [2, 1], [3, 1], [4, 1], [5, 1], [6, 1], [7, 1],
      // Metais Alcalino-Terrosos (Grupo 2, P2-P7)
      [2, 2], [3, 2], [4, 2], [5, 2], [6, 2], [7, 2],
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Metais Alcalinos & Alcalino-Terrosos',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white.withValues(alpha: 0.9),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: alkaliPositions.map((pos) {
            final period = pos[0];
            final group = pos[1];
            final key = '$period-$group';
            final isHinted = hintSlotKey == key;

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'P$period G$group',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
                const SizedBox(height: 4),
                PeriodicTableSlot(
                  element: placedElements[key],
                  period: period,
                  group: group,
                  slotSize: slotSize,
                  showEmpty: true,
                  highlight: true,
                  isHinted: isHinted,
                  onElementDropped: onElementDropped,
                  onElementRemoved: onElementRemoved,
                ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildHalogensAndNonMetalsTable() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Halogênios & Não-Metais',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white.withValues(alpha: 0.9),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          alignment: WrapAlignment.center,
          children: targetElements.map((elem) {
            final period = elem.period;
            final group = elem.group;
            final key = '$period-$group';
            final isHinted = hintSlotKey == key;

            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'P$period G$group',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ),
                const SizedBox(height: 4),
                PeriodicTableSlot(
                  element: placedElements[key],
                  period: period,
                  group: group,
                  slotSize: slotSize,
                  showEmpty: true,
                  highlight: true,
                  isHinted: isHinted,
                  onElementDropped: onElementDropped,
                  onElementRemoved: onElementRemoved,
                ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildFullTable() {
    final double actualSlotSize = slotSize * 0.85;
    final double totalCellSize = actualSlotSize + 2;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Tabela Periódica Completa',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white.withValues(alpha: 0.9),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(width: 40),
            for (int g = 1; g <= 18; g++)
              Container(
                width: totalCellSize,
                height: 24,
                alignment: Alignment.center,
                child: Text(
                  '$g',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white.withValues(alpha: 0.5),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        for (int p = 1; p <= 9; p++) ...[
          if (p == 8) const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 40,
                height: totalCellSize,
                alignment: Alignment.center,
                child: Text(
                  p > 7 ? '' : '$p',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.6),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              for (int g = 1; g <= 18; g++)
                Builder(builder: (context) {
                  final key = '$p-$g';
                  final isTarget =
                      targetElements.any((e) => e.period == p && e.group == g);
                  final hasElement = placedElements.containsKey(key);
                  final isHinted = hintSlotKey == key;

                  if (!isTarget && !hasElement) {
                    return SizedBox(
                        width: totalCellSize, height: totalCellSize);
                  }

                  return Padding(
                    padding: const EdgeInsets.all(1),
                    child: PeriodicTableSlot(
                      element: placedElements[key],
                      period: p,
                      group: g,
                      slotSize: actualSlotSize,
                      showEmpty: isTarget,
                      highlight: isTarget,
                      isHinted: isHinted,
                      onElementDropped: onElementDropped,
                      onElementRemoved: onElementRemoved,
                    ),
                  );
                }),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildCategoryLegend() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Wrap(
        spacing: 12,
        runSpacing: 6,
        alignment: WrapAlignment.center,
        children: ElementsData.categoryNames.entries.map((entry) {
          final color = ElementsData.categoryColors[entry.key] ?? Colors.grey;
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 4),
              Text(
                entry.value,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }
}
