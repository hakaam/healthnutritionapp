import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Light Theme Constants & Helpers ---

const Color textDark = Color(0xFF1E1E1E);
const Color textGrey = Color(0xFF555555);
const Color cardWhite = Colors.white;

const Color solidGreen = Color(0xFF529A16);
const Color lightHatchedGreen = Color(0xFF8FD158);
const Color macroRed = Color(0xFFD9453C);
const Color macroBlue = Color(0xFF40A2C8);
const Color macroYellow = Color(0xFFD9A036);

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums ---

enum MacroCategory { carbs, protein, fat }
enum StatTab { calories, macros, weight }
enum RecipeFilter { all, highProtein, lowCarb, vegan }

// ============================================================================
// SCREEN 1: NUTRITION OVERVIEW
// ============================================================================

class TodayNutritionOverviewScreen extends StatefulWidget {
  const TodayNutritionOverviewScreen({super.key});

  @override
  State<TodayNutritionOverviewScreen> createState() => _TodayNutritionOverviewScreenState();
}

class _TodayNutritionOverviewScreenState extends State<TodayNutritionOverviewScreen> {
  void _navigateToSearch() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const RecipeSearchScreen()),
    );
  }

  void _navigateToStats() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const DetailedStatsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with Back Button and Profile
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const FaIcon(FontAwesomeIcons.arrowLeft, color: textDark),
                      onPressed: () {
                        if (Navigator.canPop(context)) {
                          Navigator.pop(context);
                        }
                      },
                    ).animate().fadeIn(duration: 400.ms),
                    const CircleAvatar(
                      radius: 24,
                      backgroundImage: NetworkImage(profileImageUrl),
                    ).animate().scale(delay: 100.ms),
                  ],
                ),
                const SizedBox(height: 16),

                const Text(
                  "Today's Nutrition\nOverview",
                  style: TextStyle(
                    color: textDark,
                    fontSize: 36,
                    fontWeight: FontWeight.w600,
                    height: 1.1,
                    letterSpacing: -0.5,
                  ),
                ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.1),

                const SizedBox(height: 20),

                // Search Bar Container
                GestureDetector(
                  onTap: _navigateToSearch,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 7.0),
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: cardWhite.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: cardWhite, width: 2),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 8),
                        const FaIcon(FontAwesomeIcons.magnifyingGlass, color: textDark, size: 20)
                            .animate()
                            .scale(delay: 200.ms),
                        const SizedBox(width: 12),
                        Expanded(
                          child: const Text(
                            'Search Recipes..',
                            style: TextStyle(color: textGrey, fontSize: 16),
                          ).animate().fadeIn(delay: 300.ms),
                        ),
                        const FaIcon(FontAwesomeIcons.sliders, color: textDark, size: 20)
                            .animate()
                            .fadeIn(delay: 350.ms),
                        const SizedBox(width: 8),
                      ],
                    ),
                  ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
                ),

                const SizedBox(height: 24),

                const Text(
                  'Eaten 3,143',
                  style: TextStyle(color: textGrey, fontSize: 20, fontWeight: FontWeight.w500),
                ).animate().fadeIn(delay: 300.ms),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    const Text(
                      '456',
                      style: TextStyle(
                        color: textDark,
                        fontSize: 100,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -3,
                        height: 1.0,
                      ),
                    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2, duration: 600.ms),
                    const SizedBox(width: 8),
                    const Text(
                      'kcal over',
                      style: TextStyle(color: textDark, fontSize: 28, fontWeight: FontWeight.w500),
                    ).animate().fadeIn(delay: 500.ms),
                  ],
                ),

                const SizedBox(height: 8),

                const Text(
                  'Burned 650',
                  style: TextStyle(color: textGrey, fontSize: 18, fontWeight: FontWeight.w500),
                ).animate().fadeIn(delay: 600.ms),

                const SizedBox(height: 16),

                // Custom Progress Bars
                Row(
                  children: [
                    Expanded(
                      flex: 5,
                      child: Container(
                        height: 20,
                        decoration: BoxDecoration(
                          color: solidGreen,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ).animate().scaleX(alignment: Alignment.centerLeft, delay: 700.ms, duration: 600.ms, curve: Curves.easeOut),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 4,
                      child: SizedBox(
                        height: 20,
                        child: CustomPaint(
                          painter: HatchedBarPainter(color: lightHatchedGreen),
                        ),
                      ).animate().fadeIn(delay: 900.ms),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // See Stats Dropdown Button
                Center(
                  child: GestureDetector(
                    onTap: _navigateToStats,
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 7.0),
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: cardWhite, width: 2),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'See Stats',
                              style: TextStyle(color: textDark, fontSize: 16, fontWeight: FontWeight.w500),
                            ).animate().fadeIn(delay: 1000.ms),
                            const SizedBox(width: 8),
                            const FaIcon(FontAwesomeIcons.chevronDown, color: textDark, size: 16)
                                .animate()
                                .scale(delay: 1050.ms),
                          ],
                        ),
                      ),
                    ).animate().fadeIn(delay: 900.ms).slideY(begin: 0.2),
                  ),
                ),

                const SizedBox(height: 24),

                // Macro Cards Row
                Row(
                  children: [
                    Expanded(child: _buildMacroCard('Carbs', '271 /', ' 359g', macroRed, 0.75, 1100)),
                    Expanded(child: _buildMacroCard('Protein', '202 /', ' 143g', macroBlue, 1.0, 1200)),
                    Expanded(child: _buildMacroCard('Fat', '169 /', ' 359g', macroYellow, 0.45, 1300)),
                  ],
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMacroCard(String title, String currentVal, String totalVal, Color color, double progress, int delay) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7.0),
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(color: textDark, fontSize: 15, fontWeight: FontWeight.w600),
          ).animate().fadeIn(delay: delay.ms).slideX(),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                currentVal,
                style: const TextStyle(color: textDark, fontSize: 16, fontWeight: FontWeight.w600),
              ).animate().fadeIn(delay: (delay + 50).ms),
              Text(
                totalVal,
                style: const TextStyle(color: textGrey, fontSize: 12, fontWeight: FontWeight.w500),
              ).animate().fadeIn(delay: (delay + 100).ms),
            ],
          ),
          const SizedBox(height: 12),
          Stack(
            children: [
              Container(
                height: 8,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              FractionallySizedBox(
                widthFactor: progress > 1.0 ? 1.0 : progress,
                child: Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ).animate().scaleX(alignment: Alignment.centerLeft, delay: (delay + 150).ms, duration: 600.ms, curve: Curves.easeOut),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.1);
  }
}

// ============================================================================
// SCREEN 2: RECIPE SEARCH SCREEN
// ============================================================================

class RecipeSearchScreen extends StatefulWidget {
  const RecipeSearchScreen({super.key});

  @override
  State<RecipeSearchScreen> createState() => _RecipeSearchScreenState();
}

class _RecipeSearchScreenState extends State<RecipeSearchScreen> {
  RecipeFilter _selectedFilter = RecipeFilter.all;

  final List<Map<String, dynamic>> _allRecipes = [
    {'name': 'Grilled Chicken Salad', 'cal': 350, 'protein': '40g', 'filter': RecipeFilter.highProtein, 'icon': FontAwesomeIcons.drumstickBite},
    {'name': 'Avocado Toast', 'cal': 250, 'protein': '8g', 'filter': RecipeFilter.vegan, 'icon': FontAwesomeIcons.leaf},
    {'name': 'Keto Beef Bowl', 'cal': 550, 'protein': '45g', 'filter': RecipeFilter.lowCarb, 'icon': FontAwesomeIcons.bowlFood},
    {'name': 'Protein Pancakes', 'cal': 400, 'protein': '35g', 'filter': RecipeFilter.highProtein, 'icon': FontAwesomeIcons.drumstickBite},
    {'name': 'Vegan Lentil Soup', 'cal': 300, 'protein': '18g', 'filter': RecipeFilter.vegan, 'icon': FontAwesomeIcons.mugHot},
  ];

  List<Map<String, dynamic>> get _filteredRecipes {
    if (_selectedFilter == RecipeFilter.all) return _allRecipes;
    return _allRecipes.where((r) => r['filter'] == _selectedFilter).toList();
  }

  void _onRecipeTap(Map<String, dynamic> recipe) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => RecipeDetailScreen(recipe: recipe)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Discover Recipes', style: TextStyle(color: textDark, fontWeight: FontWeight.w600)),
        iconTheme: const IconThemeData(color: textDark),
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: RecipeFilter.values.map((filter) {
                    final bool isSelected = _selectedFilter == filter;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedFilter = filter),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                        decoration: BoxDecoration(
                          color: isSelected ? solidGreen : cardWhite,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 5,
                              offset: const Offset(0, 2),
                            )
                          ],
                        ),
                        child: Text(
                          filter.name.toUpperCase(),
                          style: TextStyle(
                            color: isSelected ? cardWhite : textGrey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ).animate().fadeIn(duration: 400.ms).slideX(begin: 0.1),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.separated(
                  itemCount: _filteredRecipes.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final recipe = _filteredRecipes[index];
                    return GestureDetector(
                      onTap: () => _onRecipeTap(recipe),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: cardWhite,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            )
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: macroBlue.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: FaIcon(recipe['icon'] as IconData, color: macroBlue, size: 28),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    recipe['name'] as String,
                                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: textDark),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${recipe['cal']} kcal • ${recipe['protein']} protein',
                                    style: const TextStyle(fontSize: 14, color: textGrey),
                                  ),
                                ],
                              ),
                            ),
                            const FaIcon(FontAwesomeIcons.chevronRight, color: textGrey, size: 16),
                          ],
                        ),
                      ).animate().fadeIn(delay: (index * 100).ms).slideY(begin: 0.1),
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
}

// ============================================================================
// SCREEN 3: DETAILED STATS SCREEN
// ============================================================================

class DetailedStatsScreen extends StatefulWidget {
  const DetailedStatsScreen({super.key});

  @override
  State<DetailedStatsScreen> createState() => _DetailedStatsScreenState();
}

class _DetailedStatsScreenState extends State<DetailedStatsScreen> {
  StatTab _selectedTab = StatTab.calories;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detailed Analytics', style: TextStyle(color: textDark, fontWeight: FontWeight.w600)),
        iconTheme: const IconThemeData(color: textDark),
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Custom Tabs
              Row(
                children: StatTab.values.map((tab) {
                  final isSelected = _selectedTab == tab;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _selectedTab = tab),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        decoration: BoxDecoration(
                          color: isSelected ? textDark : cardWhite,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: isSelected
                              ? [BoxShadow(color: textDark.withValues(alpha: 0.2), blurRadius: 8, offset: const Offset(0, 4))]
                              : [],
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          tab.name.toUpperCase(),
                          style: TextStyle(
                            color: isSelected ? cardWhite : textGrey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ).animate().fadeIn(duration: 400.ms),

              const SizedBox(height: 24),

              // Dynamic Chart Area
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: cardWhite,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      )
                    ],
                  ),
                  child: _buildChart(),
                ).animate().scale(duration: 500.ms, curve: Curves.easeOutBack),
              ),
              const SizedBox(height: 16),

              // Bottom Stat Summary
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: solidGreen.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Weekly Average', style: TextStyle(color: textDark, fontSize: 16, fontWeight: FontWeight.w600)),
                    Text(
                      _selectedTab == StatTab.calories ? '2,450 kcal' : 'Excellent',
                      style: const TextStyle(color: solidGreen, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChart() {
    switch (_selectedTab) {
      case StatTab.calories:
        return _buildLineChart();
      case StatTab.macros:
        return _buildBarChart();
      case StatTab.weight:
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const FaIcon(FontAwesomeIcons.weightScale, size: 64, color: macroBlue),
              const SizedBox(height: 16),
              const Text('Steady Progress!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: textDark)),
            ],
          ),
        );
    }
  }

  Widget _buildLineChart() {
    return LineChart(
      LineChartData(
        gridData: FlGridData(show: false),
        titlesData: FlTitlesData(
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                if (value.toInt() >= 0 && value.toInt() < days.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(days[value.toInt()], style: const TextStyle(color: textGrey, fontSize: 12)),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: const [
              FlSpot(0, 2100),
              FlSpot(1, 2300),
              FlSpot(2, 2000),
              FlSpot(3, 2500),
              FlSpot(4, 2200),
              FlSpot(5, 2800),
              FlSpot(6, 2400),
            ],
            isCurved: true,
            color: macroRed,
            barWidth: 4,
            isStrokeCapRound: true,
            belowBarData: BarAreaData(
              show: true,
              color: macroRed.withValues(alpha: 0.2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBarChart() {
    return BarChart(
      BarChartData(
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        barGroups: [
          _makeBarGroup(0, 120, 80, 50),
          _makeBarGroup(1, 150, 100, 60),
          _makeBarGroup(2, 100, 70, 40),
          _makeBarGroup(3, 180, 110, 55),
          _makeBarGroup(4, 130, 90, 45),
        ],
      ),
    );
  }

  BarChartGroupData _makeBarGroup(int x, double y1, double y2, double y3) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(toY: y1, color: macroRed, width: 12, borderRadius: BorderRadius.circular(4)),
        BarChartRodData(toY: y2, color: macroBlue, width: 12, borderRadius: BorderRadius.circular(4)),
        BarChartRodData(toY: y3, color: macroYellow, width: 12, borderRadius: BorderRadius.circular(4)),
      ],
    );
  }
}

// ============================================================================
// SCREEN 4: RECIPE DETAIL SCREEN
// ============================================================================

class RecipeDetailScreen extends StatefulWidget {
  final Map<String, dynamic> recipe;
  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  final List<String> _ingredients = [
    '200g Primary Protein Source',
    '1/2 cup Quinoa or Rice',
    '1 tbsp Olive Oil',
    'Mixed Vegetables',
    'Pinch of Salt & Pepper'
  ];

  late List<bool> _checkedIngredients;
  bool _isLogged = false;

  @override
  void initState() {
    super.initState();
    _checkedIngredients = List<bool>.filled(_ingredients.length, false);
  }

  void _toggleIngredient(int index) {
    setState(() {
      _checkedIngredients[index] = !_checkedIngredients[index];
    });
  }

  void _logMeal() {
    setState(() {
      _isLogged = true;
    });
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted && Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Details', style: TextStyle(color: textDark, fontWeight: FontWeight.w600)),
        iconTheme: const IconThemeData(color: textDark),
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Recipe Header Card
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: macroBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    FaIcon(widget.recipe['icon'] as IconData, size: 60, color: macroBlue).animate().scale(),
                    const SizedBox(height: 16),
                    Text(
                      widget.recipe['name'] as String,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: textDark),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${widget.recipe['cal']} kcal  •  ${widget.recipe['protein']} protein',
                      style: const TextStyle(fontSize: 16, color: textGrey),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.1),

              const SizedBox(height: 24),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 7.0),
                child: Text('Ingredients', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: textDark)),
              ).animate().fadeIn(delay: 200.ms),

              const SizedBox(height: 12),

              // Ingredients List
              Expanded(
                child: ListView.separated(
                  itemCount: _ingredients.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final isChecked = _checkedIngredients[index];
                    return GestureDetector(
                      onTap: () => _toggleIngredient(index),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                        decoration: BoxDecoration(
                          color: cardWhite,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isChecked ? solidGreen : Colors.transparent,
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.03),
                              blurRadius: 5,
                              offset: const Offset(0, 2),
                            )
                          ],
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isChecked ? Icons.check_circle : Icons.circle_outlined,
                              color: isChecked ? solidGreen : textGrey,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _ingredients[index],
                                style: TextStyle(
                                  fontSize: 16,
                                  color: isChecked ? textGrey : textDark,
                                  decoration: isChecked ? TextDecoration.lineThrough : null,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: (300 + (index * 100)).ms),
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),

              // Action Button
              GestureDetector(
                onTap: _isLogged ? null : _logMeal,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: _isLogged ? solidGreen : textDark,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  alignment: Alignment.center,
                  child: _isLogged
                      ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.check, color: cardWhite).animate().scale(),
                      const SizedBox(width: 8),
                      const Text('Meal Logged!', style: TextStyle(color: cardWhite, fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  )
                      : const Text(
                    'Log Meal',
                    style: TextStyle(color: cardWhite, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ).animate().scale(delay: 600.ms),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// CUSTOM PAINTERS (FOR HATCHED PROGRESS BAR)
// ============================================================================

class HatchedBarPainter extends CustomPainter {
  final Color color;

  HatchedBarPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final rRect = RRect.fromRectAndRadius(rect, const Radius.circular(10));

    final borderPaint = Paint()
      ..color = color.withValues(alpha: 0.5)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    canvas.drawRRect(rRect, borderPaint);

    canvas.save();
    canvas.clipRRect(rRect);

    final linePaint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    for (double i = -size.height; i < size.width; i += 7) {
      canvas.drawLine(
        Offset(i, size.height),
        Offset(i + size.height, 0),
        linePaint,
      );
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}