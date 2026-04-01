import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS & DATA MODELS ---

enum MealCategory { breakfast, lunch, dinner, snack }

class FoodDatabaseItem {
  final String name;
  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final String servingSize;

  FoodDatabaseItem({
    required this.name,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.servingSize,
  });
}

class LoggedMealRecord {
  final int id;
  final FoodDatabaseItem food;
  final MealCategory category;
  final String time;

  LoggedMealRecord({
    required this.id,
    required this.food,
    required this.category,
    required this.time,
  });
}

class WeeklyMealTrend {
  final int id;
  final String dayName;
  final double breakfastCals;
  final double lunchCals;
  final double dinnerCals;
  final double snackCals;

  WeeklyMealTrend({
    required this.id,
    required this.dayName,
    required this.breakfastCals,
    required this.lunchCals,
    required this.dinnerCals,
    required this.snackCals,
  });

  double get totalCals => breakfastCals + lunchCals + dinnerCals + snackCals;
}

// --- MAIN DAILY FOOD LOG DASHBOARD ---

class DailyFoodLogDashboard extends StatefulWidget {
  const DailyFoodLogDashboard({super.key});

  @override
  State<DailyFoodLogDashboard> createState() => DailyFoodLogDashboardState();
}

class DailyFoodLogDashboardState extends State<DailyFoodLogDashboard> {
  double dailyCalorieGoal = 2500.0;

  List<LoggedMealRecord> todaysLogs =[
    LoggedMealRecord(
      id: 1,
      food: FoodDatabaseItem(name: 'Oatmeal & Berries', calories: 320, protein: 10, carbs: 55, fat: 6, servingSize: '1 Bowl'),
      category: MealCategory.breakfast,
      time: '08:30 AM',
    ),
    LoggedMealRecord(
      id: 2,
      food: FoodDatabaseItem(name: 'Black Coffee', calories: 5, protein: 0, carbs: 1, fat: 0, servingSize: '1 Cup'),
      category: MealCategory.breakfast,
      time: '08:45 AM',
    ),
    LoggedMealRecord(
      id: 3,
      food: FoodDatabaseItem(name: 'Grilled Chicken Salad', calories: 450, protein: 42, carbs: 15, fat: 22, servingSize: '1 Plate'),
      category: MealCategory.lunch,
      time: '01:15 PM',
    ),
  ];

  Color getCategoryColor(MealCategory category) {
    switch (category) {
      case MealCategory.breakfast: return Colors.orangeAccent;
      case MealCategory.lunch: return Colors.teal;
      case MealCategory.dinner: return Colors.indigoAccent;
      case MealCategory.snack: return Colors.pinkAccent;
    }
  }

  IconData getCategoryIcon(MealCategory category) {
    switch (category) {
      case MealCategory.breakfast: return Icons.wb_sunny_rounded;
      case MealCategory.lunch: return Icons.restaurant_rounded;
      case MealCategory.dinner: return Icons.nights_stay_rounded;
      case MealCategory.snack: return Icons.apple_rounded;
    }
  }

  String getCategoryName(MealCategory category) {
    switch (category) {
      case MealCategory.breakfast: return "Breakfast";
      case MealCategory.lunch: return "Lunch";
      case MealCategory.dinner: return "Dinner";
      case MealCategory.snack: return "Snacks";
    }
  }

  double calculateConsumedCalories() {
    return todaysLogs.fold(0, (sum, log) => sum + log.food.calories);
  }

  double calculateCategoryCalories(MealCategory category) {
    return todaysLogs.where((log) => log.category == category).fold(0, (sum, log) => sum + log.food.calories);
  }

  Future<void> navigateToAddFood(MealCategory category) async {
    final selectedFood = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddFoodScreen(category: category)),
    );

    if (selectedFood != null && selectedFood is FoodDatabaseItem) {
      setState(() {
        todaysLogs.add(
          LoggedMealRecord(
            id: DateTime.now().millisecondsSinceEpoch,
            food: selectedFood,
            category: category,
            time: 'Just Now',
          ),
        );
      });

    }
  }

  @override
  Widget build(BuildContext context) {
    double consumedCals = calculateConsumedCalories();
    double remainingCals = dailyCalorieGoal - consumedCals;
    if (remainingCals < 0) remainingCals = 0;

    double progress = consumedCals / dailyCalorieGoal;
    if (progress > 1.0) progress = 1.0;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Daily Food Log',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions:[
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: const CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(
                'https://randomuser.me/api/portraits/men/11.jpg',
              ),
            ).animate().scale(duration: 400.ms, curve: Curves.easeOutBack),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            // Header Summary Card
            Container(
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children:[
                  SizedBox(
                    width: 100,
                    height: 100,
                    child: Stack(
                      alignment: Alignment.center,
                      children:[
                        SizedBox(
                          width: 100,
                          height: 100,
                          child: TweenAnimationBuilder<double>(
                            tween: Tween<double>(begin: 0, end: progress),
                            duration: const Duration(milliseconds: 1000),
                            curve: Curves.easeOutCubic,
                            builder: (context, value, child) {
                              return CircularProgressIndicator(
                                value: value,
                                strokeWidth: 10,
                                backgroundColor: Colors.grey.withValues(alpha: 0.15),
                                valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
                                strokeCap: StrokeCap.round,
                              );
                            },
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children:[
                            Text(
                              '${consumedCals.toInt()}',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const Text(
                              'Eaten',
                              style: TextStyle(fontSize: 12, color: Colors.black54),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:[
                        const Text(
                          '11 Mar 2026',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Calories Remaining',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${remainingCals.toInt()} kcal',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fade().scale(curve: Curves.easeOutBack, duration: 600.ms),
            const SizedBox(height: 7),

            const Text(
              'Meals',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms).slideX(begin: -0.1),
            const SizedBox(height: 8),

            // Generate Cards for Each Meal Type
            ...MealCategory.values.map((category) {
              int index = MealCategory.values.indexOf(category);
              List<LoggedMealRecord> categoryLogs = todaysLogs.where((log) => log.category == category).toList();
              double categoryTotalCals = calculateCategoryCalories(category);

              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow:[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children:[
                    // Meal Header
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: getCategoryColor(category).withValues(alpha: 0.05),
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children:[
                              Icon(getCategoryIcon(category), color: getCategoryColor(category), size: 24),
                              const SizedBox(width: 12),
                              Text(
                                getCategoryName(category),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            '${categoryTotalCals.toInt()} kcal',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: getCategoryColor(category),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Logged Items
                    if (categoryLogs.isEmpty)
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          'No food logged yet.',
                          style: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                        ),
                      )
                    else
                      ...categoryLogs.map((log) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children:[
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children:[
                                    Text(
                                      log.food.name,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${log.food.servingSize} • ${log.time}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey.shade500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '${log.food.calories.toInt()} kcal',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),

                    const Divider(height: 1, color: Color(0xFFEEEEEE)),

                    // Add Button
                    InkWell(
                      onTap: () => navigateToAddFood(category),
                      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        alignment: Alignment.center,
                        child: Text(
                          '+ Add ${getCategoryName(category)}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: getCategoryColor(category),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fade(delay: (300 + (index * 100)).ms).slideY(begin: 0.1);
            }),

            const SizedBox(height: 10),

            // Navigation to Trends
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const WeeklyFoodTrendsScreen()),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors:[Colors.deepPurpleAccent, Colors.purpleAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow:[
                    BoxShadow(
                      color: Colors.purpleAccent.withValues(alpha: 0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children:[
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(Icons.insights_rounded, color: Colors.white, size: 28),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const[
                          Text(
                            'Weekly Meal Trends',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Analyze your eating habits',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 16),
                  ],
                ),
              ),
            ).animate().fade(delay: 800.ms).slideY(begin: 0.1),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 2: ADD FOOD SCREEN (SEARCH & SELECT) ---

class AddFoodScreen extends StatefulWidget {
  final MealCategory category;

  const AddFoodScreen({super.key, required this.category});

  @override
  State<AddFoodScreen> createState() => AddFoodScreenState();
}

class AddFoodScreenState extends State<AddFoodScreen> {
  final TextEditingController searchController = TextEditingController();

  final List<FoodDatabaseItem> fullFoodDatabase =[
    FoodDatabaseItem(name: 'Scrambled Eggs', calories: 210, protein: 18, carbs: 2, fat: 15, servingSize: '3 Eggs'),
    FoodDatabaseItem(name: 'Whole Wheat Toast', calories: 140, protein: 6, carbs: 24, fat: 2, servingSize: '2 Slices'),
    FoodDatabaseItem(name: 'Avocado', calories: 240, protein: 3, carbs: 12, fat: 22, servingSize: '1 Medium'),
    FoodDatabaseItem(name: 'Grilled Salmon', calories: 400, protein: 45, carbs: 0, fat: 22, servingSize: '1 Fillet'),
    FoodDatabaseItem(name: 'Brown Rice', calories: 215, protein: 5, carbs: 45, fat: 1.5, servingSize: '1 Cup'),
    FoodDatabaseItem(name: 'Broccoli', calories: 55, protein: 4, carbs: 11, fat: 0.5, servingSize: '1 Cup'),
    FoodDatabaseItem(name: 'Greek Yogurt', calories: 100, protein: 18, carbs: 6, fat: 0, servingSize: '1 Container'),
    FoodDatabaseItem(name: 'Almonds', calories: 160, protein: 6, carbs: 6, fat: 14, servingSize: '1 Oz (23 Nuts)'),
    FoodDatabaseItem(name: 'Apple', calories: 95, protein: 0.5, carbs: 25, fat: 0.3, servingSize: '1 Medium'),
    FoodDatabaseItem(name: 'Steak & Sweet Potato', calories: 650, protein: 55, carbs: 40, fat: 30, servingSize: '1 Plate'),
    FoodDatabaseItem(name: 'Protein Shake', calories: 150, protein: 30, carbs: 5, fat: 2, servingSize: '1 Scoop in Water'),
  ];

  List<FoodDatabaseItem> filteredFoods =[];

  @override
  void initState() {
    super.initState();
    filteredFoods = fullFoodDatabase;
    searchController.addListener(() {
      filterFoods(searchController.text);
    });
  }

  void filterFoods(String query) {
    if (query.isEmpty) {
      setState(() {
        filteredFoods = fullFoodDatabase;
      });
    } else {
      setState(() {
        filteredFoods = fullFoodDatabase
            .where((food) => food.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      });
    }
  }

  Color getCategoryColor() {
    switch (widget.category) {
      case MealCategory.breakfast: return Colors.orangeAccent;
      case MealCategory.lunch: return Colors.teal;
      case MealCategory.dinner: return Colors.indigoAccent;
      case MealCategory.snack: return Colors.pinkAccent;
    }
  }

  String getCategoryName() {
    switch (widget.category) {
      case MealCategory.breakfast: return "Breakfast";
      case MealCategory.lunch: return "Lunch";
      case MealCategory.dinner: return "Dinner";
      case MealCategory.snack: return "Snack";
    }
  }

  void selectFood(FoodDatabaseItem food) {
    Navigator.pop(context, food);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(
        backgroundColor: getCategoryColor(),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          'Add to ${getCategoryName()}',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children:[
          // Search Bar Area
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: getCategoryColor(),
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
              boxShadow:[
                BoxShadow(
                  color: getCategoryColor().withValues(alpha: 0.4),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: 'Search for food...',
                hintStyle: TextStyle(color: Colors.grey.shade400),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ).animate().slideY(begin: -1.0, duration: 400.ms, curve: Curves.easeOut),

          Expanded(
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(20),
              itemCount: filteredFoods.length,
              itemBuilder: (context, index) {
                final food = filteredFoods[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow:[
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    title: Text(
                      food.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Row(
                        children:[
                          _buildMacroPill('${food.protein.toInt()}g P', Colors.blue),
                          const SizedBox(width: 8),
                          _buildMacroPill('${food.carbs.toInt()}g C', Colors.green),
                          const SizedBox(width: 8),
                          _buildMacroPill('${food.fat.toInt()}g F', Colors.orange),
                        ],
                      ),
                    ),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children:[
                        Text(
                          '${food.calories.toInt()} kcal',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: getCategoryColor(),
                          ),
                        ),
                        Text(
                          food.servingSize,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                    onTap: () => selectFood(food),
                  ),
                ).animate().fade(delay: (index * 50).ms).slideX(begin: 0.1);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMacroPill(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}

// --- SCREEN 3: WEEKLY MEAL TRENDS ---

class WeeklyFoodTrendsScreen extends StatefulWidget {
  const WeeklyFoodTrendsScreen({super.key});

  @override
  State<WeeklyFoodTrendsScreen> createState() => WeeklyFoodTrendsScreenState();
}

class WeeklyFoodTrendsScreenState extends State<WeeklyFoodTrendsScreen> {
  final List<WeeklyMealTrend> weeklyData =[
    WeeklyMealTrend(id: 0, dayName: 'Mon', breakfastCals: 400, lunchCals: 700, dinnerCals: 800, snackCals: 300),
    WeeklyMealTrend(id: 1, dayName: 'Tue', breakfastCals: 350, lunchCals: 650, dinnerCals: 900, snackCals: 250),
    WeeklyMealTrend(id: 2, dayName: 'Wed', breakfastCals: 450, lunchCals: 800, dinnerCals: 750, snackCals: 400),
    WeeklyMealTrend(id: 3, dayName: 'Thu', breakfastCals: 300, lunchCals: 600, dinnerCals: 850, snackCals: 200),
    WeeklyMealTrend(id: 4, dayName: 'Fri', breakfastCals: 500, lunchCals: 850, dinnerCals: 950, snackCals: 500),
    WeeklyMealTrend(id: 5, dayName: 'Sat', breakfastCals: 600, lunchCals: 900, dinnerCals: 1100, snackCals: 450),
    WeeklyMealTrend(id: 6, dayName: 'Sun', breakfastCals: 550, lunchCals: 750, dinnerCals: 850, snackCals: 350),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Weekly Trends',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            // Stacked Bar Chart Card
            Container(
              height: 420,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                  const Text(
                    'Calorie Distribution',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 16,
                    runSpacing: 8,
                    children:[
                      _buildLegend('Breakfast', Colors.orangeAccent),
                      _buildLegend('Lunch', Colors.teal),
                      _buildLegend('Dinner', Colors.indigoAccent),
                      _buildLegend('Snacks', Colors.pinkAccent),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 3500,
                        barTouchData: BarTouchData(
                          enabled: true,
                          touchTooltipData: BarTouchTooltipData(
                            getTooltipItem: (group, groupIndex, rod, rodIndex) {
                              return BarTooltipItem(
                                'Total: ${rod.toY.toInt()} kcal',
                                const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                              );
                            },
                          ),
                        ),
                        titlesData: FlTitlesData(
                          show: true,
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (double value, TitleMeta meta) {
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    weeklyData[value.toInt()].dayName,
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                );
                              },
                              reservedSize: 30,
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 35,
                              interval: 1000,
                              getTitlesWidget: (value, meta) {
                                if (value == 0) return const Text('');
                                return Text(
                                  '${(value / 1000).toInt()}k',
                                  style: TextStyle(
                                    color: Colors.grey.shade500,
                                    fontSize: 12,
                                  ),
                                );
                              },
                            ),
                          ),
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        ),
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: false,
                          horizontalInterval: 1000,
                          getDrawingHorizontalLine: (value) => FlLine(
                            color: Colors.grey.withValues(alpha: 0.1),
                            strokeWidth: 1,
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        barGroups: weeklyData.map((data) {
                          double y1 = data.breakfastCals;
                          double y2 = y1 + data.lunchCals;
                          double y3 = y2 + data.dinnerCals;
                          double y4 = y3 + data.snackCals;

                          return BarChartGroupData(
                            x: data.id,
                            barRods:[
                              BarChartRodData(
                                toY: y4,
                                width: 20,
                                borderRadius: BorderRadius.circular(6),
                                rodStackItems:[
                                  BarChartRodStackItem(0, y1, Colors.orangeAccent),
                                  BarChartRodStackItem(y1, y2, Colors.teal),
                                  BarChartRodStackItem(y2, y3, Colors.indigoAccent),
                                  BarChartRodStackItem(y3, y4, Colors.pinkAccent),
                                ],
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fade().scale(duration: 500.ms, curve: Curves.easeOut),
            const SizedBox(height: 30),

            const Text(
              'Insights',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms).slideX(begin: -0.1),
            const SizedBox(height: 16),

            // Advice Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.teal.withValues(alpha: 0.3)),
                boxShadow:[
                  BoxShadow(
                    color: Colors.teal.withValues(alpha: 0.05),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children:[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.teal.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.lightbulb_rounded, color: Colors.teal, size: 32),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:[
                        const Text(
                          'Heavy Dinners',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'You consume most of your calories at dinner. Try eating a larger lunch to sustain energy throughout the day!',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade600,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fade(delay: 300.ms).slideY(begin: 0.1),
          ],
        ),
      ),
    );
  }

  Widget _buildLegend(String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children:[
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}