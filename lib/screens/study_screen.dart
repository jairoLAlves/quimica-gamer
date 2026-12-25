import 'package:flutter/material.dart';
import '../data/elements_data.dart';
import '../models/chemical_element.dart';
import '../widgets/element_card.dart';
import 'element_detail_screen.dart';

class StudyScreen extends StatefulWidget {
  final VoidCallback onBackToMenu;

  const StudyScreen({
    super.key,
    required this.onBackToMenu,
  });

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  String searchQuery = '';
  String selectedCategory = 'all';
  String selectedState = 'all';
  late List<ChemicalElement> filteredElements;

  @override
  void initState() {
    super.initState();
    _updateFilters();
  }

  void _updateFilters() {
    setState(() {
      // Busca limitada e tratada: entrada do usuário nunca vira código,
      // só filtro de texto sobre a lista local.
      final query = searchQuery.trim();
      final safeQuery = query.length > 40 ? query.substring(0, 40) : query;
      filteredElements =
          ElementsData.searchElements(safeQuery, selectedCategory)
              .where((e) => selectedState == 'all' || e.state == selectedState)
              .toList();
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
          child: Column(
            children: [
              // Header
              _buildHeader(),

              // Search Bar
              _buildSearchBar(),

              // Category Filter Chips
              _buildCategoryFilterChips(),
              _buildStateFilterChips(),

              const SizedBox(height: 8),

              // Element Count / Results bar
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        '${filteredElements.length} elemento(s) encontrado(s)',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withValues(alpha: 0.6),
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Toque p/ ver detalhes',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.amber.withValues(alpha: 0.8),
                          fontStyle: FontStyle.italic,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.end,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              // Grid of Elements
              Expanded(
                child: filteredElements.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.search_off,
                                size: 64,
                                color: Colors.white.withValues(alpha: 0.3)),
                            const SizedBox(height: 12),
                            Text(
                              'Nenhum elemento encontrado.',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white.withValues(alpha: 0.5),
                              ),
                            ),
                          ],
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.all(16),
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 90,
                          childAspectRatio: 1.0,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                        itemCount: filteredElements.length,
                        itemBuilder: (context, index) {
                          final element = filteredElements[index];
                          return ElementCard(
                            element: element,
                            size: 80,
                            onTap: () => _showElementSummary(element),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          IconButton(
            onPressed: widget.onBackToMenu,
            icon: const Icon(Icons.arrow_back, color: Colors.white),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.menu_book, color: Colors.amberAccent, size: 28),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Modo Estudo',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                'Enciclopédia de 118 Elementos Químicos',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: TextField(
        onChanged: (value) {
          searchQuery = value;
          _updateFilters();
        },
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText:
              'Buscar por nome, símbolo ou número atômico (ex: H, Sódio, 79)',
          hintStyle: TextStyle(
              color: Colors.white.withValues(alpha: 0.4), fontSize: 13),
          prefixIcon: const Icon(Icons.search, color: Colors.white54),
          suffixIcon: searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: Colors.white54),
                  onPressed: () {
                    setState(() {
                      searchQuery = '';
                      _updateFilters();
                    });
                  },
                )
              : null,
          filled: true,
          fillColor: Colors.white.withValues(alpha: 0.08),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.2)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Colors.amberAccent),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryFilterChips() {
    final categories = [
      {'key': 'all', 'label': 'Todos'},
      ...ElementsData.categoryNames.entries
          .map((e) => {'key': e.key, 'label': e.value}),
    ];

    return SizedBox(
      height: 44,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = categories[index];
          final isSelected = selectedCategory == cat['key'];
          final categoryColor = cat['key'] == 'all'
              ? Colors.amberAccent
              : (ElementsData.categoryColors[cat['key']] ?? Colors.blueAccent);

          return ChoiceChip(
            label: Text(cat['label']!),
            selected: isSelected,
            selectedColor: categoryColor.withValues(alpha: 0.3),
            backgroundColor: Colors.white.withValues(alpha: 0.05),
            side: BorderSide(
              color: isSelected
                  ? categoryColor
                  : Colors.white.withValues(alpha: 0.2),
              width: isSelected ? 2 : 1,
            ),
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : Colors.white70,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              fontSize: 12,
            ),
            onSelected: (bool selected) {
              if (selected) {
                setState(() {
                  selectedCategory = cat['key']!;
                  _updateFilters();
                });
              }
            },
          );
        },
      ),
    );
  }

  void _showElementSummary(ChemicalElement element) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF16213e),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        final family =
            ElementsData.categoryNames[element.category] ?? element.category;
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  ElementCard(element: element, size: 72),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          element.namePt,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${element.symbol} • número atômico '
                          '${element.atomicNumber} • $family',
                          style: const TextStyle(color: Colors.white70),
                        ),
                        Text(
                          'Massa ${element.atomicMass} u • ${element.state}',
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                element.description,
                style: const TextStyle(color: Colors.white, height: 1.4),
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () {
                  Navigator.pop(sheetContext);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ElementDetailScreen(element: element),
                    ),
                  );
                },
                child: const Text('Ver tudo sobre este elemento'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStateFilterChips() {
    final states = ['all', 'Gás', 'Líquido', 'Sólido', 'Sintético'];
    final labels = {
      'all': 'Todos os estados',
      'Gás': 'Gases',
      'Líquido': 'Líquidos',
      'Sólido': 'Sólidos',
      'Sintético': 'Sintéticos',
    };
    return SizedBox(
      height: 44,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: states.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final state = states[index];
          final isSelected = selectedState == state;
          return ChoiceChip(
            label: Text(labels[state]!),
            selected: isSelected,
            selectedColor: Colors.tealAccent.withValues(alpha: 0.3),
            backgroundColor: Colors.white.withValues(alpha: 0.05),
            side: BorderSide(
              color: isSelected
                  ? Colors.tealAccent
                  : Colors.white.withValues(alpha: 0.2),
              width: isSelected ? 2 : 1,
            ),
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : Colors.white70,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              fontSize: 12,
            ),
            onSelected: (bool selected) {
              if (selected) {
                setState(() {
                  selectedState = state;
                  _updateFilters();
                });
              }
            },
          );
        },
      ),
    );
  }
}
