import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Enums & Models ---
enum MealType { breakfast, lunch, dinner, snack }

class FoodItem {
  final String name;
  final int calories;
  final int carbs;
  final int protein;
  final int fat;
  bool isSelected;

  FoodItem({
    required this.name,
    required this.calories,
    required this.carbs,
    required this.protein,
    required this.fat,
    this.isSelected = false,
  });
}

// --- Mock Database ---
final List<FoodItem> _mockDatabase = [
  FoodItem(
    name: 'Oatmeal & Berries',
    calories: 350,
    carbs: 60,
    protein: 10,
    fat: 5,
  ),
  FoodItem(
    name: 'Avocado Toast',
    calories: 250,
    carbs: 20,
    protein: 5,
    fat: 15,
  ),
  FoodItem(
    name: 'Grilled Chicken Salad',
    calories: 450,
    carbs: 15,
    protein: 40,
    fat: 20,
  ),
  FoodItem(
    name: 'Brown Rice & Tofu',
    calories: 400,
    carbs: 55,
    protein: 15,
    fat: 8,
  ),
  FoodItem(
    name: 'Salmon & Asparagus',
    calories: 500,
    carbs: 10,
    protein: 45,
    fat: 25,
  ),
  FoodItem(
    name: 'Greek Yogurt & Nuts',
    calories: 200,
    carbs: 12,
    protein: 15,
    fat: 10,
  ),
  FoodItem(name: 'Protein Shake', calories: 180, carbs: 5, protein: 30, fat: 2),
  FoodItem(
    name: 'Apple & Peanut Butter',
    calories: 220,
    carbs: 25,
    protein: 7,
    fat: 12,
  ),
];

// ============================================================================
// SCREEN 1: CALORIES TRACKER SCREEN (MAIN DASHBOARD)
// ============================================================================

class CaloriesTrackerScreen extends StatefulWidget {
  const CaloriesTrackerScreen({super.key});

  @override
  State<CaloriesTrackerScreen> createState() => CaloriesTrackerScreenState();
}

class CaloriesTrackerScreenState extends State<CaloriesTrackerScreen> {
  int _selectedDateIndex = 3;
  int _waterAmount = 1000;
  double _currentWeight = 52.1;
  final List<FoodItem> _eatenFoods = [];

  final int _calorieGoal = 2100;
  final int _waterGoal = 1500;

  void _updateDate(int index) {
    setState(() {
      _selectedDateIndex = index;
    });
  }

  void _updateWater(int newAmount) {
    setState(() {
      _waterAmount = newAmount;
    });
  }

  void _updateWeight(double newWeight) {
    setState(() {
      _currentWeight = newWeight;
    });
  }

  void _addWater(int amount) {
    setState(() {
      _waterAmount += amount;
      if (_waterAmount < 0) _waterAmount = 0;
    });
  }

  void _changeWeight(double change) {
    setState(() {
      _currentWeight += change;
    });
  }

  Future<void> _navigateToAddMeal(MealType type) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddMealScreen(mealType: type)),
    );
    if (result != null && result is List<FoodItem>) {
      setState(() {
        _eatenFoods.addAll(result);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    int totalCals = _eatenFoods.fold(0, (sum, item) => sum + item.calories);
    int totalCarbs = _eatenFoods.fold(0, (sum, item) => sum + item.carbs);
    int totalProtein = _eatenFoods.fold(0, (sum, item) => sum + item.protein);
    int totalFat = _eatenFoods.fold(0, (sum, item) => sum + item.fat);

    double progress = totalCals / _calorieGoal;
    if (progress > 1.0) progress = 1.0;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        // Fully working back button only on the first screen
        leading: BackButton().animate().scale(
          delay: 100.ms,
          duration: 400.ms,
          curve: Curves.easeOutBack,
        ),
        title: const Text(
          'Calories Tracker',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ).animate().fade(delay: 200.ms).slideY(begin: -0.2),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(
                'https://randomuser.me/api/portraits/men/11.jpg',
              ),
            ),
          ).animate().scale(
            delay: 300.ms,
            duration: 400.ms,
            curve: Curves.easeOutBack,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Dates Strip
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                children: [
                  _buildDateItem(0, 'Mon', '30'),
                  _buildDateItem(1, 'Tue', '1'),
                  _buildDateItem(2, 'Wed', '2'),
                  _buildDateItem(3, 'Thu', '3'),
                  _buildDateItem(4, 'Fri', '4'),
                  _buildDateItem(5, 'Sat', '5'),
                  _buildDateItem(6, 'Sun', '6'),
                ],
              ),
            ),

            // Today Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(
                    text: const TextSpan(
                      text: 'Today, ',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                      children: [
                        TextSpan(
                          text: '03/06',
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ).animate().fade(delay: 400.ms).slideX(begin: -0.1),
                  const Icon(
                    FontAwesomeIcons.calendar,
                    color: Colors.grey,
                    size: 20,
                  ).animate().scale(delay: 500.ms),
                ],
              ),
            ),

            // Chart Card
            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 4),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 160,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        PieChart(
                              PieChartData(
                                startDegreeOffset: 180,
                                sectionsSpace: 0,
                                centerSpaceRadius: 75,
                                sections: [
                                  PieChartSectionData(
                                    value: progress * 100,
                                    color: const Color(0xFF4CAF50),
                                    radius: 18,
                                    showTitle: false,
                                  ),
                                  PieChartSectionData(
                                    value: (1 - progress) * 100,
                                    color: Colors.grey.withValues(alpha: 0.15),
                                    radius: 18,
                                    showTitle: false,
                                  ),
                                  PieChartSectionData(
                                    value: 100,
                                    color: Colors.transparent,
                                    radius: 18,
                                    showTitle: false,
                                  ),
                                ],
                              ),
                            )
                            .animate(key: ValueKey(totalCals))
                            .scale(duration: 800.ms, curve: Curves.easeOutBack),
                        Positioned(
                          bottom: 30,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Text(
                                        '$totalCals',
                                        style: const TextStyle(
                                          fontSize: 36,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      )
                                      .animate(key: ValueKey(totalCals))
                                      .fade()
                                      .slideY(begin: 0.2),
                                  const SizedBox(width: 4),
                                  const Text(
                                    'kcal',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '(Goal: $_calorieGoal kcal)',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildMacroStat(
                        'Carbs',
                        '${totalCarbs}g',
                        const Color(0xFFAB47BC),
                        800,
                      ),
                      _buildMacroStat(
                        'Protein',
                        '${totalProtein}g',
                        const Color(0xFF42A5F5),
                        900,
                      ),
                      _buildMacroStat(
                        'Fat',
                        '${totalFat}g',
                        const Color(0xFFD4E157),
                        1000,
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().slideY(delay: 500.ms, begin: 0.1).fade(),

            // My Meals Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
              child: const Text(
                'My Meals',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ).animate().fade(delay: 600.ms).slideX(begin: -0.1),
            ),
            _buildMealCard(
              'Breakfast',
              MealType.breakfast,
              FontAwesomeIcons.mugHot,
              const Color(0xFF8D6E63),
              700,
            ),
            _buildMealCard(
              'Lunch',
              MealType.lunch,
              FontAwesomeIcons.bowlFood,
              const Color(0xFF689F38),
              800,
            ),
            _buildMealCard(
              'Dinner',
              MealType.dinner,
              FontAwesomeIcons.bowlRice,
              const Color(0xFFFBC02D),
              900,
            ),
            _buildMealCard(
              'Snack',
              MealType.snack,
              FontAwesomeIcons.appleWhole,
              const Color(0xFFE53935),
              1000,
            ),

            // Water Track Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
              child: const Text(
                'Water Track',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ).animate().fade().slideX(begin: -0.1),
            ),
            GestureDetector(
              onTap: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        WaterTrackerScreen(currentWater: _waterAmount),
                  ),
                );
                if (result != null && result is int) {
                  _updateWater(result);
                }
              },
              child: Container(
                margin: const EdgeInsets.only(left: 7, right: 7, bottom: 9),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      'Goal: $_waterGoal ml',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 4),
                    Text(
                          '$_waterAmount ml',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                          ),
                        )
                        .animate(key: ValueKey(_waterAmount))
                        .fade()
                        .slideY(begin: 0.2),
                    const SizedBox(height: 24),
                    Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.centerLeft,
                      children: [
                        Container(
                          height: 8,
                          decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        FractionallySizedBox(
                              widthFactor: (_waterAmount / _waterGoal).clamp(
                                0.0,
                                1.0,
                              ),
                              child: Container(
                                height: 8,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF42A5F5),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            )
                            .animate(key: ValueKey(_waterAmount))
                            .scaleX(
                              alignment: Alignment.centerLeft,
                              duration: 600.ms,
                            ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '0 ml',
                          style: TextStyle(fontSize: 10, color: Colors.grey),
                        ),
                        Text(
                          '$_waterGoal ml',
                          style: const TextStyle(
                            fontSize: 10,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 12,
                      runSpacing: 16,
                      alignment: WrapAlignment.center,
                      children: List.generate(8, (index) {
                        bool isFilled = (index + 1) * 200 <= _waterAmount;
                        return GestureDetector(
                          onTap: () {
                            if (isFilled) {
                              _addWater(-200);
                            } else {
                              _addWater(200);
                            }
                          },
                          child: Icon(
                            FontAwesomeIcons.glassWater,
                            color: isFilled
                                ? const Color(0xFF64B5F6)
                                : const Color(
                                    0xFF64B5F6,
                                  ).withValues(alpha: 0.4),
                            size: 24,
                          ).animate(key: ValueKey(isFilled)).scale(),
                        );
                      }),
                    ),
                  ],
                ),
              ).animate().slideY(begin: 0.1).fade(),
            ),

            // Weight Card
            GestureDetector(
              onTap: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        WeightTrackerScreen(currentWeight: _currentWeight),
                  ),
                );
                if (result != null && result is double) {
                  _updateWeight(result);
                }
              },
              child: Container(
                margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Your goal: 45.0 kg',
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Your current weight:',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => _changeWeight(0.1),
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFF1F8E9),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    FontAwesomeIcons.plus,
                                    size: 14,
                                    color: Color(0xFF4CAF50),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                _currentWeight.toStringAsFixed(1),
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w900,
                                ),
                              ).animate(key: ValueKey(_currentWeight)).fade(),
                              const SizedBox(width: 4),
                              const Text(
                                'kg',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(width: 12),
                              GestureDetector(
                                onTap: () => _changeWeight(-0.1),
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFF1F8E9),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    FontAwesomeIcons.minus,
                                    size: 14,
                                    color: Color(0xFF4CAF50),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(
                        'https://plus.unsplash.com/premium_photo-1690150311132-24ce17844a92?q=80&w=688&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ).animate().slideY(begin: 0.1).fade(),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildDateItem(int index, String day, String date) {
    bool isSelected = _selectedDateIndex == index;
    return GestureDetector(
      onTap: () => _updateDate(index),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7),
        padding: const EdgeInsets.all(12),
        width: 55,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4CAF50) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              day,
              style: TextStyle(
                fontSize: 12,
                color: isSelected
                    ? Colors.white.withValues(alpha: 0.9)
                    : Colors.grey,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              date,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ).animate().slideY(begin: 0.2).fade(),
    );
  }

  Widget _buildMacroStat(String title, String value, Color color, int delay) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ).animate().scaleY(delay: delay.ms, alignment: Alignment.bottomCenter),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ],
        ).animate().fade(delay: (delay + 100).ms),
      ],
    );
  }

  Widget _buildMealCard(
    String title,
    MealType type,
    IconData iconData,
    Color iconColor,
    int delay,
  ) {
    return GestureDetector(
      onTap: () => _navigateToAddMeal(type),
      child: Container(
        margin: const EdgeInsets.only(left: 7, right: 7, bottom: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(iconData, size: 20, color: iconColor),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Tap to add items',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Color(0xFF4CAF50),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                FontAwesomeIcons.plus,
                size: 14,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ).animate().slideY(delay: delay.ms, begin: 0.1).fade(),
    );
  }
}

// ============================================================================
// SCREEN 2: ADD MEAL SCREEN
// ============================================================================

class AddMealScreen extends StatefulWidget {
  final MealType mealType;

  const AddMealScreen({super.key, required this.mealType});

  @override
  State<AddMealScreen> createState() => AddMealScreenState();
}

class AddMealScreenState extends State<AddMealScreen> {
  final List<FoodItem> _availableFoods = _mockDatabase
      .map(
        (f) => FoodItem(
          name: f.name,
          calories: f.calories,
          carbs: f.carbs,
          protein: f.protein,
          fat: f.fat,
          isSelected: false,
        ),
      )
      .toList();

  void _toggleFood(int index) {
    setState(() {
      _availableFoods[index].isSelected = !_availableFoods[index].isSelected;
    });
  }

  void _saveAndReturn() {
    List<FoodItem> selected = _availableFoods
        .where((f) => f.isSelected)
        .toList();
    Navigator.pop(context, selected);
  }

  @override
  Widget build(BuildContext context) {
    String mealName =
        widget.mealType.name[0].toUpperCase() +
        widget.mealType.name.substring(1);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading:
            false, // Strict compliance: explicitly set false as requested for other screens
        title: Text(
          'Add to $mealName',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ..._availableFoods.asMap().entries.map((entry) {
              int index = entry.key;
              FoodItem food = entry.value;
              return GestureDetector(
                onTap: () => _toggleFood(index),
                child: Container(
                  margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: food.isSelected
                          ? const Color(0xFF4CAF50)
                          : Colors.transparent,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(
                        food.isSelected
                            ? FontAwesomeIcons.solidCircleCheck
                            : FontAwesomeIcons.circle,
                        color: food.isSelected
                            ? const Color(0xFF4CAF50)
                            : Colors.grey.shade400,
                        size: 24,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              food.name,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${food.calories} kcal • C: ${food.carbs}g • P: ${food.protein}g • F: ${food.fat}g',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).animate().slideX(begin: 0.1, delay: (100 * index).ms).fade(),
              );
            }),

            Container(
              margin: const EdgeInsets.only(
                left: 7,
                right: 7,
                bottom: 14,
                top: 10,
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF9800),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                ),
                onPressed: _saveAndReturn,
                child: const Text(
                  'Save and Return',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ).animate().scale(delay: 500.ms),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 3: WATER TRACKER SCREEN
// ============================================================================

class WaterTrackerScreen extends StatefulWidget {
  final int currentWater;

  const WaterTrackerScreen({super.key, required this.currentWater});

  @override
  State<WaterTrackerScreen> createState() => WaterTrackerScreenState();
}

class WaterTrackerScreenState extends State<WaterTrackerScreen> {
  late int _waterAmount;

  @override
  void initState() {
    super.initState();
    _waterAmount = widget.currentWater;
  }

  void _addWater(int amount) {
    setState(() {
      _waterAmount += amount;
      if (_waterAmount < 0) _waterAmount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false, // Strict compliance
        title: const Text(
          'Water Details',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Chart Card
            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
              padding: const EdgeInsets.all(16),
              height: 250,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Weekly Intake',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 2500,
                        barTouchData: BarTouchData(enabled: false),
                        titlesData: FlTitlesData(
                          show: true,
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                const days = [
                                  'M',
                                  'T',
                                  'W',
                                  'T',
                                  'F',
                                  'S',
                                  'S',
                                ];
                                if (value.toInt() >= days.length) {
                                  return const SizedBox.shrink();
                                }
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    days[value.toInt()],
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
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
                        barGroups: [
                          _buildBarGroup(0, 1500, false),
                          _buildBarGroup(1, 1200, false),
                          _buildBarGroup(2, 1800, false),
                          _buildBarGroup(
                            3,
                            _waterAmount.toDouble(),
                            true,
                          ), // Today
                          _buildBarGroup(4, 0, false),
                          _buildBarGroup(5, 0, false),
                          _buildBarGroup(6, 0, false),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1).fade(),

            // Interactive controls
            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'Quick Add',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildWaterButton('+250 ml', () => _addWater(250)),
                      _buildWaterButton('+500 ml', () => _addWater(500)),
                      _buildWaterButton(
                        'Reset',
                        () => setState(() => _waterAmount = 0),
                        isReset: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Total Today: $_waterAmount ml',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF42A5F5),
                    ),
                  ).animate(key: ValueKey(_waterAmount)).scale(),
                ],
              ),
            ).animate().slideY(begin: 0.1, delay: 200.ms).fade(),

            Container(
              margin: const EdgeInsets.only(
                left: 7,
                right: 7,
                bottom: 14,
                top: 10,
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () => Navigator.pop(context, _waterAmount),
                child: const Text(
                  'Save and Return',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ).animate().scale(delay: 400.ms),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _buildBarGroup(int x, double y, bool isToday) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: isToday
              ? const Color(0xFF42A5F5)
              : Colors.grey.withValues(alpha: 0.3),
          width: 16,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }

  Widget _buildWaterButton(
    String label,
    VoidCallback onTap, {
    bool isReset = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: isReset
              ? Colors.red.withValues(alpha: 0.1)
              : const Color(0xFFE3F2FD),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isReset ? Colors.red : const Color(0xFF42A5F5),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 4: WEIGHT TRACKER SCREEN
// ============================================================================

class WeightTrackerScreen extends StatefulWidget {
  final double currentWeight;

  const WeightTrackerScreen({super.key, required this.currentWeight});

  @override
  State<WeightTrackerScreen> createState() => WeightTrackerScreenState();
}

class WeightTrackerScreenState extends State<WeightTrackerScreen> {
  late double _weight;

  @override
  void initState() {
    super.initState();
    _weight = widget.currentWeight;
  }

  void _updateWeight(double change) {
    setState(() {
      _weight += change;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false, // Strict compliance
        title: const Text(
          'Weight History',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Chart Card
            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
              padding: const EdgeInsets.all(16),
              height: 280,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Past 7 Days',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child:
                        LineChart(
                              LineChartData(
                                gridData: FlGridData(
                                  show: true,
                                  drawVerticalLine: false,
                                  getDrawingHorizontalLine: (value) => FlLine(
                                    color: Colors.grey.withValues(alpha: 0.1),
                                    strokeWidth: 1,
                                    dashArray: [4, 4],
                                  ),
                                ),
                                titlesData: FlTitlesData(
                                  bottomTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      reservedSize: 22,
                                      getTitlesWidget: (value, meta) {
                                        const days = [
                                          'Mon',
                                          'Tue',
                                          'Wed',
                                          'Thu',
                                          'Fri',
                                          'Sat',
                                          'Sun',
                                        ];
                                        if (value >= 0 && value < 7) {
                                          return Padding(
                                            padding: const EdgeInsets.only(
                                              top: 8.0,
                                            ),
                                            child: Text(
                                              days[value.toInt()],
                                              style: const TextStyle(
                                                fontSize: 10,
                                                color: Colors.grey,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          );
                                        }
                                        return const SizedBox.shrink();
                                      },
                                    ),
                                  ),
                                  leftTitles: const AxisTitles(
                                    sideTitles: SideTitles(showTitles: false),
                                  ),
                                  rightTitles: const AxisTitles(
                                    sideTitles: SideTitles(showTitles: false),
                                  ),
                                  topTitles: const AxisTitles(
                                    sideTitles: SideTitles(showTitles: false),
                                  ),
                                ),
                                borderData: FlBorderData(show: false),
                                minX: 0,
                                maxX: 6,
                                minY: 48,
                                maxY: 56,
                                lineBarsData: [
                                  LineChartBarData(
                                    spots: [
                                      const FlSpot(0, 54.0),
                                      const FlSpot(1, 53.8),
                                      const FlSpot(2, 53.5),
                                      const FlSpot(3, 53.0),
                                      const FlSpot(4, 52.8),
                                      const FlSpot(5, 52.4),
                                      FlSpot(
                                        6,
                                        _weight,
                                      ), // Today's dynamically updating weight
                                    ],
                                    isCurved: true,
                                    color: const Color(0xFF4CAF50),
                                    barWidth: 3,
                                    isStrokeCapRound: true,
                                    dotData: FlDotData(
                                      show: true,
                                      getDotPainter:
                                          (spot, percent, barData, index) =>
                                              FlDotCirclePainter(
                                                radius: 4,
                                                color: Colors.white,
                                                strokeWidth: 2,
                                                strokeColor: const Color(
                                                  0xFF4CAF50,
                                                ),
                                              ),
                                    ),
                                    belowBarData: BarAreaData(
                                      show: true,
                                      gradient: LinearGradient(
                                        colors: [
                                          const Color(
                                            0xFF4CAF50,
                                          ).withValues(alpha: 0.3),
                                          const Color(
                                            0xFF4CAF50,
                                          ).withValues(alpha: 0.0),
                                        ],
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                            .animate(key: ValueKey(_weight))
                            .fade()
                            .scaleY(alignment: Alignment.bottomCenter),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1).fade(),

            // Update Card
            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'Log New Weight',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => _updateWeight(-0.1),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.red.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            FontAwesomeIcons.minus,
                            size: 20,
                            color: Colors.red,
                          ),
                        ),
                      ),
                      const SizedBox(width: 24),
                      Column(
                        children: [
                          Text(
                            _weight.toStringAsFixed(1),
                            style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                            ),
                          ).animate(key: ValueKey(_weight)).scale(),
                          const Text(
                            'kg',
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ],
                      ),
                      const SizedBox(width: 24),
                      GestureDetector(
                        onTap: () => _updateWeight(0.1),
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            FontAwesomeIcons.plus,
                            size: 20,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1, delay: 200.ms).fade(),

            Container(
              margin: const EdgeInsets.only(
                left: 7,
                right: 7,
                bottom: 14,
                top: 10,
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () => Navigator.pop(context, _weight),
                child: const Text(
                  'Save and Return',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ).animate().scale(delay: 400.ms),
          ],
        ),
      ),
    );
  }
}
