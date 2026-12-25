import 'package:flutter/material.dart';
import '../models/chemical_element.dart';

class ElementCard extends StatelessWidget {
  final ChemicalElement element;
  final double size;
  final bool isDragging;
  final bool isPlaced;
  final bool isHinted;
  final VoidCallback? onTap;

  /// No jogo de montar a tabela o número atômico fica escondido para
  /// não revelar a ordem dos elementos.
  final bool showAtomicNumber;

  const ElementCard({
    super.key,
    required this.element,
    this.size = 60,
    this.isDragging = false,
    this.isPlaced = false,
    this.isHinted = false,
    this.onTap,
    this.showAtomicNumber = true,
  });

  @override
  Widget build(BuildContext context) {
    final border = isHinted
        ? Border.all(color: Colors.amberAccent, width: 3)
        : Border.all(
            color: isPlaced
                ? Colors.greenAccent
                : Colors.white.withValues(alpha: 0.5),
            width: isPlaced ? 3 : 1,
          );

    final cardWidget = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            element.color.withValues(alpha: isDragging ? 0.75 : 1),
            element.color.withValues(alpha: isDragging ? 0.45 : 0.62),
          ],
        ),
        borderRadius: BorderRadius.circular(size * 0.2),
        border: border,
        boxShadow: [
          BoxShadow(
            color: isHinted
                ? Colors.amber.withValues(alpha: 0.5)
                : Colors.black.withValues(alpha: 0.2),
            blurRadius: isDragging || isHinted ? 12 : 4,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Atomic number (visible if size > 32)
          if (size > 32 && showAtomicNumber)
            Text(
              element.atomicNumber.toString(),
              style: TextStyle(
                fontSize: size * 0.18,
                fontWeight: FontWeight.bold,
                color: Colors.white.withValues(alpha: 0.9),
              ),
            ),

          // Symbol (Always visible)
          Text(
            element.symbol,
            style: TextStyle(
              fontSize: size <= 40 ? size * 0.45 : size * 0.3,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          // Name in Portuguese (Visible if size > 50)
          if (size > 50)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2.0),
              child: Text(
                element.namePt,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: size * 0.13,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
        ],
      ),
    );

    if (onTap != null) {
      return GestureDetector(
        onTap: onTap,
        child: cardWidget,
      );
    }

    return cardWidget;
  }
}
