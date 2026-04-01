import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

// Enums
enum MealCategory { breakfast, lunch, dinner, snack }

enum DietFilter { all, highProtein, vegan, lowCarb }

enum StatTab { calories, macros, weight }

// Global Mock Database
class AppFoodItem {
  final String id;
  final String name;
  final int calories;
  final int protein;
  final int carbs;
  final int fat;
  final String emoji;
  final bool isVegan;
  final bool isLowCarb;
  final bool isHighProtein;

  AppFoodItem(
    this.id,
    this.name,
    this.calories,
    this.protein,
    this.carbs,
    this.fat,
    this.emoji, {
    this.isVegan = false,
    this.isLowCarb = false,
    this.isHighProtein = false,
  });
}

class ConsumedMeal {
  final String id;
  final AppFoodItem food;
  bool isEaten;

  ConsumedMeal({required this.id, required this.food, this.isEaten = true});
}

final List<AppFoodItem> globalFoodDatabase = [
  AppFoodItem('1', 'Oatmeal & Berries', 320, 10, 54, 6, '🥣', isVegan: true),
  AppFoodItem('2', 'Eggs & Toast', 410, 22, 28, 18, '🍳', isHighProtein: true),
  AppFoodItem(
    '3',
    'Grilled Chicken Salad',
    450,
    45,
    12,
    20,
    '🥗',
    isHighProtein: true,
    isLowCarb: true,
  ),
  AppFoodItem(
    '4',
    'Salmon & Asparagus',
    520,
    48,
    8,
    28,
    '🐟',
    isHighProtein: true,
    isLowCarb: true,
  ),
  AppFoodItem('5', 'Avocado Toast', 280, 6, 22, 18, '🥑', isVegan: true),
  AppFoodItem(
    '6',
    'Protein Shake',
    180,
    30,
    5,
    2,
    '🥤',
    isHighProtein: true,
    isLowCarb: true,
  ),
  AppFoodItem('7', 'Apple & Almonds', 200, 5, 20, 14, '🍎', isVegan: true),
];

final Map<String, List<ConsumedMeal>> globalConsumedLog = {
  '3-breakfast': [
    ConsumedMeal(id: 'c1', food: globalFoodDatabase[1]),
    ConsumedMeal(id: 'c2', food: globalFoodDatabase[4]),
  ],
  '3-lunch': [],
  '3-dinner': [ConsumedMeal(id: 'c3', food: globalFoodDatabase[3])],
  '3-snack': [],
};

// First Screen (Main)
class CalendarScreenwqqaaaa extends StatefulWidget {
  const CalendarScreenwqqaaaa({super.key});

  @override
  State<CalendarScreenwqqaaaa> createState() => _CalendarScreenwqqaaaaState();
}

class _CalendarScreenwqqaaaaState extends State<CalendarScreenwqqaaaa> {
  int _selectedDayIndex = 3;
  final int _baseGoal = 2200;

  final List<Map<String, dynamic>> _weekDays = [
    {'day': '25', 'month': 'Sep', 'burned': 100},
    {'day': '26', 'month': 'Sep', 'burned': 150},
    {'day': '27', 'month': 'Sep', 'burned': 200},
    {'day': '28', 'month': 'Sep', 'burned': 153},
    {'day': '29', 'month': 'Sep', 'burned': 0},
  ];

  Map<String, int> _calculateDailyTotals() {
    int totalCals = 0;
    int totalP = 0;
    int totalC = 0;
    int totalF = 0;

    for (var cat in MealCategory.values) {
      final key = '$_selectedDayIndex-${cat.name}';
      final meals = globalConsumedLog[key] ?? [];
      for (var meal in meals) {
        if (meal.isEaten) {
          totalCals += meal.food.calories;
          totalP += meal.food.protein;
          totalC += meal.food.carbs;
          totalF += meal.food.fat;
        }
      }
    }
    return {'cals': totalCals, 'p': totalP, 'c': totalC, 'f': totalF};
  }

  int _getMealTotal(MealCategory category) {
    int total = 0;
    final key = '$_selectedDayIndex-${category.name}';
    final meals = globalConsumedLog[key] ?? [];
    for (var meal in meals) {
      if (meal.isEaten) {
        total += meal.food.calories;
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final totals = _calculateDailyTotals();
    final eatenCals = totals['cals'] ?? 0;
    final burnedCals = _weekDays[_selectedDayIndex]['burned'] as int;
    final remainingCals = _baseGoal - eatenCals + burnedCals;

    final protein = totals['p'] ?? 0;
    final carbs = totals['c'] ?? 0;
    final fat = totals['f'] ?? 0;

    final progressFraction = (_baseGoal > 0) ? eatenCals / _baseGoal : 0.0;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            FontAwesomeIcons.chevronLeft,
            size: 16,
            color: Colors.black87,
          ),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
        title: const Text(
          'Calendar',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ).animate().fade(duration: 500.ms).slideX(begin: -0.2),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 7),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(
                FontAwesomeIcons.chartPie,
                color: Color(0xFF6B5AE2),
                size: 18,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProgressStatsScreen(),
                  ),
                );
              },
            ),
          ).animate().scale(
            delay: 200.ms,
            duration: 400.ms,
            curve: Curves.easeOutBack,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(9),
                height: 110,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _weekDays.length,
                  itemBuilder: (context, index) {
                    final dayData = _weekDays[index];
                    return buildDateCard(
                      day: dayData['day'],
                      month: dayData['month'],
                      isSelected: _selectedDayIndex == index,
                      delay: index * 100,
                      onTap: () {
                        setState(() {
                          _selectedDayIndex = index;
                        });
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 10),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.01),
                      blurRadius: 2,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                const Icon(
                                  FontAwesomeIcons.utensils,
                                  color: Color(0xFF9CA3AF),
                                  size: 20,
                                ).animate().scale(
                                  delay: 500.ms,
                                  curve: Curves.easeOutBack,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '$eatenCals',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1F2937),
                                  ),
                                ).animate().fade(delay: 600.ms),
                                const SizedBox(height: 2),
                                const Text(
                                  'Eaten',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF9CA3AF),
                                  ),
                                ).animate().fade(delay: 700.ms),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: 140,
                            height: 140,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                PieChart(
                                  PieChartData(
                                    centerSpaceRadius: 55,
                                    sectionsSpace: 0,
                                    sections: [
                                      PieChartSectionData(
                                        value: 100,
                                        color: const Color(0xFFF3F4F8),
                                        radius: 10,
                                        showTitle: false,
                                      ),
                                    ],
                                  ),
                                ).animate().fade(delay: 300.ms),
                                PieChart(
                                  PieChartData(
                                    centerSpaceRadius: 55,
                                    sectionsSpace: 0,
                                    startDegreeOffset: 270,
                                    sections: [
                                      PieChartSectionData(
                                        value: (progressFraction * 100).clamp(
                                          0,
                                          100,
                                        ),
                                        color: const Color(0xFF6B5AE2),
                                        radius: 10,
                                        showTitle: false,
                                      ),
                                      PieChartSectionData(
                                        value: ((1 - progressFraction) * 100)
                                            .clamp(0, 100),
                                        color: Colors.transparent,
                                        radius: 10,
                                        showTitle: false,
                                      ),
                                    ],
                                  ),
                                ).animate().scale(
                                  delay: 500.ms,
                                  duration: 800.ms,
                                  curve: Curves.easeOutBack,
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                          '${remainingCals > 0 ? remainingCals : 0}',
                                          style: const TextStyle(
                                            fontSize: 22,
                                            fontWeight: FontWeight.w900,
                                            color: Color(0xFF1F2937),
                                          ),
                                        )
                                        .animate()
                                        .fade(delay: 700.ms)
                                        .slideY(begin: 0.2),
                                    const SizedBox(height: 2),
                                    const Text(
                                          'Remaining',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Color(0xFF9CA3AF),
                                          ),
                                        )
                                        .animate()
                                        .fade(delay: 800.ms)
                                        .slideY(begin: 0.2),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                const Icon(
                                  FontAwesomeIcons.fire,
                                  color: Color(0xFF9CA3AF),
                                  size: 20,
                                ).animate().scale(
                                  delay: 600.ms,
                                  curve: Curves.easeOutBack,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '$burnedCals',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1F2937),
                                  ),
                                ).animate().fade(delay: 700.ms),
                                const SizedBox(height: 2),
                                const Text(
                                  'Burned',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF9CA3AF),
                                  ),
                                ).animate().fade(delay: 800.ms),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        buildMacroBar(
                          value: protein,
                          total: 145,
                          label: 'Protein',
                          color: const Color(0xFF4ADE80),
                          delay: 700,
                        ),
                        buildMacroBar(
                          value: carbs,
                          total: 361,
                          label: 'Carbs',
                          color: const Color(0xFF3B82F6),
                          delay: 800,
                        ),
                        buildMacroBar(
                          value: fat,
                          total: 96,
                          label: 'Fat',
                          color: const Color(0xFFFACC15),
                          delay: 900,
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().slideY(delay: 200.ms, begin: 0.1).fade(),
              const SizedBox(height: 10),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.01),
                      blurRadius: 2,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    buildMealRow(
                      emoji: '🍳',
                      title: 'Breakfast',
                      eaten: _getMealTotal(MealCategory.breakfast),
                      total: 600,
                      delay: 900,
                      category: MealCategory.breakfast,
                    ),
                    buildDivider(),
                    buildMealRow(
                      emoji: '🥗',
                      title: 'Lunch',
                      eaten: _getMealTotal(MealCategory.lunch),
                      total: 700,
                      delay: 1000,
                      category: MealCategory.lunch,
                    ),
                    buildDivider(),
                    buildMealRow(
                      emoji: '🍗',
                      title: 'Dinner',
                      eaten: _getMealTotal(MealCategory.dinner),
                      total: 700,
                      delay: 1100,
                      category: MealCategory.dinner,
                    ),
                    buildDivider(),
                    buildMealRow(
                      emoji: '🍎',
                      title: 'Snack',
                      eaten: _getMealTotal(MealCategory.snack),
                      total: 200,
                      delay: 1200,
                      category: MealCategory.snack,
                    ),
                  ],
                ),
              ).animate().slideY(delay: 300.ms, begin: 0.1).fade(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildDateCard({
    required String day,
    required String month,
    required bool isSelected,
    required int delay,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        padding: const EdgeInsets.all(9),
        width: 60,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF6B5AE2) : const Color(0xFFF3F4F8),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              day,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : const Color(0xFF9CA3AF),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              month,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isSelected
                    ? Colors.white.withValues(alpha: 0.8)
                    : const Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
      ).animate().slideX(delay: delay.ms, begin: 0.5).fade(),
    );
  }

  Widget buildMacroBar({
    required int value,
    required int total,
    required String label,
    required Color color,
    required int delay,
  }) {
    final double fraction = total > 0 ? (value / total).clamp(0.0, 1.0) : 0.0;
    return Column(
      children: [
        Container(
          width: 50,
          height: 6,
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F8),
            borderRadius: BorderRadius.circular(3),
          ),
          child: Stack(
            children: [
              FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: fraction,
                child: Container(
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ],
          ),
        ).animate().scaleX(
          delay: (delay + 100).ms,
          alignment: Alignment.centerLeft,
          duration: 600.ms,
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              '$value',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
            Text(
              ' / $total g',
              style: const TextStyle(fontSize: 12, color: Color(0xFF1F2937)),
            ),
          ],
        ).animate().fade(delay: (delay + 200).ms),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 11, color: Color(0xFF9CA3AF)),
        ).animate().fade(delay: (delay + 300).ms),
      ],
    );
  }

  Widget buildMealRow({
    required String emoji,
    required String title,
    required int eaten,
    required int total,
    required int delay,
    required MealCategory category,
  }) {
    final progress = total > 0 ? (eaten / total).clamp(0.0, 1.0) : 0.0;
    return GestureDetector(
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MealDetailScreen(
              dayIndex: _selectedDayIndex,
              category: category,
              title: title,
              emoji: emoji,
            ),
          ),
        );
        setState(() {}); // Refresh upon return
      },
      child: Container(
        color: Colors.transparent,
        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 5),
        child: Row(
          children: [
            SizedBox(
              width: 54,
              height: 54,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PieChart(
                    PieChartData(
                      centerSpaceRadius: 21,
                      sectionsSpace: 0,
                      sections: [
                        PieChartSectionData(
                          value: 100,
                          color: const Color(0xFFF3F4F8),
                          radius: 4,
                          showTitle: false,
                        ),
                      ],
                    ),
                  ),
                  PieChart(
                    PieChartData(
                      centerSpaceRadius: 21,
                      sectionsSpace: 0,
                      startDegreeOffset: 270,
                      sections: [
                        PieChartSectionData(
                          value: progress * 100,
                          color: const Color(0xFF6B5AE2),
                          radius: 4,
                          showTitle: false,
                        ),
                        PieChartSectionData(
                          value: ((1 - progress) * 100).clamp(0, 100),
                          color: Colors.transparent,
                          radius: 4,
                          showTitle: false,
                        ),
                      ],
                    ),
                  ).animate().scale(
                    delay: (delay + 200).ms,
                    duration: 600.ms,
                    curve: Curves.easeOutBack,
                  ),
                  Text(emoji, style: const TextStyle(fontSize: 22))
                      .animate()
                      .scale(delay: (delay + 100).ms, curve: Curves.bounceOut),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F2937),
                    ),
                  ).animate().fade(delay: (delay + 200).ms).slideX(begin: -0.1),
                  const SizedBox(height: 4),
                  Text(
                    '$eaten / $total kcal',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF9CA3AF),
                    ),
                  ).animate().fade(delay: (delay + 300).ms).slideX(begin: -0.1),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF6B5AE2), width: 1.5),
              ),
              child: const Icon(Icons.add, size: 18, color: Color(0xFF6B5AE2)),
            ).animate().scale(
              delay: (delay + 400).ms,
              curve: Curves.easeOutBack,
            ),
          ],
        ),
      ).animate().fade(delay: delay.ms).slideY(begin: 0.2),
    );
  }

  Widget buildDivider() {
    return Container(
      margin: const EdgeInsets.only(left: 78, right: 8),
      height: 1,
      color: const Color(0xFFF3F4F8),
    );
  }
}

// Second Screen
class MealDetailScreen extends StatefulWidget {
  final int dayIndex;
  final MealCategory category;
  final String title;
  final String emoji;

  const MealDetailScreen({
    super.key,
    required this.dayIndex,
    required this.category,
    required this.title,
    required this.emoji,
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  late String _mealKey;

  @override
  void initState() {
    super.initState();
    _mealKey = '${widget.dayIndex}-${widget.category.name}';
    if (!globalConsumedLog.containsKey(_mealKey)) {
      globalConsumedLog[_mealKey] = [];
    }
  }

  void _removeMeal(ConsumedMeal meal) {
    setState(() {
      globalConsumedLog[_mealKey]!.remove(meal);
    });
  }

  void _toggleMealState(ConsumedMeal meal) {
    setState(() {
      meal.isEaten = !meal.isEaten;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentMeals = globalConsumedLog[_mealKey]!;
    final totalKcal = currentMeals
        .where((m) => m.isEaten)
        .fold(0, (sum, m) => sum + m.food.calories);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Text(widget.emoji, style: const TextStyle(fontSize: 24)),
            const SizedBox(width: 8),
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2937),
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 7),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(
                FontAwesomeIcons.check,
                size: 16,
                color: Color(0xFF6B5AE2),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ).animate().scale(delay: 200.ms),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6B5AE2), Color(0xFF8B7CF2)],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total Logged',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$totalKcal kcal',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      FontAwesomeIcons.fire,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: -0.2).fade(),
            const SizedBox(height: 20),
            Expanded(
              child: currentMeals.isEmpty
                  ? Center(
                      child: const Text(
                        'No food logged for this meal.',
                        style: TextStyle(
                          color: Color(0xFF9CA3AF),
                          fontSize: 16,
                        ),
                      ).animate().fade(),
                    )
                  : ListView.builder(
                      itemCount: currentMeals.length,
                      itemBuilder: (context, index) {
                        final meal = currentMeals[index];
                        return Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 8,
                              ),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.03),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  GestureDetector(
                                    onTap: () => _toggleMealState(meal),
                                    child: Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        color: meal.isEaten
                                            ? const Color(0xFF6B5AE2)
                                            : Colors.transparent,
                                        border: Border.all(
                                          color: meal.isEaten
                                              ? const Color(0xFF6B5AE2)
                                              : const Color(0xFFD1D5DB),
                                          width: 2,
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                      child: meal.isEaten
                                          ? const Icon(
                                              Icons.check,
                                              size: 16,
                                              color: Colors.white,
                                            )
                                          : null,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Text(
                                    meal.food.emoji,
                                    style: const TextStyle(fontSize: 24),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          meal.food.name,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: const Color(0xFF1F2937),
                                            decoration: meal.isEaten
                                                ? TextDecoration.none
                                                : TextDecoration.lineThrough,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '${meal.food.calories} kcal',
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: Color(0xFF6B5AE2),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(
                                      FontAwesomeIcons.trashCan,
                                      size: 18,
                                      color: Color(0xFFEF4444),
                                    ),
                                    onPressed: () => _removeMeal(meal),
                                  ),
                                ],
                              ),
                            )
                            .animate()
                            .slideX(begin: 0.2, delay: (index * 100).ms)
                            .fade();
                      },
                    ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AddFoodScreen(mealKey: _mealKey),
                  ),
                );
                setState(() {});
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(16),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFF1F2937),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1F2937).withValues(alpha: 0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add, color: Colors.white),
                    SizedBox(width: 8),
                    Text(
                      'Add Food',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ).animate().fade().slideY(begin: 0.2),
            ),
          ],
        ),
      ),
    );
  }
}

// Third Screen
class AddFoodScreen extends StatefulWidget {
  final String mealKey;

  const AddFoodScreen({super.key, required this.mealKey});

  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  DietFilter _currentFilter = DietFilter.all;

  void _addFood(AppFoodItem food) {
    setState(() {
      globalConsumedLog[widget.mealKey]!.add(
        ConsumedMeal(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          food: food,
        ),
      );
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    List<AppFoodItem> displayedFoods = globalFoodDatabase.where((food) {
      if (_currentFilter == DietFilter.highProtein) return food.isHighProtein;
      if (_currentFilter == DietFilter.vegan) return food.isVegan;
      if (_currentFilter == DietFilter.lowCarb) return food.isLowCarb;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Search Food',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 7),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(
                FontAwesomeIcons.xmark,
                size: 16,
                color: Color(0xFF1F2937),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ).animate().scale(delay: 200.ms),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildFilterChip(DietFilter.all, 'All'),
                  _buildFilterChip(DietFilter.highProtein, 'High Protein'),
                  _buildFilterChip(DietFilter.vegan, 'Vegan'),
                  _buildFilterChip(DietFilter.lowCarb, 'Low Carb'),
                ],
              ),
            ).animate().slideY(begin: -0.2).fade(),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: displayedFoods.length,
                itemBuilder: (context, index) {
                  final food = displayedFoods[index];
                  return GestureDetector(
                    onTap: () => _addFood(food),
                    child:
                        Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 8,
                              ),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.03),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF3F4F8),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Text(
                                      food.emoji,
                                      style: const TextStyle(fontSize: 24),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          food.name,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF1F2937),
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Row(
                                          children: [
                                            _buildMacroBadge(
                                              '${food.protein}g P',
                                              const Color(0xFF4ADE80),
                                            ),
                                            const SizedBox(width: 6),
                                            _buildMacroBadge(
                                              '${food.carbs}g C',
                                              const Color(0xFF3B82F6),
                                            ),
                                            const SizedBox(width: 6),
                                            _buildMacroBadge(
                                              '${food.fat}g F',
                                              const Color(0xFFFACC15),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: const Color(
                                        0xFF6B5AE2,
                                      ).withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Icon(
                                      Icons.add,
                                      color: Color(0xFF6B5AE2),
                                    ),
                                  ),
                                ],
                              ),
                            )
                            .animate()
                            .slideX(begin: 0.2, delay: (index * 50).ms)
                            .fade(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(DietFilter filter, String label) {
    final isSelected = _currentFilter == filter;
    return GestureDetector(
      onTap: () => setState(() => _currentFilter = filter),
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF6B5AE2) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            if (!isSelected)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : const Color(0xFF9CA3AF),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMacroBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}

// Fourth Screen
class ProgressStatsScreen extends StatefulWidget {
  const ProgressStatsScreen({super.key});

  @override
  State<ProgressStatsScreen> createState() => _ProgressStatsScreenState();
}

class _ProgressStatsScreenState extends State<ProgressStatsScreen> {
  StatTab _currentTab = StatTab.calories;

  List<BarChartGroupData> _getChartData() {
    final dataMap = {
      StatTab.calories: [
        2000.0,
        2200.0,
        1800.0,
        2100.0,
        2400.0,
        1900.0,
        2150.0,
      ],
      StatTab.macros: [140.0, 160.0, 120.0, 150.0, 180.0, 130.0, 155.0],
      StatTab.weight: [75.5, 75.4, 75.4, 75.2, 75.1, 75.0, 74.8],
    };

    final data = dataMap[_currentTab]!;
    final maxY = _currentTab == StatTab.calories
        ? 3000.0
        : (_currentTab == StatTab.macros ? 250.0 : 80.0);

    return List.generate(
      data.length,
      (index) => BarChartGroupData(
        x: index,
        barRods: [
          BarChartRodData(
            toY: data[index],
            color: const Color(0xFF6B5AE2),
            width: 14,
            borderRadius: BorderRadius.circular(6),
            backDrawRodData: BackgroundBarChartRodData(
              show: true,
              toY: maxY,
              color: const Color(0xFFF3F4F8),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Progress & Profile',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 7),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(
                FontAwesomeIcons.xmark,
                size: 16,
                color: Color(0xFF1F2937),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ).animate().scale(delay: 200.ms),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFF6B5AE2),
                        width: 3,
                      ),
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://randomuser.me/api/portraits/men/11.jpg',
                        ),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Mark Thompson',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F2937),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Target: 70 kg • Current: 74.8 kg',
                        style: TextStyle(
                          color: Color(0xFF9CA3AF),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().slideY(begin: -0.2).fade(),
            const SizedBox(height: 16),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildTab(StatTab.calories, 'Calories'),
                  _buildTab(StatTab.macros, 'Protein'),
                  _buildTab(StatTab.weight, 'Weight'),
                ],
              ),
            ).animate().fade(delay: 200.ms),
            const SizedBox(height: 16),
            Expanded(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      _currentTab == StatTab.calories
                          ? 'Weekly Calorie Intake'
                          : (_currentTab == StatTab.macros
                                ? 'Weekly Protein (g)'
                                : 'Weight Trend (kg)'),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Expanded(
                      child: BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceAround,
                          maxY: _currentTab == StatTab.calories
                              ? 3000
                              : (_currentTab == StatTab.macros ? 250 : 80),
                          barTouchData: BarTouchData(enabled: false),
                          titlesData: FlTitlesData(
                            show: true,
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, meta) {
                                  const titles = [
                                    'Mon',
                                    'Tue',
                                    'Wed',
                                    'Thu',
                                    'Fri',
                                    'Sat',
                                    'Sun',
                                  ];
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Text(
                                      titles[value.toInt()],
                                      style: TextStyle(
                                        color: Colors.black.withValues(
                                          alpha: 0.5,
                                        ),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 11,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                            leftTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            topTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                            rightTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false),
                            ),
                          ),
                          gridData: const FlGridData(show: false),
                          borderData: FlBorderData(show: false),
                          barGroups: _getChartData(),
                        ),
                      ),
                    ).animate().scale(delay: 300.ms, curve: Curves.easeOutBack),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(StatTab tab, String label) {
    final isSelected = _currentTab == tab;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _currentTab = tab),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF6B5AE2) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : const Color(0xFF9CA3AF),
            ),
          ),
        ),
      ),
    );
  }
}
