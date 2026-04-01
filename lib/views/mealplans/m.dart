import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Theme Constants ---
const Color darkTextColor = Color(0xFF1F2432);
const Color greyText = Color(0xFF8A92A6);
const Color primaryGreen = Color(0xFF14C871);
const Color lightGreenBg = Color(0xFFE5F7ED);
const Color orangeColor = Color(0xFFF48444);
const Color cardWhite = Colors.white;
const Color offWhiteBg = Color(0xFFFAF9F4);

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums & Models ---
enum MacroType { protein, carbs, fat }

enum MealType { breakfast, lunch, snacks, dinner }

class FoodItem {
  final String name;
  final String portion;
  final int calories;
  final int protein;
  final int carbs;
  final int fat;

  FoodItem({
    required this.name,
    required this.portion,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });
}

class Meal {
  final MealType type;
  final String title;
  final String emoji;
  final String time;
  final List<FoodItem> foods;
  bool isExpanded;

  Meal({
    required this.type,
    required this.title,
    required this.emoji,
    required this.time,
    required this.foods,
    this.isExpanded = false,
  });

  int get totalCalories => foods.fold(0, (sum, item) => sum + item.calories);
  int get totalProtein => foods.fold(0, (sum, item) => sum + item.protein);
  int get totalCarbs => foods.fold(0, (sum, item) => sum + item.carbs);
  int get totalFat => foods.fold(0, (sum, item) => sum + item.fat);
}

class DailyPlan {
  final String dayName;
  final String date;
  final List<Meal> meals;

  DailyPlan({required this.dayName, required this.date, required this.meals});

  int get totalCalories =>
      meals.fold(0, (sum, meal) => sum + meal.totalCalories);
  int get totalProtein => meals.fold(0, (sum, meal) => sum + meal.totalProtein);
  int get totalCarbs => meals.fold(0, (sum, meal) => sum + meal.totalCarbs);
  int get totalFat => meals.fold(0, (sum, meal) => sum + meal.totalFat);
}

// --- Mock Data ---
List<DailyPlan> _generateWeekPlan() {
  return [
    DailyPlan(dayName: 'S', date: '12', meals: _generateMeals()),
    DailyPlan(dayName: 'M', date: '13', meals: _generateMeals()),
    DailyPlan(dayName: 'T', date: '14', meals: _generateMeals()),
    DailyPlan(dayName: 'W', date: '15', meals: _generateMeals()),
    DailyPlan(dayName: 'T', date: '16', meals: _generateMeals()),
    DailyPlan(dayName: 'F', date: '17', meals: _generateMeals()),
    DailyPlan(dayName: 'S', date: '18', meals: _generateMeals()),
  ];
}

List<Meal> _generateMeals() {
  return [
    Meal(
      type: MealType.breakfast,
      title: 'Breakfast',
      emoji: '🥗',
      time: '07:10 am - 09:30 am',
      foods: [
        FoodItem(
          name: 'Lowfat Beef Bologna',
          portion: '3 slices (84g)',
          calories: 102,
          protein: 12,
          carbs: 2,
          fat: 5,
        ),
        FoodItem(
          name: 'Scrambled Eggs',
          portion: '2 large (100g)',
          calories: 140,
          protein: 12,
          carbs: 1,
          fat: 10,
        ),
      ],
    ),
    Meal(
      type: MealType.lunch,
      title: 'Lunch',
      emoji: '🥘',
      time: '12:30 pm - 01:30 pm',
      foods: [
        FoodItem(
          name: 'Grilled Chicken Breast',
          portion: '150g',
          calories: 240,
          protein: 45,
          carbs: 0,
          fat: 5,
        ),
        FoodItem(
          name: 'Quinoa Salad',
          portion: '1 cup',
          calories: 220,
          protein: 8,
          carbs: 39,
          fat: 4,
        ),
      ],
    ),
    Meal(
      type: MealType.snacks,
      title: 'Snacks',
      emoji: '🥪',
      time: '04:00 pm - 04:30 pm',
      foods: [
        FoodItem(
          name: 'Almonds',
          portion: '1 oz (28g)',
          calories: 164,
          protein: 6,
          carbs: 6,
          fat: 14,
        ),
      ],
    ),
  ];
}

// Global state for demonstration across screens
final List<DailyPlan> _weekPlan = _generateWeekPlan();
int _selectedDayIndex = 3; // Wednesday

// ============================================================================
// SCREEN 1: MEAL PLAN SCREEN (DASHBOARD)
// ============================================================================

class MealPlanScreenqaaa extends StatefulWidget {
  const MealPlanScreenqaaa({super.key});

  @override
  State<MealPlanScreenqaaa> createState() => _MealPlanScreenqaaaState();
}

class _MealPlanScreenqaaaState extends State<MealPlanScreenqaaa> {
  @override
  Widget build(BuildContext context) {
    final currentPlan = _weekPlan[_selectedDayIndex];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        // Working back button on the first screen
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: darkTextColor,
            size: 20,
          ),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ).animate().fadeIn(duration: 400.ms).scale(),
        title: const Text(
          'Meal Plan',
          style: TextStyle(
            color: darkTextColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(profileImageUrl),
            ),
          ).animate().fadeIn(duration: 400.ms).scale(),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            // Banner Card
            Container(
              margin: const EdgeInsets.only(left: 7.0, right: 7.0, bottom: 8.0),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFEF7E4B), Color(0xFFF09A5A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: orangeColor.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Feeling Better',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ).animate().fadeIn(delay: 200.ms).slideX(),
                        const SizedBox(height: 6),
                        const Text(
                          'Keep your healthy life with\nhealthy food',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ).animate().fadeIn(delay: 300.ms),
                        const SizedBox(height: 7),
                        Row(
                          children: [
                            _buildBannerStat(
                              '${currentPlan.totalProtein}g',
                              'Protein',
                              400,
                            ),
                            const SizedBox(width: 24),
                            _buildBannerStat(
                              '${currentPlan.totalCalories}kcal',
                              'Calories',
                              500,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.2),
                        width: 4,
                      ),
                      image: const DecorationImage(
                        image: NetworkImage(
                          'https://images.unsplash.com/photo-1490645935967-10de6ba17061?q=80&w=200&auto=format&fit=crop',
                        ), // Healthy food bowl
                        fit: BoxFit.cover,
                      ),
                    ),
                  ).animate().scale(
                    delay: 400.ms,
                    duration: 600.ms,
                    curve: Curves.easeOutBack,
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1),

            // Date Selector Strip
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(bottom: 10.0),
              child: Row(
                children: _weekPlan.asMap().entries.map((entry) {
                  final int idx = entry.key;
                  final DailyPlan plan = entry.value;
                  final bool isSelected = idx == _selectedDayIndex;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedDayIndex = idx;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 6.0),
                      padding: const EdgeInsets.all(12.0),
                      decoration: BoxDecoration(
                        color: isSelected ? primaryGreen : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                        border: isSelected
                            ? null
                            : Border.all(
                                color: primaryGreen.withValues(alpha: 0.2),
                              ),
                      ),
                      child: Column(
                        children: [
                          Text(
                            plan.dayName,
                            style: TextStyle(
                              color: isSelected ? cardWhite : greyText,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            plan.date,
                            style: TextStyle(
                              color: isSelected ? cardWhite : darkTextColor,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ).animate().fadeIn(delay: (100 + idx * 50).ms);
                }).toList(),
              ),
            ),

            // Meal Cards for the selected day
            ...currentPlan.meals.map((meal) {
              return GestureDetector(
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          MealsScreen(selectedDayIndex: _selectedDayIndex),
                    ),
                  );
                  setState(() {}); // Refresh data when returning
                },
                child: Container(
                  margin: const EdgeInsets.only(
                    left: 7.0,
                    right: 7.0,
                    bottom: 8.0,
                  ),
                  padding: const EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                    color: cardWhite,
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
                      // Header
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              color: lightGreenBg,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              meal.emoji,
                              style: const TextStyle(fontSize: 20),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            meal.title,
                            style: const TextStyle(
                              color: darkTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Spacer(),
                          const Icon(Icons.chevron_right, color: greyText),
                        ],
                      ),
                      const SizedBox(height: 5),
                      // Sub-header Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${meal.totalCalories} kcal',
                            style: const TextStyle(
                              color: darkTextColor,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          InkWell(
                            onTap: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => AddFoodScreen(meal: meal),
                                ),
                              );
                              setState(() {}); // Refresh after adding food
                            },
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: primaryGreen.withValues(alpha: 0.5),
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Row(
                                children: [
                                  Icon(
                                    Icons.add,
                                    color: primaryGreen,
                                    size: 16,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'Add Food',
                                    style: TextStyle(
                                      color: primaryGreen,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      // Food Items inside light green box
                      if (meal.foods.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.all(16.0),
                          decoration: BoxDecoration(
                            color: lightGreenBg,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            children: meal.foods.asMap().entries.map((entry) {
                              final food = entry.value;
                              final isLast = entry.key == meal.foods.length - 1;
                              return Column(
                                children: [
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              food.name,
                                              style: const TextStyle(
                                                color: darkTextColor,
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              food.portion,
                                              style: const TextStyle(
                                                color: greyText,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Text(
                                        '${food.calories} kcal',
                                        style: const TextStyle(
                                          color: darkTextColor,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (!isLast)
                                    Divider(
                                      color: Colors.white.withValues(
                                        alpha: 0.5,
                                      ),
                                      height: 24,
                                    ),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                    ],
                  ),
                ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2),
              );
            }),

            // Stats Button
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
                top: 10.0,
              ),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkTextColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const MacroStatsScreen()),
                  );
                },
                icon: const Icon(
                  FontAwesomeIcons.chartPie,
                  color: cardWhite,
                  size: 16,
                ),
                label: const Text(
                  'View Weekly Stats',
                  style: TextStyle(
                    color: cardWhite,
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

  Widget _buildBannerStat(String value, String label, int delay) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(delay: delay.ms).scale(),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.9),
            fontSize: 12,
          ),
        ).animate().fadeIn(delay: (delay + 100).ms),
      ],
    );
  }
}

// ============================================================================
// SCREEN 2: MEALS SCREEN (DETAILED VIEW)
// ============================================================================

class MealsScreen extends StatefulWidget {
  final int selectedDayIndex;
  const MealsScreen({super.key, required this.selectedDayIndex});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  late int _currentDayIndex;

  @override
  void initState() {
    super.initState();
    _currentDayIndex = widget.selectedDayIndex;
  }

  @override
  Widget build(BuildContext context) {
    final currentPlan = _weekPlan[_currentDayIndex];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: darkTextColor,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(duration: 400.ms).scale(),
        title: const Text(
          'Daily Meals',
          style: TextStyle(
            color: darkTextColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            // Pill Date Selector
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(bottom: 10.0),
              child: Row(
                children: _weekPlan.asMap().entries.map((entry) {
                  final idx = entry.key;
                  final plan = entry.value;
                  final isSelected = idx == _currentDayIndex;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _currentDayIndex = idx;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: Column(
                        children: [
                          Text(
                            plan.dayName,
                            style: TextStyle(
                              color: isSelected ? darkTextColor : greyText,
                              fontSize: 14,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                          const SizedBox(height: 8),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: isSelected ? 45 : 30,
                            height: isSelected ? 60 : 30,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? orangeColor
                                  : Colors.grey.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: isSelected
                                ? SingleChildScrollView(
                                  child: Column(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Container(
                                          margin: const EdgeInsets.only(
                                            bottom: 6,
                                          ),
                                          width: 30,
                                          height: 30,
                                          decoration: const BoxDecoration(
                                            color: Colors.white,
                                            shape: BoxShape.circle,
                                          ),
                                          child: Center(
                                            child: Text(
                                              plan.date,
                                              style: const TextStyle(
                                                color: orangeColor,
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                )
                                : null,
                          ),
                        ],
                      ),
                    ),
                  ).animate().fadeIn(delay: (100 + idx * 50).ms);
                }).toList(),
              ),
            ),

            // Detailed Meal Cards
            ...currentPlan.meals.map((meal) {
              return Container(
                margin: const EdgeInsets.only(
                  left: 7.0,
                  right: 7.0,
                  bottom: 8.0,
                ),
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: offWhiteBg,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header Row
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          meal.isExpanded = !meal.isExpanded;
                        });
                      },
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.red.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              meal.emoji,
                              style: const TextStyle(fontSize: 20),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            meal.title,
                            style: const TextStyle(
                              color: darkTextColor,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            meal.isExpanded
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                            color: darkTextColor,
                            size: 24,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 4),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          '${meal.totalCalories}',
                          style: const TextStyle(
                            color: darkTextColor,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          'kcal',
                          style: TextStyle(
                            color: darkTextColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 1),
                    Text(
                      meal.time,
                      style: const TextStyle(color: greyText, fontSize: 13),
                    ),

                    // Expanded Foods List
                    if (meal.isExpanded) ...[
                      const SizedBox(height: 16),
                      ...meal.foods.map(
                        (food) => Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.circle,
                                size: 6,
                                color: orangeColor,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  food.name,
                                  style: const TextStyle(
                                    color: darkTextColor,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              Text(
                                '${food.calories} kcal',
                                style: const TextStyle(color: greyText),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Center(
                        child: TextButton.icon(
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AddFoodScreen(meal: meal),
                              ),
                            );
                            setState(() {}); // Refresh list
                          },
                          icon: const Icon(
                            Icons.add_circle_outline,
                            color: primaryGreen,
                          ),
                          label: const Text(
                            'Add More Food',
                            style: TextStyle(
                              color: primaryGreen,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],

                    const SizedBox(height: 10),

                    // Macros Bottom Row
                    Container(
                      padding: const EdgeInsets.only(top: 16),
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                            color: greyText.withValues(alpha: 0.15),
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildMacroItem(
                            Icons.water_drop,
                            Colors.blue,
                            '${meal.totalProtein}g',
                          ),
                          Container(
                            width: 1,
                            height: 20,
                            color: greyText.withValues(alpha: 0.2),
                          ),
                          _buildMacroItem(
                            FontAwesomeIcons.leaf,
                            primaryGreen,
                            '${meal.totalCarbs}g',
                          ),
                          Container(
                            width: 1,
                            height: 20,
                            color: greyText.withValues(alpha: 0.2),
                          ),
                          _buildMacroItem(
                            FontAwesomeIcons.fire,
                            orangeColor,
                            '${meal.totalFat}g',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn().slideY(begin: 0.1);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildMacroItem(IconData icon, Color iconColor, String value) {
    return Row(
      children: [
        FaIcon(icon, color: iconColor, size: 14),
        const SizedBox(width: 6),
        Text(
          value,
          style: const TextStyle(
            color: darkTextColor,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// SCREEN 3: ADD FOOD SCREEN (SEARCH & SELECT)
// ============================================================================

class AddFoodScreen extends StatefulWidget {
  final Meal meal;
  const AddFoodScreen({super.key, required this.meal});

  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  String _searchQuery = '';

  // Mock database
  final List<FoodItem> _database = [
    FoodItem(
      name: 'Banana',
      portion: '1 medium (118g)',
      calories: 105,
      protein: 1,
      carbs: 27,
      fat: 0,
    ),
    FoodItem(
      name: 'Oatmeal',
      portion: '1 cup cooked',
      calories: 158,
      protein: 6,
      carbs: 27,
      fat: 3,
    ),
    FoodItem(
      name: 'Greek Yogurt',
      portion: '1 cup (245g)',
      calories: 100,
      protein: 10,
      carbs: 4,
      fat: 0,
    ),
    FoodItem(
      name: 'Apple',
      portion: '1 medium',
      calories: 95,
      protein: 0,
      carbs: 25,
      fat: 0,
    ),
    FoodItem(
      name: 'Chicken Salad',
      portion: '1 bowl',
      calories: 350,
      protein: 30,
      carbs: 10,
      fat: 15,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredFoods = _database
        .where((f) => f.name.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: darkTextColor,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Add to ${widget.meal.title}',
          style: const TextStyle(
            color: darkTextColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            // Search Bar
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 4.0,
              ),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                onChanged: (val) => setState(() => _searchQuery = val),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Search for food...',
                  hintStyle: TextStyle(color: greyText),
                  icon: Icon(Icons.search, color: greyText),
                ),
              ),
            ).animate().slideY(begin: -0.1),

            // Search Results
            ...filteredFoods.map((food) {
              return Container(
                margin: const EdgeInsets.only(
                  left: 7.0,
                  right: 7.0,
                  bottom: 14.0,
                ),
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: cardWhite,
                  borderRadius: BorderRadius.circular(20),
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
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: lightGreenBg,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        FontAwesomeIcons.utensils,
                        color: primaryGreen,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            food.name,
                            style: const TextStyle(
                              color: darkTextColor,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${food.calories} kcal • ${food.portion}',
                            style: const TextStyle(
                              color: greyText,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.add_circle,
                        color: primaryGreen,
                        size: 28,
                      ),
                      onPressed: () {
                        setState(() {
                          widget.meal.foods.add(food);
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${food.name} added!'),
                            backgroundColor: primaryGreen,
                            behavior: SnackBarBehavior.floating,
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ).animate().fadeIn().slideX(begin: 0.1);
            }),

            if (filteredFoods.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24.0),
                child: Text(
                  'No matching foods found.',
                  style: TextStyle(color: greyText, fontSize: 16),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 4: MACRO STATS SCREEN (CHARTS)
// ============================================================================

class MacroStatsScreen extends StatefulWidget {
  const MacroStatsScreen({super.key});

  @override
  State<MacroStatsScreen> createState() => _MacroStatsScreenState();
}

class _MacroStatsScreenState extends State<MacroStatsScreen> {
  @override
  Widget build(BuildContext context) {
    // Calculate aggregate data
    final today = _weekPlan[_selectedDayIndex];
    final totalPro = today.totalProtein;
    final totalCarb = today.totalCarbs;
    final totalFat = today.totalFat;
    final totalMacros = (totalPro + totalCarb + totalFat).toDouble();
    final double proPercent = totalMacros > 0
        ? (totalPro / totalMacros) * 100
        : 0;
    final double carbPercent = totalMacros > 0
        ? (totalCarb / totalMacros) * 100
        : 0;
    final double fatPercent = totalMacros > 0
        ? (totalFat / totalMacros) * 100
        : 0;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: darkTextColor,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Weekly Statistics',
          style: TextStyle(
            color: darkTextColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            // Bar Chart (Weekly Calories)
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
              padding: const EdgeInsets.all(20.0),
              height: 280,
              decoration: BoxDecoration(
                color: cardWhite,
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
                    'Weekly Calories',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
                                if (value.toInt() >= _weekPlan.length) {
                                  return const SizedBox.shrink();
                                }
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    _weekPlan[value.toInt()].dayName,
                                    style: const TextStyle(
                                      color: greyText,
                                      fontSize: 12,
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
                        barGroups: _weekPlan.asMap().entries.map((entry) {
                          final idx = entry.key;
                          final plan = entry.value;
                          final isSelected = idx == _selectedDayIndex;
                          return BarChartGroupData(
                            x: idx,
                            barRods: [
                              BarChartRodData(
                                toY: plan.totalCalories.toDouble(),
                                color: isSelected ? primaryGreen : lightGreenBg,
                                width: 16,
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().scale(delay: 100.ms),

            // Pie Chart (Today's Macros)
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: cardWhite,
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
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Today\'s Macros',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildMacroLegend('Protein', totalPro, Colors.blue),
                        const SizedBox(height: 12),
                        _buildMacroLegend('Carbs', totalCarb, primaryGreen),
                        const SizedBox(height: 12),
                        _buildMacroLegend('Fat', totalFat, orangeColor),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: SizedBox(
                      height: 150,
                      child: PieChart(
                        PieChartData(
                          sectionsSpace: 4,
                          centerSpaceRadius: 30,
                          sections: [
                            PieChartSectionData(
                              color: Colors.blue,
                              value: proPercent,
                              title: '${proPercent.toInt()}%',
                              radius: 35,
                              titleStyle: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            PieChartSectionData(
                              color: primaryGreen,
                              value: carbPercent,
                              title: '${carbPercent.toInt()}%',
                              radius: 35,
                              titleStyle: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            PieChartSectionData(
                              color: orangeColor,
                              value: fatPercent,
                              title: '${fatPercent.toInt()}%',
                              radius: 35,
                              titleStyle: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),

            // Daily Summary Container
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: orangeColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  const Icon(
                    FontAwesomeIcons.fire,
                    color: orangeColor,
                    size: 28,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Calorie Goal Status',
                          style: TextStyle(
                            color: darkTextColor,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'You have consumed ${today.totalCalories} out of 2000 kcal today. Keep it up!',
                          style: const TextStyle(
                            color: greyText,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 500.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildMacroLegend(String label, int value, Color color) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: greyText, fontSize: 14)),
        const Spacer(),
        Text(
          '${value}g',
          style: const TextStyle(
            color: darkTextColor,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
