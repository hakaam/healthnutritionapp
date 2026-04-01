import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Constants & Colors ---

const Color textDark = Color(0xFF1E1E1E);
const Color textGrey = Color(0xFF8A8A8E);
const Color cardWhite = Colors.white;
const Color primaryGreen = Color(0xFF22C55E);
const Color lightGreen = Color(0xFF4ADE80);
const Color accentOrange = Color(0xFFFF7A45);
const Color bgLight = Color(0xFFF5F6F8);

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums ---

enum MealType { breakfast, lunch, dinner }

enum FoodCategory { all, fruits, vegetables, meat, snacks }

enum ChartTimeframe { weekly, monthly }

// ============================================================================
// SCREEN 1: DAILY NUTRITIONS SCREEN
// ============================================================================

class DailyNutritionsScreen extends StatefulWidget {
  const DailyNutritionsScreen({super.key});

  @override
  State<DailyNutritionsScreen> createState() => _DailyNutritionsScreenState();
}

class _DailyNutritionsScreenState extends State<DailyNutritionsScreen> {
  int _selectedDateIndex = 2;
  MealType _selectedMealType = MealType.breakfast;

  final List<Map<String, String>> _dates = [
    {'month': 'Aug', 'day': '27'},
    {'month': 'Aug', 'day': '28'},
    {'month': 'Aug', 'day': '29'},
    {'month': 'Aug', 'day': '30'},
    {'month': 'Aug', 'day': '31'},
  ];

  final Map<MealType, List<Map<String, dynamic>>> _meals = {
    MealType.breakfast: [
      {
        'title': 'Salad with egg',
        'cals': 294,
        'weight': '100g',
        'prot': 25,
        'carbs': 21,
        'fat': 14,
        'img':
            'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?q=80&w=200&auto=format&fit=crop',
      },
      {
        'title': 'Green vegetable',
        'cals': 394,
        'weight': '200g',
        'prot': 27,
        'carbs': 32,
        'fat': 42,
        'img':
            'https://images.unsplash.com/photo-1540420773420-3366772f4999?q=80&w=200&auto=format&fit=crop',
      },
      {
        'title': 'Salad with egg',
        'cals': 294,
        'weight': '100g',
        'prot': 25,
        'carbs': 21,
        'fat': 14,
        'img':
            'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?q=80&w=200&auto=format&fit=crop',
      },
      {
        'title': 'Green vegetable',
        'cals': 394,
        'weight': '200g',
        'prot': 27,
        'carbs': 32,
        'fat': 42,
        'img':
            'https://images.unsplash.com/photo-1540420773420-3366772f4999?q=80&w=200&auto=format&fit=crop',
      },
    ],
    MealType.lunch: [
      {
        'title': 'Grilled Chicken',
        'cals': 450,
        'weight': '250g',
        'prot': 45,
        'carbs': 10,
        'fat': 15,
        'img':
            'https://images.unsplash.com/photo-1525351484163-7529414344d8?q=80&w=200&auto=format&fit=crop',
      },
    ],
    MealType.dinner: [],
  };

  void _navigateToAddFood() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AddFoodScreen(mealType: _selectedMealType),
      ),
    );
    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        _meals[_selectedMealType]!.add(result);
      });
    }
  }

  void _navigateToAnalytics() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NutritionAnalyticsScreen()),
    );
  }

  void _navigateToDetail(Map<String, dynamic> foodItem) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NutritionDetailScreen(foodData: foodItem),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentMeals = _meals[_selectedMealType] ?? [];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ).animate().fadeIn(duration: 400.ms),
        title: const Text(
          'Daily\nNutritions',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w900,
            height: 1.1,
            color: textDark,
          ),
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2),
        actions: [
          IconButton(
            icon: const Icon(
              FontAwesomeIcons.chartPie,
              color: textDark,
              size: 22,
            ),
            onPressed: _navigateToAnalytics,
          ).animate().fadeIn(duration: 400.ms).scale(),
          Padding(
            padding: const EdgeInsets.only(right: 14.0, left: 8.0),
            child: const CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(profileImageUrl),
            ).animate().fadeIn(duration: 400.ms).scale(),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dates Horizontal Scroll
              SizedBox(
                height: 90,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _dates.length,
                  itemBuilder: (context, index) {
                    final date = _dates[index];
                    final isSelected = index == _selectedDateIndex;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedDateIndex = index),
                      child: DateCard(
                        month: date['month']!,
                        day: date['day']!,
                        isSelected: isSelected,
                      ),
                    );
                  },
                ),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
              const SizedBox(height: 8),

              // Meal Tabs
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.all(6.0),
                decoration: BoxDecoration(
                  color: bgLight,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: textGrey.withValues(alpha: 0.1)),
                ),
                child: Row(
                  children: MealType.values.map((type) {
                    final isSelected = _selectedMealType == type;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedMealType = type),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: isSelected ? cardWhite : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.05,
                                      ),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ]
                                : [],
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            type.name[0].toUpperCase() + type.name.substring(1),
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.w600,
                              color: isSelected ? textDark : textGrey,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ).animate().slideY(delay: 300.ms, begin: 0.1).fadeIn(),
              const SizedBox(height: 8),

              // Meal List Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 7.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${currentMeals.length} Items',
                      style: const TextStyle(
                        color: textGrey,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    GestureDetector(
                      onTap: _navigateToAddFood,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: accentOrange.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.add, color: accentOrange, size: 16),
                            SizedBox(width: 4),
                            Text(
                              'Add',
                              style: TextStyle(
                                color: accentOrange,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 400.ms),
              const SizedBox(height: 8),

              // Food Cards
              Expanded(
                child: currentMeals.isEmpty
                    ? const Center(
                        child: Text(
                          'No meals logged yet.',
                          style: TextStyle(color: textGrey, fontSize: 16),
                        ),
                      )
                    : ListView.separated(
                        itemCount: currentMeals.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final meal = currentMeals[index];
                          return GestureDetector(
                                onTap: () => _navigateToDetail(meal),
                                child: MealCard(
                                  title: meal['title'],
                                  calories: '${meal['cals']} kcal',
                                  weight: meal['weight'],
                                  imageUrl: meal['img'],
                                  protein: '${meal['prot']} g',
                                  carbs: '${meal['carbs']} g',
                                  fat: '${meal['fat']} g',
                                ),
                              )
                              .animate()
                              .slideY(delay: (400 + index * 100).ms, begin: 0.1)
                              .fadeIn();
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

class DateCard extends StatelessWidget {
  final String month;
  final String day;
  final bool isSelected;

  const DateCard({
    super.key,
    required this.month,
    required this.day,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 4.0, left: 4.0),
      padding: const EdgeInsets.all(4),
      width: 65,
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? accentOrange : textGrey.withValues(alpha: 0.2),
          width: 2,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? accentOrange : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              month,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: isSelected ? cardWhite : textDark,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              day,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isSelected ? cardWhite : textGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MealCard extends StatelessWidget {
  final String title;
  final String calories;
  final String weight;
  final String imageUrl;
  final String protein;
  final String carbs;
  final String fat;

  const MealCard({
    super.key,
    required this.title,
    required this.calories,
    required this.weight,
    required this.imageUrl,
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: textGrey.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: DecorationImage(
                    image: NetworkImage(imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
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
                        color: textDark,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          FontAwesomeIcons.fire,
                          size: 12,
                          color: accentOrange,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '$calories · $weight',
                          style: const TextStyle(fontSize: 13, color: textGrey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(
                FontAwesomeIcons.chevronRight,
                size: 16,
                color: textGrey,
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(height: 1),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMacroInfo(protein, 'Protein', primaryGreen),
              _buildMacroInfo(carbs, 'Carbs', const Color(0xFFF1C40F)),
              _buildMacroInfo(fat, 'Fat', const Color(0xFF9B59B6)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMacroInfo(String value, String label, Color color) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 30,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(fontSize: 12, color: textGrey)),
          ],
        ),
      ],
    );
  }
}

// ============================================================================
// SCREEN 2: NUTRITION DETAIL SCREEN
// ============================================================================

class NutritionDetailScreen extends StatefulWidget {
  final Map<String, dynamic> foodData;

  const NutritionDetailScreen({super.key, required this.foodData});

  @override
  State<NutritionDetailScreen> createState() => _NutritionDetailScreenState();
}

class _NutritionDetailScreenState extends State<NutritionDetailScreen> {
  double _servings = 1.0;

  void _updateServings(double delta) {
    setState(() {
      _servings = (_servings + delta).clamp(0.5, 5.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final int currentCals = (widget.foodData['cals'] * _servings).round();
    final int currentProt = (widget.foodData['prot'] * _servings).round();
    final int currentCarbs = (widget.foodData['carbs'] * _servings).round();
    final int currentFat = (widget.foodData['fat'] * _servings).round();

    // Calculate dynamic percentages based on an arbitrary daily goal to make progress bars meaningful
    final double protProgress = (currentProt / 100).clamp(0.0, 1.0);
    final double carbProgress = (currentCarbs / 250).clamp(0.0, 1.0);
    final double fatProgress = (currentFat / 70).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(duration: 400.ms),
        title: const Text(
          'Nutrition',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
        actions: [
          IconButton(
            icon: const Icon(FontAwesomeIcons.heart, color: textDark, size: 20),
            onPressed: () {},
          ).animate().scale(delay: 200.ms),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Header Image
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        height: 240,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: primaryGreen.withValues(alpha: 0.2),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Image.network(
                            widget.foodData['img'],
                            fit: BoxFit.cover,
                          ),
                        ),
                      ).animate().slideY(delay: 100.ms, begin: 0.1).fadeIn(),
                      const SizedBox(height: 10),

                      // Title & Calories
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: cardWhite,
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
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    widget.foodData['title'],
                                    style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: textDark,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ).animate().fadeIn(delay: 200.ms),
                                ),
                                Text(
                                  '${(_servings * 100).round()}g',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: primaryGreen,
                                  ),
                                ).animate().fadeIn(delay: 300.ms),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Nutrition values',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: textGrey,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  '$currentCals Kcal',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    color: accentOrange,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ).animate(key: ValueKey(currentCals)).scale(),
                              ],
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
                      const SizedBox(height: 8),

                      // Portion Control
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: cardWhite,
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Portion Size',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: textDark,
                              ),
                            ),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () => _updateServings(-0.5),
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: bgLight,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.remove, size: 20),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                SizedBox(
                                  width: 40,
                                  child: Text(
                                    _servings.toStringAsFixed(1),
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: textDark,
                                    ),
                                  ).animate(key: ValueKey(_servings)).scale(),
                                ),
                                const SizedBox(width: 16),
                                GestureDetector(
                                  onTap: () => _updateServings(0.5),
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: const BoxDecoration(
                                      color: textDark,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.add,
                                      color: cardWhite,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 300.ms),
                      const SizedBox(height: 8),

                      // Progress Bars
                      _buildMacroProgress(
                        icon: FontAwesomeIcons.leaf,
                        color: primaryGreen,
                        title: 'Protein',
                        amount: '${currentProt}g',
                        progress: protProgress,
                        delay: 400,
                      ),
                      _buildMacroProgress(
                        icon: FontAwesomeIcons.wheatAwn,
                        color: const Color(0xFFFFCA28),
                        title: 'Carbs',
                        amount: '${currentCarbs}g',
                        progress: carbProgress,
                        delay: 500,
                      ),
                      _buildMacroProgress(
                        icon: FontAwesomeIcons.cubes,
                        color: const Color(0xFFAB47BC),
                        title: 'Fat',
                        amount: '${currentFat}g',
                        progress: fatProgress,
                        delay: 600,
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),

              // Bottom Action Button
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  decoration: BoxDecoration(
                    color: primaryGreen,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: primaryGreen.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      'Save Changes',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: cardWhite,
                      ),
                    ),
                  ),
                ).animate().scale(delay: 700.ms),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMacroProgress({
    required IconData icon,
    required Color color,
    required String title,
    required String amount,
    required double progress,
    required int delay,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7.0, vertical: 3.0),
      padding: const EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: textGrey.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: textDark,
                      ),
                    ),
                    Text(
                      amount,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: textGrey,
                      ),
                    ).animate(key: ValueKey(amount)).fadeIn(),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  height: 6,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: bgLight,
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child:
                      FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: progress,
                            child: Container(
                              decoration: BoxDecoration(
                                color: color,
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),
                          )
                          .animate(key: ValueKey(progress))
                          .scaleX(
                            alignment: Alignment.centerLeft,
                            duration: 600.ms,
                            curve: Curves.easeOutQuart,
                          ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().slideY(delay: delay.ms, begin: 0.1).fadeIn();
  }
}

// ============================================================================
// SCREEN 3: ADD FOOD SCREEN
// ============================================================================

class AddFoodScreen extends StatefulWidget {
  final MealType mealType;
  const AddFoodScreen({super.key, required this.mealType});

  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  FoodCategory _selectedCategory = FoodCategory.all;
  String _searchQuery = '';

  final List<Map<String, dynamic>> _foodDatabase = [
    {
      'title': 'Avocado Toast',
      'cals': 250,
      'weight': '150g',
      'prot': 6,
      'carbs': 24,
      'fat': 12,
      'cat': FoodCategory.snacks,
      'img':
          'https://images.unsplash.com/photo-1541519227354-08fa5d50c44d?q=80&w=200&auto=format&fit=crop',
    },
    {
      'title': 'Oatmeal Bowl',
      'cals': 320,
      'weight': '200g',
      'prot': 10,
      'carbs': 54,
      'fat': 6,
      'cat': FoodCategory.all,
      'img':
          'https://images.unsplash.com/photo-1517673132405-a56a62b18caf?q=80&w=200&auto=format&fit=crop',
    },
    {
      'title': 'Apple',
      'cals': 95,
      'weight': '100g',
      'prot': 0,
      'carbs': 25,
      'fat': 0,
      'cat': FoodCategory.fruits,
      'img':
          'https://images.unsplash.com/photo-1600891964092-4316c288032e?q=80&w=200&auto=format&fit=crop',
    },
    {
      'title': 'Almonds',
      'cals': 164,
      'weight': '30g',
      'prot': 6,
      'carbs': 6,
      'fat': 14,
      'cat': FoodCategory.snacks,
      'img':
          'https://images.unsplash.com/photo-1508061253366-f7da158b6d46?q=80&w=200&auto=format&fit=crop',
    },
    {
      'title': 'Broccoli',
      'cals': 55,
      'weight': '150g',
      'prot': 4,
      'carbs': 11,
      'fat': 1,
      'cat': FoodCategory.vegetables,
      'img':
          'https://images.unsplash.com/photo-1459411621453-7b03977f4bfc?q=80&w=200&auto=format&fit=crop',
    },
    {
      'title': 'Steak',
      'cals': 650,
      'weight': '300g',
      'prot': 65,
      'carbs': 0,
      'fat': 40,
      'cat': FoodCategory.meat,
      'img':
          'https://images.unsplash.com/photo-1600891964092-4316c288032e?q=80&w=200&auto=format&fit=crop',
    },
  ];

  List<Map<String, dynamic>> get _filteredFoods {
    return _foodDatabase.where((food) {
      final matchesCategory =
          _selectedCategory == FoodCategory.all ||
          food['cat'] == _selectedCategory;
      final matchesSearch = food['title'].toString().toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _onFoodSelect(Map<String, dynamic> food) {
    Navigator.pop(context, food);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Add to ${widget.mealType.name[0].toUpperCase()}${widget.mealType.name.substring(1)}',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              // Search Bar
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 4.0,
                ),
                decoration: BoxDecoration(
                  color: cardWhite,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  onChanged: (val) => setState(() => _searchQuery = val),
                  decoration: const InputDecoration(
                    hintText: 'Search for food...',
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: textGrey),
                  ),
                ),
              ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),
              const SizedBox(height: 10),

              // Categories
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: FoodCategory.values.map((cat) {
                    final isSelected = _selectedCategory == cat;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedCategory = cat),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 12.0,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? textDark : cardWhite,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected
                                ? textDark
                                : textGrey.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Text(
                          cat.name.toUpperCase(),
                          style: TextStyle(
                            color: isSelected ? cardWhite : textGrey,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ).animate().fadeIn(delay: 200.ms).slideX(begin: 0.1),
              const SizedBox(height: 10),

              // List
              Expanded(
                child: _filteredFoods.isEmpty
                    ? const Center(
                        child: Text(
                          'No matching food found.',
                          style: TextStyle(color: textGrey),
                        ),
                      )
                    : ListView.separated(
                        itemCount: _filteredFoods.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final food = _filteredFoods[index];
                          return GestureDetector(
                            onTap: () => _onFoodSelect(food),
                            child:
                                Container(
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 7.0,
                                      ),
                                      padding: const EdgeInsets.all(8.0),
                                      decoration: BoxDecoration(
                                        color: cardWhite,
                                        borderRadius: BorderRadius.circular(20),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withValues(
                                              alpha: 0.03,
                                            ),
                                            blurRadius: 5,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                            child: Image.network(
                                              food['img'],
                                              width: 60,
                                              height: 60,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  food['title'],
                                                  style: const TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                    color: textDark,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  '${food['cals']} kcal • ${food['weight']}',
                                                  style: const TextStyle(
                                                    fontSize: 13,
                                                    color: textGrey,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.all(8),
                                            decoration: BoxDecoration(
                                              color: bgLight,
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(
                                              Icons.add,
                                              color: primaryGreen,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                    .animate()
                                    .fadeIn(delay: (300 + index * 50).ms)
                                    .slideX(begin: 0.05),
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
// SCREEN 4: NUTRITION ANALYTICS SCREEN
// ============================================================================

class NutritionAnalyticsScreen extends StatefulWidget {
  const NutritionAnalyticsScreen({super.key});

  @override
  State<NutritionAnalyticsScreen> createState() =>
      _NutritionAnalyticsScreenState();
}

class _NutritionAnalyticsScreenState extends State<NutritionAnalyticsScreen> {
  ChartTimeframe _selectedTimeframe = ChartTimeframe.weekly;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(duration: 400.ms),
        title: const Text(
          'Analytics',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              // Timeframe Toggle
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.all(6.0),
                decoration: BoxDecoration(
                  color: cardWhite,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: ChartTimeframe.values.map((tf) {
                    final isSelected = _selectedTimeframe == tf;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedTimeframe = tf),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: isSelected ? textDark : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              tf.name.toUpperCase(),
                              style: TextStyle(
                                color: isSelected ? cardWhite : textGrey,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),
              const SizedBox(height: 32),

              // Bar Chart Card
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
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Calories Intake',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Average: ${_selectedTimeframe == ChartTimeframe.weekly ? '1,850' : '2,100'} kcal',
                        style: const TextStyle(fontSize: 14, color: textGrey),
                      ),
                      const SizedBox(height: 32),
                      Expanded(
                        child:
                            BarChart(
                                  key: ValueKey(_selectedTimeframe),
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
                                            const style = TextStyle(
                                              color: textGrey,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                            );
                                            String text =
                                                _selectedTimeframe ==
                                                    ChartTimeframe.weekly
                                                ? [
                                                    'Mon',
                                                    'Tue',
                                                    'Wed',
                                                    'Thu',
                                                    'Fri',
                                                    'Sat',
                                                    'Sun',
                                                  ][value.toInt() % 7]
                                                : 'W${value.toInt() + 1}';
                                            return SideTitleWidget(
                                              axisSide: meta.axisSide,
                                              child: Text(text, style: style),
                                            );
                                          },
                                        ),
                                      ),
                                      leftTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: false,
                                        ),
                                      ),
                                      topTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: false,
                                        ),
                                      ),
                                      rightTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: false,
                                        ),
                                      ),
                                    ),
                                    gridData: FlGridData(show: false),
                                    borderData: FlBorderData(show: false),
                                    barGroups:
                                        _selectedTimeframe ==
                                            ChartTimeframe.weekly
                                        ? _getWeeklyChartData()
                                        : _getMonthlyChartData(),
                                  ),
                                )
                                .animate(key: ValueKey(_selectedTimeframe))
                                .scaleY(
                                  alignment: Alignment.bottomCenter,
                                  duration: 600.ms,
                                  curve: Curves.easeOutBack,
                                ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Summary Card
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: primaryGreen,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: primaryGreen.withValues(alpha: 0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: cardWhite.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_circle,
                        color: cardWhite,
                        size: 28,
                      ),
                    ).animate().scale(delay: 500.ms, curve: Curves.bounceOut),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Great Progress!',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: cardWhite,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'You hit your calorie goals most of the time.',
                            style: TextStyle(fontSize: 14, color: cardWhite),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.2),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  List<BarChartGroupData> _getWeeklyChartData() {
    return [
      _buildBar(0, 1800),
      _buildBar(1, 2100),
      _buildBar(2, 1950),
      _buildBar(3, 1700),
      _buildBar(4, 2300),
      _buildBar(5, 2000),
      _buildBar(6, 1850),
    ];
  }

  List<BarChartGroupData> _getMonthlyChartData() {
    return [
      _buildBar(0, 2000),
      _buildBar(1, 1900),
      _buildBar(2, 2200),
      _buildBar(3, 2100),
    ];
  }

  BarChartGroupData _buildBar(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: primaryGreen,
          width: 16,
          borderRadius: BorderRadius.circular(4),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 2500,
            color: bgLight,
          ),
        ),
      ],
    );
  }
}
