import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../data/elements_data.dart';
import '../models/chemical_element.dart';
import '../widgets/element_card.dart';
import '../widgets/periodic_table.dart';
import '../widgets/success_animation.dart';
import '../widgets/element_detail_dialog.dart';
import '../services/progress_store.dart';

class GameScreen extends StatefulWidget {
  final int level;
  final VoidCallback onBackToMenu;
  final VoidCallback? onNextLevel;

  const GameScreen({
    super.key,
    required this.level,
    required this.onBackToMenu,
    this.onNextLevel,
  });

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  late List<ChemicalElement> availableElements;
  late Map<String, ChemicalElement> placedElements;
  late List<ChemicalElement> targetElements;
  late int totalElements;
  late int placedCount;

  bool showSuccess = false;
  bool showFailureFeedback = false;
  bool isChecking = false;

  // Timer & Hint State
  Timer? _timer;
  int _secondsElapsed = 0;
  int hintsUsed = 0;
  String? hintSlotKey;
  Timer? _hintTimer;

  // Victory Stats
  int earnedStars = 3;
  int finalScore = 1000;

  late AnimationController _shakeController;
  List<AnimationController> _fallControllers = [];
  Map<String, Offset> fallingElements = {};
  List<ChemicalElement> wrongElements = [];

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _initLevel();
  }

  void _initLevel() {
    targetElements = ElementsData.getLevelElements(widget.level);
    totalElements = targetElements.length;
    availableElements = List.from(targetElements)..shuffle(Random());
    placedElements = {};
    placedCount = 0;
    showSuccess = false;
    showFailureFeedback = false;
    isChecking = false;
    fallingElements = {};
    wrongElements = [];
    _secondsElapsed = 0;
    hintsUsed = 0;
    hintSlotKey = null;

    _startTimer();

    for (var controller in _fallControllers) {
      controller.dispose();
    }
    _fallControllers = [];
  }

  void _startTimer() {
    _timer?.cancel();
    _secondsElapsed = 0;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted && !showSuccess) {
        setState(() {
          _secondsElapsed++;
        });
      }
    });
  }

  @override
  void didUpdateWidget(GameScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.level != widget.level) {
      _initLevel();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _hintTimer?.cancel();
    _shakeController.dispose();
    for (var controller in _fallControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  String _formatTime(int seconds) {
    final mins = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  void _onElementDropped(
      ChemicalElement element, int slotPeriod, int slotGroup) {
    if (isChecking || showSuccess) return;

    setState(() {
      final slotKey = '$slotPeriod-$slotGroup';

      // If slot already contained an element, return that previous element to available pool
      if (placedElements.containsKey(slotKey)) {
        final prevElem = placedElements[slotKey]!;
        if (!availableElements.any((e) => e.symbol == prevElem.symbol)) {
          availableElements.add(prevElem);
        }
      } else {
        placedCount++;
      }

      availableElements.removeWhere((e) => e.symbol == element.symbol);
      placedElements[slotKey] = element;
    });

    // Check if all slots are filled
    if (placedCount >= totalElements) {
      _checkAllPlacements();
    }
  }

  void _onElementRemoved(ChemicalElement element) {
    if (isChecking || showSuccess) return;

    setState(() {
      // Find which slot holds this element
      String? targetKey;
      placedElements.forEach((key, val) {
        if (val.symbol == element.symbol) {
          targetKey = key;
        }
      });

      if (targetKey != null) {
        placedElements.remove(targetKey);
        if (!availableElements.any((e) => e.symbol == element.symbol)) {
          availableElements.add(element);
        }
        placedCount--;
      }
    });
  }

  void _triggerHint() {
    if (showSuccess || isChecking) return;

    // Find a target slot that is either empty or has a wrong element
    ChemicalElement? missingElem;
    String? missingKey;

    for (var elem in targetElements) {
      final key = '${elem.period}-${elem.group}';
      final currentInSlot = placedElements[key];
      if (currentInSlot == null || currentInSlot.symbol != elem.symbol) {
        missingElem = elem;
        missingKey = key;
        break;
      }
    }

    if (missingElem != null && missingKey != null) {
      setState(() {
        hintsUsed++;
        hintSlotKey = missingKey;
      });

      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.lightbulb, color: Colors.amberAccent),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Dica: O elemento ${missingElem.namePt} (${missingElem.symbol}) pertence ao Período ${missingElem.period}, Grupo ${missingElem.group}!',
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          backgroundColor: const Color(0xFF0f3460),
          duration: const Duration(seconds: 4),
          behavior: SnackBarBehavior.floating,
        ),
      );

      _hintTimer?.cancel();
      _hintTimer = Timer(const Duration(seconds: 5), () {
        if (mounted) {
          setState(() {
            hintSlotKey = null;
          });
        }
      });
    }
  }

  void _checkAllPlacements() {
    setState(() {
      isChecking = true;
    });

    wrongElements = [];
    final List<String> wrongKeys = [];

    placedElements.forEach((key, element) {
      final parts = key.split('-');
      final slotPeriod = int.parse(parts[0]);
      final slotGroup = int.parse(parts[1]);

      if (element.period != slotPeriod || element.group != slotGroup) {
        wrongElements.add(element);
        wrongKeys.add(key);
      }
    });

    if (wrongElements.isEmpty) {
      // Calculate score & stars
      _calculateScoreAndStars();
      ProgressStore().saveDragScore(widget.level, finalScore);

      setState(() {
        showSuccess = true;
        isChecking = false;
      });
    } else {
      // Some wrong - animate falling and return them
      _animateFalling(wrongElements, wrongKeys);
    }
  }

  void _calculateScoreAndStars() {
    // Base 1000 pts
    int score = 1000 - (_secondsElapsed * 2) - (hintsUsed * 75);
    if (score < 100) score = 100;

    int stars = 3;
    if (_secondsElapsed > totalElements * 15 || hintsUsed >= 3) {
      stars = 1;
    } else if (_secondsElapsed > totalElements * 8 || hintsUsed >= 1) {
      stars = 2;
    }

    earnedStars = stars;
    finalScore = score;
  }

  void _animateFalling(List<ChemicalElement> wrongs, List<String> wrongKeys) {
    _fallControllers = [];

    for (int i = 0; i < wrongs.length; i++) {
      final controller = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 800),
      );
      _fallControllers.add(controller);

      final element = wrongs[i];
      final slotKey = wrongKeys[i];

      controller.forward().whenComplete(() {
        setState(() {
          placedElements.remove(slotKey);
          if (!availableElements.any((e) => e.symbol == element.symbol)) {
            availableElements.add(element);
          }
          placedCount--;
          fallingElements.remove(element.symbol);
        });

        if (i == wrongs.length - 1) {
          setState(() {
            isChecking = false;
            showFailureFeedback = true;
          });
          _shakeController.forward(from: 0);

          Future.delayed(const Duration(seconds: 2), () {
            if (mounted) {
              setState(() {
                showFailureFeedback = false;
              });
            }
          });
        }
      });
    }

    setState(() {
      for (var element in wrongs) {
        fallingElements[element.symbol] = const Offset(0, 200);
      }
    });

    for (var controller in _fallControllers) {
      controller.forward();
    }
  }

  void _nextLevel() {
    if (widget.level < 5 && widget.onNextLevel != null) {
      widget.onNextLevel!();
    }
  }

  void _restartLevel() {
    setState(() {
      _initLevel();
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final isSmallScreen = screenSize.width < 600;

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
          child: Stack(
            children: [
              Column(
                children: [
                  // Header
                  _buildHeader(isSmallScreen),

                  // Game area
                  Expanded(
                    child: isSmallScreen
                        ? _buildMobileLayout()
                        : _buildDesktopLayout(),
                  ),
                ],
              ),

              // Success overlay
              if (showSuccess)
                SuccessAnimation(
                  onComplete: () {},
                ),

              // Victory Dialog Card (shown after success)
              if (showSuccess)
                Positioned.fill(
                  child: Center(
                    child: SingleChildScrollView(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 24),
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color:
                              const Color(0xFF1a1a2e).withValues(alpha: 0.95),
                          borderRadius: BorderRadius.circular(24),
                          border:
                              Border.all(color: Colors.greenAccent, width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.green.withValues(alpha: 0.3),
                              blurRadius: 24,
                              spreadRadius: 4,
                            )
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'FASE CONCLUÍDA!',
                              style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Colors.greenAccent,
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(height: 16),

                            // Stars Display
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(3, (index) {
                                return Icon(
                                  index < earnedStars
                                      ? Icons.star
                                      : Icons.star_border,
                                  color: Colors.amberAccent,
                                  size: 44,
                                );
                              }),
                            ),
                            const SizedBox(height: 20),

                            // Metrics summary
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _buildStatColumn(
                                  icon: Icons.timer,
                                  label: 'Tempo',
                                  value: _formatTime(_secondsElapsed),
                                ),
                                _buildStatColumn(
                                  icon: Icons.lightbulb,
                                  label: 'Dicas',
                                  value: '$hintsUsed',
                                ),
                                _buildStatColumn(
                                  icon: Icons.workspace_premium,
                                  label: 'Pontos',
                                  value: '$finalScore',
                                ),
                              ],
                            ),
                            const SizedBox(height: 28),

                            // Action buttons
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                ElevatedButton.icon(
                                  onPressed: _restartLevel,
                                  icon: const Icon(Icons.refresh),
                                  label: const Text('REINICIAR'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        Colors.white.withValues(alpha: 0.15),
                                    foregroundColor: Colors.white,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 12),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                if (widget.level < 5)
                                  ElevatedButton.icon(
                                    onPressed: _nextLevel,
                                    icon: const Icon(Icons.arrow_forward),
                                    label: const Text('PRÓXIMA FASE'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.green,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20, vertical: 12),
                                      textStyle: const TextStyle(
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            TextButton.icon(
                              onPressed: widget.onBackToMenu,
                              icon:
                                  const Icon(Icons.home, color: Colors.white70),
                              label: const Text('MENU PRINCIPAL',
                                  style: TextStyle(color: Colors.white70)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatColumn(
      {required IconData icon, required String label, required String value}) {
    return Column(
      children: [
        Icon(icon, color: Colors.amberAccent, size: 24),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
              fontSize: 12, color: Colors.white.withValues(alpha: 0.6)),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildHeader(bool isSmallScreen) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          IconButton(
            onPressed: widget.onBackToMenu,
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  'Nível ${widget.level}: ${ElementsData.getLevelName(widget.level)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.timer_outlined,
                        size: 14, color: Colors.amber.withValues(alpha: 0.8)),
                    const SizedBox(width: 4),
                    Text(
                      _formatTime(_secondsElapsed),
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.amber,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '$placedCount / $totalElements posicionados',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.white.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Hint Button
          IconButton(
            onPressed: _triggerHint,
            icon: const Icon(Icons.lightbulb, color: Colors.amberAccent),
            tooltip: 'Pedir Dica',
          ),

          // Restart Button
          IconButton(
            onPressed: _restartLevel,
            icon: const Icon(Icons.refresh, color: Colors.white),
            tooltip: 'Reiniciar',
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      children: [
        // Element pool (left side)
        Expanded(
          flex: 1,
          child: _buildElementPool(),
        ),
        // Periodic table (right side)
        Expanded(
          flex: 3,
          child: _buildPeriodicTableArea(),
        ),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      children: [
        // Periodic table (top)
        Expanded(
          flex: 2,
          child: _buildPeriodicTableArea(),
        ),
        // Element pool (bottom)
        SizedBox(
          height: 130,
          child: _buildElementPool(),
        ),
      ],
    );
  }

  Widget _buildElementPool() {
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  'Reserva (${availableElements.length}):',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  'Toque p/ detalhes',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.white.withValues(alpha: 0.4),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Expanded(
            child: availableElements.isEmpty
                ? Center(
                    child: Text(
                      'Todos posicionados! Verificando...',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.greenAccent.withValues(alpha: 0.8),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  )
                : SingleChildScrollView(
                    child: Center(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: availableElements.map((element) {
                          return _buildDraggableElement(element);
                        }).toList(),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildDraggableElement(ChemicalElement element) {
    return Draggable<ChemicalElement>(
      data: element,
      feedback: Material(
        color: Colors.transparent,
        child: ElementCard(
          element: element,
          size: 70,
          isDragging: true,
          showAtomicNumber: false,
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: ElementCard(
          element: element,
          size: 60,
          showAtomicNumber: false,
        ),
      ),
      child: ElementCard(
        element: element,
        size: widget.level == 5 ? 46 : 58,
        showAtomicNumber: false,
        onTap: () => ElementDetailDialog.show(context, element),
      ),
    );
  }

  Widget _buildPeriodicTableArea() {
    return Container(
      margin: const EdgeInsets.all(8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: showFailureFeedback
              ? Colors.red.withValues(alpha: 0.5)
              : Colors.white.withValues(alpha: 0.1),
          width: showFailureFeedback ? 2 : 1,
        ),
      ),
      child: SingleChildScrollView(
        child: Center(
          child: AnimatedBuilder(
            animation: _shakeController,
            builder: (context, child) {
              final shake = showFailureFeedback
                  ? sin(_shakeController.value * pi * 8) * 8
                  : 0.0;
              return Transform.translate(
                offset: Offset(shake, 0),
                child: PeriodicTable(
                  level: widget.level,
                  placedElements: placedElements,
                  targetElements: targetElements,
                  slotSize: widget.level == 5 ? 40 : 54,
                  hintSlotKey: hintSlotKey,
                  onElementDropped: _onElementDropped,
                  onElementRemoved: _onElementRemoved,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
