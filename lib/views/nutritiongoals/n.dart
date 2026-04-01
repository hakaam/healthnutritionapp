import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS & DATA MODELS ---

enum MealType { breakfast, lunch, dinner, snack }

class MacroData {
  final String name;
  double currentAmount;
  final double goalAmount;
  final String unit;
  final Color color;
  final IconData icon;

  MacroData({
    required this.name,
    required this.currentAmount,
    required this.goalAmount,
    required this.unit,
    required this.color,
    required this.icon,
  });
}

class MealLogData {
  final int id;
  final String foodName;
  final double calories;
  final double protein;
  final double carbs;
  final double fats;
  final MealType mealType;
  final String time;

  MealLogData({
    required this.id,
    required this.foodName,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.mealType,
    required this.time,
  });
}

class WeeklyNutritionLog {
  final int id;
  final String dayName;
  final double caloriesEaten;
  final double calorieGoal;

  WeeklyNutritionLog({
    required this.id,
    required this.dayName,
    required this.caloriesEaten,
    required this.calorieGoal,
  });
}

// --- MAIN NUTRITION DASHBOARD ---

class NutritionGoalsDashboard extends StatefulWidget {
  const NutritionGoalsDashboard({super.key});

  @override
  State<NutritionGoalsDashboard> createState() =>
      NutritionGoalsDashboardState();
}

class NutritionGoalsDashboardState extends State<NutritionGoalsDashboard> {
  double currentCalories = 1250;
  double calorieGoal = 2500;

  late MacroData proteinData;
  late MacroData carbsData;
  late MacroData fatsData;

  @override
  void initState() {
    super.initState();
    proteinData = MacroData(
      name: 'Protein',
      currentAmount: 65,
      goalAmount: 150,
      unit: 'g',
      color: Colors.blueAccent,
      icon: Icons.fitness_center_rounded,
    );
    carbsData = MacroData(
      name: 'Carbs',
      currentAmount: 120,
      goalAmount: 300,
      unit: 'g',
      color: Colors.green,
      icon: Icons.grass_rounded,
    );
    fatsData = MacroData(
      name: 'Fats',
      currentAmount: 40,
      goalAmount: 70,
      unit: 'g',
      color: Colors.amber,
      icon: Icons.water_drop_rounded,
    );
  }

  void addQuickMeal() {
    setState(() {
      currentCalories += 350;
      proteinData.currentAmount += 20;
      carbsData.currentAmount += 40;
      fatsData.currentAmount += 10;

      if (currentCalories > calorieGoal * 1.5) {
        currentCalories = calorieGoal * 1.5;
      }

      if (proteinData.currentAmount > proteinData.goalAmount * 1.5) {
        proteinData.currentAmount = proteinData.goalAmount * 1.5;
      }

      if (carbsData.currentAmount > carbsData.goalAmount * 1.5) {
        carbsData.currentAmount = carbsData.goalAmount * 1.5;
      }

      if (fatsData.currentAmount > fatsData.goalAmount * 1.5) {
        fatsData.currentAmount = fatsData.goalAmount * 1.5;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double calorieProgress = currentCalories / calorieGoal;
    if (calorieProgress > 1.0) calorieProgress = 1.0;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Nutrition Goals',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: [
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
          children: [
            const Text(
              'Today\'s Overview',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ).animate().fade().slideY(begin: -0.2),
            const SizedBox(height: 8),

            // Main Calorie Ring Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepOrangeAccent.withValues(alpha: 0.1),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 120,
                          height: 120,
                          child: TweenAnimationBuilder<double>(
                            tween: Tween<double>(
                              begin: 0,
                              end: calorieProgress,
                            ),
                            duration: const Duration(milliseconds: 1000),
                            curve: Curves.easeOutCubic,
                            builder: (context, value, child) {
                              return CircularProgressIndicator(
                                value: value,
                                strokeWidth: 12,
                                backgroundColor: Colors.grey.withValues(
                                  alpha: 0.15,
                                ),
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  Colors.deepOrangeAccent,
                                ),
                                strokeCap: StrokeCap.round,
                              );
                            },
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.local_fire_department_rounded,
                              color: Colors.deepOrangeAccent,
                              size: 28,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${currentCalories.toInt()}',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const Text(
                              'kcal',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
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
                      children: [
                        const Text(
                          'Calorie Goal',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${calorieGoal.toInt()} kcal',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Remaining: ${(calorieGoal - currentCalories).toInt() > 0 ? (calorieGoal - currentCalories).toInt() : 0} kcal',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrangeAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fade().scale(
              curve: Curves.easeOutBack,
              duration: 600.ms,
            ),
            const SizedBox(height: 8),

            // Macros Grid
            const Text(
              'Macronutrients',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms).slideX(begin: -0.1),
            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: MacroWidgetCard(macro: proteinData, delay: 300),
                ),
                const SizedBox(width: 12),
                Expanded(child: MacroWidgetCard(macro: carbsData, delay: 400)),
                const SizedBox(width: 12),
                Expanded(child: MacroWidgetCard(macro: fatsData, delay: 500)),
              ],
            ),
            const SizedBox(height: 11),

            // Add Quick Meal Button
            Center(
              child: ElevatedButton.icon(
                onPressed: addQuickMeal,
                icon: const Icon(Icons.add_circle_outline, color: Colors.white),
                label: const Text(
                  'Add Quick Meal',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrangeAccent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 5,
                  shadowColor: Colors.deepOrangeAccent.withValues(alpha: 0.4),
                ),
              ).animate().fade(delay: 600.ms).slideY(begin: 0.2),
            ),
            const SizedBox(height: 8),

            // Navigation
            const Text(
              'Details & Reports',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 700.ms).slideX(begin: -0.1),
            const SizedBox(height: 8),

            NutritionNavigationCard(
              title: 'Detailed Meal Log',
              subtitle: 'View everything you ate today',
              icon: Icons.restaurant_menu_rounded,
              iconColor: Colors.teal,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MealLogScreen()),
                );
              },
            ).animate().fade(delay: 800.ms).slideY(begin: 0.1),
            const SizedBox(height: 12),

            NutritionNavigationCard(
              title: 'Weekly Nutrition Trends',
              subtitle: 'Check your calorie & macro habits',
              icon: Icons.pie_chart_rounded,
              iconColor: Colors.indigoAccent,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const NutritionTrendsScreen(),
                  ),
                );
              },
            ).animate().fade(delay: 900.ms).slideY(begin: 0.1),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class MacroWidgetCard extends StatelessWidget {
  final MacroData macro;
  final int delay;

  const MacroWidgetCard({super.key, required this.macro, required this.delay});

  @override
  Widget build(BuildContext context) {
    double progress = macro.currentAmount / macro.goalAmount;
    if (progress > 1.0) progress = 1.0;

    return Container(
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                Icon(macro.icon, color: macro.color, size: 20),
                const SizedBox(width: 6),
                Text(
                  macro.name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '${macro.currentAmount.toInt()}${macro.unit}',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: macro.color,
            ),
          ),
          Text(
            '/ ${macro.goalAmount.toInt()}${macro.unit}',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: progress),
            duration: const Duration(milliseconds: 1000),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) {
              return LinearProgressIndicator(
                value: value,
                backgroundColor: Colors.grey.withValues(alpha: 0.15),
                valueColor: AlwaysStoppedAnimation<Color>(macro.color),
                borderRadius: BorderRadius.circular(10),
                minHeight: 6,
              );
            },
          ),
        ],
      ),
    ).animate().fade(delay: delay.ms).slideY(begin: 0.1);
  }
}

class NutritionNavigationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const NutritionNavigationCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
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
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(icon, color: iconColor, size: 28),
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
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.grey,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 2: DAILY MEAL LOG ---

class MealLogScreen extends StatefulWidget {
  const MealLogScreen({super.key});

  @override
  State<MealLogScreen> createState() => MealLogScreenState();
}

class MealLogScreenState extends State<MealLogScreen> {
  final List<MealLogData> dailyLogs = [
    MealLogData(
      id: 1,
      foodName: 'Oatmeal & Berries',
      calories: 350,
      protein: 12,
      carbs: 55,
      fats: 8,
      mealType: MealType.breakfast,
      time: '08:00 AM',
    ),
    MealLogData(
      id: 2,
      foodName: 'Grilled Chicken Salad',
      calories: 450,
      protein: 40,
      carbs: 15,
      fats: 22,
      mealType: MealType.lunch,
      time: '01:30 PM',
    ),
    MealLogData(
      id: 3,
      foodName: 'Protein Shake',
      calories: 200,
      protein: 25,
      carbs: 10,
      fats: 4,
      mealType: MealType.snack,
      time: '04:00 PM',
    ),
    MealLogData(
      id: 4,
      foodName: 'Salmon & Asparagus',
      calories: 500,
      protein: 35,
      carbs: 12,
      fats: 28,
      mealType: MealType.dinner,
      time: '08:00 PM',
    ),
  ];

  Color getMealColor(MealType type) {
    switch (type) {
      case MealType.breakfast:
        return Colors.orangeAccent;
      case MealType.lunch:
        return Colors.teal;
      case MealType.dinner:
        return Colors.indigoAccent;
      case MealType.snack:
        return Colors.pinkAccent;
    }
  }

  String getMealName(MealType type) {
    switch (type) {
      case MealType.breakfast:
        return "Breakfast";
      case MealType.lunch:
        return "Lunch";
      case MealType.dinner:
        return "Dinner";
      case MealType.snack:
        return "Snack";
    }
  }

  IconData getMealIcon(MealType type) {
    switch (type) {
      case MealType.breakfast:
        return Icons.wb_sunny_rounded;
      case MealType.lunch:
        return Icons.restaurant_rounded;
      case MealType.dinner:
        return Icons.nights_stay_rounded;
      case MealType.snack:
        return Icons.apple_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Detailed Meal Log',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(14),
        itemCount: dailyLogs.length,
        itemBuilder: (context, index) {
          final log = dailyLogs[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.all(12),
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
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: getMealColor(
                              log.mealType,
                            ).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            getMealIcon(log.mealType),
                            color: getMealColor(log.mealType),
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              getMealName(log.mealType),
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: getMealColor(log.mealType),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              log.foodName,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '${log.calories.toInt()}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrangeAccent,
                          ),
                        ),
                        Text(
                          'kcal',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Divider(
                    color: Color(0xFFEEEEEE),
                    thickness: 1,
                    height: 1,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildMacroStat(
                      'Protein',
                      '${log.protein.toInt()}g',
                      Colors.blueAccent,
                    ),
                    _buildMacroStat(
                      'Carbs',
                      '${log.carbs.toInt()}g',
                      Colors.green,
                    ),
                    _buildMacroStat(
                      'Fats',
                      '${log.fats.toInt()}g',
                      Colors.amber,
                    ),
                  ],
                ),
              ],
            ),
          ).animate().fade(delay: (index * 100).ms).slideY(begin: 0.1);
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Custom Meal Search Clicked!')),
          );
        },
        backgroundColor: Colors.deepOrangeAccent,
        icon: const Icon(Icons.search_rounded, color: Colors.white),
        label: const Text(
          'Add Food',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ).animate().scale(delay: 500.ms),
    );
  }

  Widget _buildMacroStat(String name, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          name,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// --- SCREEN 3: WEEKLY NUTRITION TRENDS ---

class NutritionTrendsScreen extends StatefulWidget {
  const NutritionTrendsScreen({super.key});

  @override
  State<NutritionTrendsScreen> createState() => NutritionTrendsScreenState();
}

class NutritionTrendsScreenState extends State<NutritionTrendsScreen> {
  final List<WeeklyNutritionLog> weeklyLogs = [
    WeeklyNutritionLog(
      id: 0,
      dayName: 'Mon',
      caloriesEaten: 2400,
      calorieGoal: 2500,
    ),
    WeeklyNutritionLog(
      id: 1,
      dayName: 'Tue',
      caloriesEaten: 2650,
      calorieGoal: 2500,
    ),
    WeeklyNutritionLog(
      id: 2,
      dayName: 'Wed',
      caloriesEaten: 2200,
      calorieGoal: 2500,
    ),
    WeeklyNutritionLog(
      id: 3,
      dayName: 'Thu',
      caloriesEaten: 2500,
      calorieGoal: 2500,
    ),
    WeeklyNutritionLog(
      id: 4,
      dayName: 'Fri',
      caloriesEaten: 2900,
      calorieGoal: 2500,
    ),
    WeeklyNutritionLog(
      id: 5,
      dayName: 'Sat',
      caloriesEaten: 3100,
      calorieGoal: 2500,
    ),
    WeeklyNutritionLog(
      id: 6,
      dayName: 'Sun',
      caloriesEaten: 2450,
      calorieGoal: 2500,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    double totalCals = weeklyLogs.fold(
      0,
      (sum, item) => sum + item.caloriesEaten,
    );
    double avgCals = totalCals / weeklyLogs.length;
    int goalMetDays = weeklyLogs
        .where(
          (item) =>
              item.caloriesEaten <= item.calorieGoal + 100 &&
              item.caloriesEaten >= item.calorieGoal - 300,
        )
        .length;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Weekly Trends',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Weekly Calorie Bar Chart
            Container(
              height: 350,
              padding: const EdgeInsets.all(20),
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Calorie Intake',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.deepOrangeAccent.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Goal: 2500 kcal',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrangeAccent,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 4000,
                        barTouchData: BarTouchData(
                          enabled: true,
                          touchTooltipData: BarTouchTooltipData(
                            getTooltipItem: (group, groupIndex, rod, rodIndex) {
                              return BarTooltipItem(
                                '${rod.toY.toInt()} kcal',
                                const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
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
                                    weeklyLogs[value.toInt()].dayName,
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
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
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
                        extraLinesData: ExtraLinesData(
                          horizontalLines: [
                            HorizontalLine(
                              y: 2500, // Goal Line
                              color: Colors.deepOrangeAccent.withValues(
                                alpha: 0.6,
                              ),
                              strokeWidth: 2,
                              dashArray: [5, 5],
                            ),
                          ],
                        ),
                        barGroups: weeklyLogs.map((data) {
                          bool overGoal =
                              data.caloriesEaten > data.calorieGoal + 200;
                          return BarChartGroupData(
                            x: data.id,
                            barRods: [
                              BarChartRodData(
                                toY: data.caloriesEaten,
                                color: overGoal
                                    ? Colors.redAccent
                                    : Colors.deepOrangeAccent,
                                width: 16,
                                borderRadius: BorderRadius.circular(6),
                                backDrawRodData: BackgroundBarChartRodData(
                                  show: true,
                                  toY: 4000,
                                  color: Colors.grey.withValues(alpha: 0.05),
                                ),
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
            const SizedBox(height: 8),

            const Text(
              'Averages & Insights',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms).slideX(begin: -0.1),
            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.indigoAccent.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.analytics_rounded,
                            color: Colors.indigoAccent,
                            size: 24,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          avgCals.toInt().toString(),
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Avg. Daily kcal',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade500,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ).animate().fade(delay: 300.ms).slideY(begin: 0.1),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.teal.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.fact_check_rounded,
                            color: Colors.teal,
                            size: 24,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '$goalMetDays Days',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'On Target',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade500,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ).animate().fade(delay: 400.ms).slideY(begin: 0.1),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Weekly Macro Average Card
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepOrangeAccent, Colors.orangeAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orangeAccent.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Average Macros / Day',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildWhiteMacroStat('Protein', '140g'),
                      _buildWhiteMacroStat('Carbs', '280g'),
                      _buildWhiteMacroStat('Fats', '75g'),
                    ],
                  ),
                ],
              ),
            ).animate().fade(delay: 500.ms).slideY(begin: 0.1),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildWhiteMacroStat(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.white70,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
