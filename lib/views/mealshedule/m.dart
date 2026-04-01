import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Constants & Colors ---

const Color textDark = Color(0xFF1A1C20);
const Color textGrey = Color(0xFF989B9F);
const Color cardWhite = Colors.white;
const Color accentGreen = Color(0xFF81A954);
const Color accentYellow = Color(0xFFF7C95F);
const Color bgLightGrey = Color(0xFFF5F6F6);
const Color addFoodBg = Color(0xFFF0F6EA);
const Color primaryBlue = Color(0xFF4A90E2);

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums ---

enum GoalType { protein, calories, fats }

enum FoodFilter { all, favorites, recent }

enum AnalyticsTab { calories, macros }

// ============================================================================
// SCREEN 1: MEAL SCHEDULE SCREEN
// ============================================================================

class MealScheduleScreenqaa extends StatefulWidget {
  const MealScheduleScreenqaa({super.key});

  @override
  State<MealScheduleScreenqaa> createState() => _MealScheduleScreenqaaState();
}

class _MealScheduleScreenqaaState extends State<MealScheduleScreenqaa> {
  int _selectedDate = 20;

  final List<Map<String, dynamic>> _dates = [
    {'day': 'Sun', 'date': 17},
    {'day': 'Mon', 'date': 18},
    {'day': 'Tue', 'date': 19},
    {'day': 'Wed', 'date': 20},
    {'day': 'Thu', 'date': 21},
    {'day': 'Fri', 'date': 22},
    {'day': 'Sat', 'date': 23},
  ];

  final List<Map<String, dynamic>> _breakfastItems = [
    {
      'icon': '🥑',
      'name': 'Avocado Toast',
      'details': '2 slice • 100 g',
      'cal': 120,
      'protein': 4,
      'fat': 10,
    },
    {
      'icon': '☕',
      'name': 'Black Coffee',
      'details': '1 cup • 100 ml',
      'cal': 2,
      'protein': 0,
      'fat': 0,
    },
  ];

  final List<Map<String, dynamic>> _lunchItems = [
    {
      'icon': '🐟',
      'name': 'Salmon Poke Bowl',
      'details': '1 bowl • 350 g',
      'cal': 420,
      'protein': 30,
      'fat': 15,
    },
  ];

  void _navigateToAddFood(String mealType) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddFoodScreen(mealType: mealType),
      ),
    );

    if (result != null && result is Map<String, dynamic>) {
      setState(() {
        if (mealType == 'Breakfast') {
          _breakfastItems.add(result);
        } else if (mealType == 'Lunch') {
          _lunchItems.add(result);
        }
      });
    }
  }

  void _navigateToAnalytics() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const WeeklyAnalyticsScreen()),
    );
  }

  void _removeFood(String mealType, int index) {
    setState(() {
      if (mealType == 'Breakfast') {
        _breakfastItems.removeAt(index);
      } else if (mealType == 'Lunch') {
        _lunchItems.removeAt(index);
      }
    });
  }

  int _calculateTotalCals(List<Map<String, dynamic>> items) {
    int total = 0;
    for (var item in items) {
      total += (item['cal'] as int);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    int totalBreakfastCals = _calculateTotalCals(_breakfastItems);
    int totalLunchCals = _calculateTotalCals(_lunchItems);
    int totalCalsConsumed = totalBreakfastCals + totalLunchCals;
    double calProgress = (totalCalsConsumed / 2000).clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ).animate().fadeIn(duration: 400.ms).scale(),
        title: const Text(
          'Meal Schedule',
          style: TextStyle(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
        actions: [
          IconButton(
            icon: const Icon(Icons.analytics, color: textDark, size: 24),
            onPressed: _navigateToAnalytics,
          ).animate().fadeIn(duration: 400.ms).scale(),
          const Padding(
            padding: EdgeInsets.only(right: 14.0),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(profileImageUrl),
            ),
          ).animate().fadeIn(duration: 400.ms).scale(),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Date Selection Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(10.0),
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
                          const Icon(Icons.chevron_left, color: textDark),
                          const Text(
                            'August 2025',
                            style: TextStyle(
                              color: textDark,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Icon(Icons.chevron_right, color: textDark),
                        ],
                      ),
                      const SizedBox(height: 10),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: _dates.map((d) {
                            final bool isSelected = d['date'] == _selectedDate;
                            return GestureDetector(
                              onTap: () => setState(
                                () => _selectedDate = d['date'] as int,
                              ),
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 7.0,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14.0,
                                  vertical: 12.0,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected ? accentGreen : bgLightGrey,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      d['day'] as String,
                                      style: TextStyle(
                                        color: isSelected
                                            ? cardWhite
                                            : textGrey,
                                        fontSize: 12,
                                        fontWeight: isSelected
                                            ? FontWeight.w600
                                            : FontWeight.normal,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? cardWhite
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        '${d['date']}',
                                        style: const TextStyle(
                                          color: textDark,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 600.ms).slideX(begin: 0.1),
                const SizedBox(height: 5),

                // Daily Nutrition Goal Section Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 7.0),
                  child: Row(
                    children: [
                      const Text('🥑', style: TextStyle(fontSize: 20)),
                      const SizedBox(width: 8),
                      const Text(
                        'Daily Nutrition Goal',
                        style: TextStyle(
                          color: textDark,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      const Icon(Icons.more_horiz, color: textGrey),
                    ],
                  ),
                ).animate().fadeIn(delay: 200.ms),
                const SizedBox(height: 5),

                // Nutrition Rings Card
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
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildGoalRing(
                        GoalType.protein,
                        '62%',
                        '🥩',
                        'Protein',
                        '52g',
                        '/ 80g',
                        accentYellow,
                        300,
                      ),
                      _buildGoalRing(
                        GoalType.calories,
                        '${(calProgress * 100).toInt()}%',
                        '🔥',
                        'Calories',
                        '$totalCalsConsumed',
                        '/ 2000',
                        accentGreen,
                        450,
                      ),
                      _buildGoalRing(
                        GoalType.fats,
                        '45%',
                        '🧀',
                        'Fats',
                        '63g',
                        '/ 140g',
                        primaryBlue,
                        600,
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.2),
                const SizedBox(height: 10),

                // Breakfast Card
                _buildMealCard(
                  emoji: '🥪',
                  mealName: 'Breakfast',
                  totalCals: '$totalBreakfastCals',
                  maxCals: '/ 500 Kcal',
                  items: _breakfastItems,
                  delay: 300,
                ),
                const SizedBox(height: 10),

                // Lunch Card
                _buildMealCard(
                  emoji: '🥗',
                  mealName: 'Lunch',
                  totalCals: '$totalLunchCals',
                  maxCals: '/ 700 Kcal',
                  items: _lunchItems,
                  delay: 400,
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGoalRing(
    GoalType type,
    String percentage,
    String emoji,
    String label,
    String current,
    String total,
    Color ringColor,
    int delay,
  ) {
    double progress = double.tryParse(percentage.replaceAll('%', '')) ?? 0;
    progress = (progress / 100).clamp(0.0, 1.0);

    return Column(
      children: [
        SizedBox(
          width: 70,
          height: 70,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CircularProgressIndicator(
                value: 1.0,
                strokeWidth: 6,
                color: bgLightGrey,
              ),
              CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 6,
                    backgroundColor: Colors.transparent,
                    color: ringColor,
                    strokeCap: StrokeCap.round,
                  )
                  .animate(key: ValueKey(progress))
                  .scaleXY(
                    delay: delay.ms,
                    duration: 800.ms,
                    curve: Curves.easeOutCubic,
                  ),
              Center(
                child:
                    Text(
                          percentage,
                          style: const TextStyle(
                            color: textDark,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                        .animate(key: ValueKey(percentage))
                        .fadeIn(delay: (delay + 100).ms),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
          decoration: BoxDecoration(
            color: bgLightGrey.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(emoji, style: const TextStyle(fontSize: 12)),
                  const SizedBox(width: 4),
                  Text(
                    label,
                    style: const TextStyle(
                      color: textDark,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    current,
                    style: const TextStyle(
                      color: textDark,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    total,
                    style: const TextStyle(color: textGrey, fontSize: 10),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.1);
  }

  Widget _buildMealCard({
    required String emoji,
    required String mealName,
    required String totalCals,
    required String maxCals,
    required List<Map<String, dynamic>> items,
    required int delay,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7.0),
      padding: const EdgeInsets.all(10.0),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 22)),
              const SizedBox(width: 12),
              Text(
                mealName,
                style: const TextStyle(
                  color: textDark,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () => _navigateToAddFood(mealName),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12.0,
                    vertical: 8.0,
                  ),
                  decoration: BoxDecoration(
                    color: addFoodBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.add, color: accentGreen, size: 14),
                      const SizedBox(width: 4),
                      const Text(
                        'Add Food',
                        style: TextStyle(
                          color: accentGreen,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 38.0, bottom: 8.0, top: 4.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  totalCals,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate(key: ValueKey(totalCals)).fadeIn(),
                Text(
                  maxCals,
                  style: const TextStyle(color: textGrey, fontSize: 14),
                ),
              ],
            ),
          ),
          const Divider(color: bgLightGrey, thickness: 1.5, height: 1),
          const SizedBox(height: 4),
          if (items.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16.0),
              child: Center(
                child: Text(
                  'No food logged yet',
                  style: TextStyle(color: textGrey),
                ),
              ),
            )
          else
            ...List.generate(items.length, (index) {
              final item = items[index];
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: bgLightGrey,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        item['icon'] as String,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'] as String,
                            style: const TextStyle(
                              color: textDark,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item['details'] as String,
                            style: const TextStyle(
                              color: textGrey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${item['cal']} kcal',
                          style: const TextStyle(
                            color: textDark,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        GestureDetector(
                          onTap: () => _removeFood(mealName, index),
                          child: const Icon(
                            Icons.delete_outline,
                            color: Colors.redAccent,
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: (100 * index).ms).slideX(begin: 0.05);
            }),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.1);
  }
}

// ============================================================================
// SCREEN 2: ADD FOOD SCREEN
// ============================================================================

class AddFoodScreen extends StatefulWidget {
  final String mealType;
  const AddFoodScreen({super.key, required this.mealType});

  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  FoodFilter _selectedFilter = FoodFilter.all;
  String _searchQuery = '';

  final List<Map<String, dynamic>> _allFoods = [
    {
      'icon': '🍌',
      'name': 'Banana',
      'details': '1 medium • 118 g',
      'cal': 105,
      'protein': 1,
      'fat': 0,
      'filter': FoodFilter.favorites,
    },
    {
      'icon': '🥚',
      'name': 'Boiled Egg',
      'details': '1 large • 50 g',
      'cal': 78,
      'protein': 6,
      'fat': 5,
      'filter': FoodFilter.recent,
    },
    {
      'icon': '🥪',
      'name': 'Turkey Sandwich',
      'details': '1 sandwich • 250 g',
      'cal': 320,
      'protein': 25,
      'fat': 12,
      'filter': FoodFilter.all,
    },
    {
      'icon': '🥗',
      'name': 'Caesar Salad',
      'details': '1 bowl • 300 g',
      'cal': 250,
      'protein': 10,
      'fat': 18,
      'filter': FoodFilter.recent,
    },
    {
      'icon': '🍏',
      'name': 'Green Apple',
      'details': '1 medium • 182 g',
      'cal': 95,
      'protein': 0,
      'fat': 0,
      'filter': FoodFilter.favorites,
    }, {
      'icon': '🍌',
      'name': 'Banana',
      'details': '1 medium • 118 g',
      'cal': 105,
      'protein': 1,
      'fat': 0,
      'filter': FoodFilter.favorites,
    },
    {
      'icon': '🥚',
      'name': 'Boiled Egg',
      'details': '1 large • 50 g',
      'cal': 78,
      'protein': 6,
      'fat': 5,
      'filter': FoodFilter.recent,
    },
    {
      'icon': '🥪',
      'name': 'Turkey Sandwich',
      'details': '1 sandwich • 250 g',
      'cal': 320,
      'protein': 25,
      'fat': 12,
      'filter': FoodFilter.all,
    },
    {
      'icon': '🥗',
      'name': 'Caesar Salad',
      'details': '1 bowl • 300 g',
      'cal': 250,
      'protein': 10,
      'fat': 18,
      'filter': FoodFilter.recent,
    },
    {
      'icon': '🍏',
      'name': 'Green Apple',
      'details': '1 medium • 182 g',
      'cal': 95,
      'protein': 0,
      'fat': 0,
      'filter': FoodFilter.favorites,
    },
  ];

  List<Map<String, dynamic>> get _filteredFoods {
    return _allFoods.where((food) {
      final matchesFilter =
          _selectedFilter == FoodFilter.all ||
          food['filter'] == _selectedFilter;
      final matchesSearch = (food['name'] as String).toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      return matchesFilter && matchesSearch;
    }).toList();
  }

  void _onFoodTapped(Map<String, dynamic> food) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            FoodDetailScreen(food: food, mealType: widget.mealType),
      ),
    );
    if (result != null) {
      if (mounted && Navigator.canPop(context)) {
        Navigator.pop(context, result);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ).animate().fadeIn(duration: 400.ms),
        title: Text(
          'Add to ${widget.mealType}',
          style: const TextStyle(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                    hintText: 'Search food...',
                    hintStyle: TextStyle(color: textGrey, fontSize: 15),
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: textGrey),
                  ),
                ),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
              const SizedBox(height: 10),

              // Filters
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: FoodFilter.values.map((filter) {
                    final isSelected = _selectedFilter == filter;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedFilter = filter),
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
                          filter.name.toUpperCase(),
                          style: TextStyle(
                            color: isSelected ? cardWhite : textGrey,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.1),
              ),
              const SizedBox(height: 10),

              // Food List
              Expanded(
                child: _filteredFoods.isEmpty
                    ? const Center(
                        child: Text(
                          'No food found.',
                          style: TextStyle(color: textGrey),
                        ),
                      )
                    : ListView.separated(
                        itemCount: _filteredFoods.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final food = _filteredFoods[index];
                          return GestureDetector(
                            onTap: () => _onFoodTapped(food),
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
                                          Container(
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: bgLightGrey,
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                            ),
                                            child: Text(
                                              food['icon'] as String,
                                              style: const TextStyle(
                                                fontSize: 24,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  food['name'] as String,
                                                  style: const TextStyle(
                                                    color: textDark,
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  food['details'] as String,
                                                  style: const TextStyle(
                                                    color: textGrey,
                                                    fontSize: 13,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 6,
                                            ),
                                            decoration: BoxDecoration(
                                              color: addFoodBg,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              '${food['cal']} kcal',
                                              style: const TextStyle(
                                                color: accentGreen,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                    .animate()
                                    .fadeIn(delay: (400 + index * 50).ms)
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
// SCREEN 3: FOOD DETAIL SCREEN
// ============================================================================

class FoodDetailScreen extends StatefulWidget {
  final Map<String, dynamic> food;
  final String mealType;

  const FoodDetailScreen({
    super.key,
    required this.food,
    required this.mealType,
  });

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {
  double _servings = 1.0;

  void _adjustServings(double delta) {
    setState(() {
      _servings = (_servings + delta).clamp(0.5, 10.0);
    });
  }

  void _logFood() {
    final loggedFood = {
      'icon': widget.food['icon'],
      'name': widget.food['name'],
      'details': '${_servings.toStringAsFixed(1)} servings',
      'cal': ((widget.food['cal'] as int) * _servings).round(),
      'protein': ((widget.food['protein'] as int) * _servings).round(),
      'fat': ((widget.food['fat'] as int) * _servings).round(),
    };
    if (Navigator.canPop(context)) {
      Navigator.pop(context, loggedFood);
    }
  }

  @override
  Widget build(BuildContext context) {
    final int currentCals = ((widget.food['cal'] as int) * _servings).round();
    final int currentProtein = ((widget.food['protein'] as int) * _servings)
        .round();
    final int currentFat = ((widget.food['fat'] as int) * _servings).round();
    // Dummy carb calculation for chart
    final int currentCarbs =
        (currentCals - (currentProtein * 4) - (currentFat * 9)) ~/ 4;
    final int safeCarbs = currentCarbs > 0 ? currentCarbs : 0;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ).animate().fadeIn(duration: 400.ms),
        title: const Text(
          'Food Details',
          style: TextStyle(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms),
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
                      // Hero Icon
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(32.0),
                        decoration: BoxDecoration(
                          color: bgLightGrey,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          widget.food['icon'] as String,
                          style: const TextStyle(fontSize: 80),
                        ),
                      ).animate().scale(
                        duration: 600.ms,
                        curve: Curves.easeOutBack,
                      ),
                      const SizedBox(height: 24),

                      Text(
                        widget.food['name'] as String,
                        style: const TextStyle(
                          color: textDark,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
                      const SizedBox(height: 8),
                      Text(
                        widget.food['details'] as String,
                        style: const TextStyle(color: textGrey, fontSize: 14),
                      ).animate().fadeIn(delay: 300.ms),
                      const SizedBox(height: 32),

                      // Servings Adjuster
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(16.0),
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
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Servings',
                              style: TextStyle(
                                color: textDark,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () => _adjustServings(-0.5),
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: bgLightGrey,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.remove,
                                      color: textDark,
                                      size: 20,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                SizedBox(
                                  width: 40,
                                  child: Text(
                                    _servings.toStringAsFixed(1),
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: textDark,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ).animate(key: ValueKey(_servings)).scale(),
                                ),
                                const SizedBox(width: 16),
                                GestureDetector(
                                  onTap: () => _adjustServings(0.5),
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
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
                      ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1),
                      const SizedBox(height: 24),

                      // Macros Chart
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(20.0),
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
                        child: Column(
                          children: [
                            Text(
                              '$currentCals kcal',
                              style: const TextStyle(
                                color: textDark,
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ).animate(key: ValueKey(currentCals)).fadeIn(),
                            const SizedBox(height: 24),
                            SizedBox(
                              height: 160,
                              child: PieChart(
                                PieChartData(
                                  sectionsSpace: 4,
                                  centerSpaceRadius: 40,
                                  sections: [
                                    PieChartSectionData(
                                      color: accentYellow,
                                      value: currentProtein.toDouble(),
                                      title: '${currentProtein}g',
                                      radius: 40,
                                      titleStyle: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: cardWhite,
                                      ),
                                    ),
                                    PieChartSectionData(
                                      color: primaryBlue,
                                      value: currentFat.toDouble(),
                                      title: '${currentFat}g',
                                      radius: 40,
                                      titleStyle: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: cardWhite,
                                      ),
                                    ),
                                    PieChartSectionData(
                                      color: accentGreen,
                                      value: safeCarbs.toDouble(),
                                      title: '${safeCarbs}g',
                                      radius: 40,
                                      titleStyle: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: cardWhite,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ).animate().scale(
                              delay: 500.ms,
                              curve: Curves.easeOutBack,
                            ),
                            const SizedBox(height: 24),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildMacroLegend(accentYellow, 'Protein'),
                                _buildMacroLegend(primaryBlue, 'Fat'),
                                _buildMacroLegend(accentGreen, 'Carbs'),
                              ],
                            ).animate().fadeIn(delay: 600.ms),
                          ],
                        ),
                      ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.1),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),

              // Action Button
              GestureDetector(
                onTap: _logFood,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.symmetric(vertical: 18.0),
                  decoration: BoxDecoration(
                    color: accentGreen,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: accentGreen.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      'Log to ${widget.mealType}',
                      style: const TextStyle(
                        color: cardWhite,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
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

  Widget _buildMacroLegend(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: textDark,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// SCREEN 4: WEEKLY ANALYTICS SCREEN
// ============================================================================

class WeeklyAnalyticsScreen extends StatefulWidget {
  const WeeklyAnalyticsScreen({super.key});

  @override
  State<WeeklyAnalyticsScreen> createState() => _WeeklyAnalyticsScreenState();
}

class _WeeklyAnalyticsScreenState extends State<WeeklyAnalyticsScreen> {
  AnalyticsTab _selectedTab = AnalyticsTab.calories;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ).animate().fadeIn(duration: 400.ms),
        title: const Text(
          'Weekly Report',
          style: TextStyle(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              // Tab Selector
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.all(6.0),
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
                  children: AnalyticsTab.values.map((tab) {
                    final isSelected = _selectedTab == tab;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedTab = tab),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: isSelected ? textDark : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              tab.name.toUpperCase(),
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
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
              const SizedBox(height: 24),

              // Chart Container
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(20.0),
                  width: double.infinity,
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
                      Text(
                        _selectedTab == AnalyticsTab.calories
                            ? 'Daily Calorie Intake'
                            : 'Macro Distribution',
                        style: const TextStyle(
                          color: textDark,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ).animate(key: ValueKey(_selectedTab)).fadeIn(),
                      const SizedBox(height: 24),
                      Expanded(
                        child: _selectedTab == AnalyticsTab.calories
                            ? _buildCaloriesChart()
                            : _buildMacrosChart(),
                      ),
                    ],
                  ),
                ).animate().scale(duration: 500.ms, curve: Curves.easeOutBack),
              ),
              const SizedBox(height: 24),

              // Summary Stat
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: accentGreen.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: accentGreen,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.trending_down,
                        color: cardWhite,
                        size: 24,
                      ),
                    ).animate().scale(delay: 400.ms),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Great Job!',
                            style: TextStyle(
                              color: textDark,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'You hit your goals 5 days this week.',
                            style: TextStyle(color: textGrey, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCaloriesChart() {
    return BarChart(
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
                const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                if (value >= 0 && value < days.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      days[value.toInt()],
                      style: const TextStyle(color: textGrey, fontSize: 11),
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 35,
              interval: 1000,
              getTitlesWidget: (value, meta) {
                if (value == 0) return const SizedBox();
                return Text(
                  '${(value / 1000).toStringAsFixed(1)}k',
                  style: const TextStyle(color: textDark, fontSize: 11),
                );
              },
            ),
          ),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 1000,
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: textGrey.withValues(alpha: 0.1),
              strokeWidth: 1,
              dashArray: [4, 4],
            );
          },
        ),
        borderData: FlBorderData(show: false),
        barGroups: [
          _buildCalBarGroup(0, 1800),
          _buildCalBarGroup(1, 2100),
          _buildCalBarGroup(2, 1950),
          _buildCalBarGroup(3, 1600),
          _buildCalBarGroup(4, 2200),
          _buildCalBarGroup(5, 2000),
          _buildCalBarGroup(6, 1900),
        ],
      ),
    );
  }

  BarChartGroupData _buildCalBarGroup(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: accentGreen,
          width: 16,
          borderRadius: BorderRadius.circular(4),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 2500,
            color: bgLightGrey,
          ),
        ),
      ],
    );
  }

  Widget _buildMacrosChart() {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: 300,
        barTouchData: BarTouchData(enabled: false),
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                if (value >= 0 && value < days.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      days[value.toInt()],
                      style: const TextStyle(color: textGrey, fontSize: 11),
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
        barGroups: [
          _buildMacroBarGroup(0, 120, 80, 50),
          _buildMacroBarGroup(1, 150, 60, 40),
          _buildMacroBarGroup(2, 110, 90, 60),
          _buildMacroBarGroup(3, 90, 70, 50),
          _buildMacroBarGroup(4, 160, 85, 45),
          _buildMacroBarGroup(5, 140, 75, 55),
          _buildMacroBarGroup(6, 130, 80, 60),
        ],
      ),
    );
  }

  BarChartGroupData _buildMacroBarGroup(
    int x,
    double carbs,
    double protein,
    double fat,
  ) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: carbs + protein + fat,
          width: 16,
          borderRadius: BorderRadius.circular(4),
          rodStackItems: [
            BarChartRodStackItem(0, carbs, accentGreen),
            BarChartRodStackItem(carbs, carbs + protein, accentYellow),
            BarChartRodStackItem(
              carbs + protein,
              carbs + protein + fat,
              primaryBlue,
            ),
          ],
        ),
      ],
    );
  }
}
