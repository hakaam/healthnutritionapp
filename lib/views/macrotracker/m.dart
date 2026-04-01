import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS & DATA MODELS ---

enum MacroType { protein, carbs, fat }

enum MealTime { breakfast, lunch, dinner, snack }

class MacroFoodItem {
  final int id;
  final String name;
  final double protein;
  final double carbs;
  final double fat;
  final MealTime mealTime;

  MacroFoodItem({
    required this.id,
    required this.name,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.mealTime,
  });

  double get totalCalories => (protein * 4) + (carbs * 4) + (fat * 9);
}

class WeeklyMacroRecord {
  final int id;
  final String dayName;
  final double proteinGrams;
  final double carbsGrams;
  final double fatGrams;

  WeeklyMacroRecord({
    required this.id,
    required this.dayName,
    required this.proteinGrams,
    required this.carbsGrams,
    required this.fatGrams,
  });
}

// --- MAIN MACRO DASHBOARD ---

class MacroTrackerDashboard extends StatefulWidget {
  const MacroTrackerDashboard({super.key});

  @override
  State<MacroTrackerDashboard> createState() => MacroTrackerDashboardState();
}

class MacroTrackerDashboardState extends State<MacroTrackerDashboard> {
  // Goals
  double proteinGoal = 160.0;
  double carbsGoal = 250.0;
  double fatGoal = 70.0;

  // Current Intake
  double currentProtein = 85.0;
  double currentCarbs = 140.0;
  double currentFat = 35.0;

  void quickAddMacros() {
    setState(() {
      currentProtein += 25.0;
      currentCarbs += 30.0;
      currentFat += 10.0;

      if (currentProtein > proteinGoal * 1.5) currentProtein = proteinGoal * 1.5;
      if (currentCarbs > carbsGoal * 1.5) currentCarbs = carbsGoal * 1.5;
      if (currentFat > fatGoal * 1.5) currentFat = fatGoal * 1.5;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Quick Macros Added!'),
        backgroundColor: Colors.indigoAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double totalGoalCalories = (proteinGoal * 4) + (carbsGoal * 4) + (fatGoal * 9);
    double currentTotalCalories = (currentProtein * 4) + (currentCarbs * 4) + (currentFat * 9);

    double calorieProgress = currentTotalCalories / totalGoalCalories;
    if (calorieProgress > 1.0) calorieProgress = 1.0;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Macro Tracker',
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
            const Text(
              'Daily Intake',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ).animate().fade().slideY(begin: -0.2),
            const SizedBox(height: 10),

            // Top Summary Card
            Container(
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow:[
                  BoxShadow(
                    color: Colors.indigo.withValues(alpha: 0.08),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children:[
                  Row(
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
                                tween: Tween<double>(begin: 0, end: calorieProgress),
                                duration: const Duration(milliseconds: 1000),
                                curve: Curves.easeOutCubic,
                                builder: (context, value, child) {
                                  return CircularProgressIndicator(
                                    value: value,
                                    strokeWidth: 10,
                                    backgroundColor: Colors.grey.withValues(alpha: 0.15),
                                    valueColor: const AlwaysStoppedAnimation<Color>(
                                      Colors.indigoAccent,
                                    ),
                                    strokeCap: StrokeCap.round,
                                  );
                                },
                              ),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children:[
                                Text(
                                  '${currentTotalCalories.toInt()}',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                const Text(
                                  'kcal',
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
                              'Calories Derived',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Goal: ${totalGoalCalories.toInt()} kcal',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.indigoAccent.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                'Remaining: ${(totalGoalCalories - currentTotalCalories).toInt() > 0 ? (totalGoalCalories - currentTotalCalories).toInt() : 0} kcal',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.indigoAccent,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Divider(color: Color(0xFFEEEEEE), thickness: 1),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children:[
                      MacroCircularStat(name: 'Protein', current: currentProtein, goal: proteinGoal, color: Colors.blueAccent),
                      MacroCircularStat(name: 'Carbs', current: currentCarbs, goal: carbsGoal, color: Colors.teal),
                      MacroCircularStat(name: 'Fat', current: currentFat, goal: fatGoal, color: Colors.orangeAccent),
                    ],
                  ),
                ],
              ),
            ).animate().fade().scale(curve: Curves.easeOutBack, duration: 600.ms),
            const SizedBox(height: 12),

            Center(
              child: ElevatedButton.icon(
                onPressed: quickAddMacros,
                icon: const Icon(Icons.flash_on_rounded, color: Colors.white),
                label: const Text('Quick Add Macros', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigoAccent,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  elevation: 5,
                  shadowColor: Colors.indigoAccent.withValues(alpha: 0.4),
                ),
              ).animate().fade(delay: 200.ms).slideY(begin: 0.2),
            ),
            const SizedBox(height: 6),

            // Navigation Cards
            const Text(
              'Manage & Analyze',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 300.ms).slideX(begin: -0.1),
            const SizedBox(height: 8),

            MacroNavigationCard(
              title: 'Log Food / Macro Entry',
              subtitle: 'Manually add your food macros',
              icon: Icons.add_circle_rounded,
              iconColor: Colors.blueAccent,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LogMacroScreen()),
                );
              },
            ).animate().fade(delay: 400.ms).slideY(begin: 0.1),
            const SizedBox(height: 12),

            MacroNavigationCard(
              title: 'Weekly Macro Trends',
              subtitle: 'Check your macro split history',
              icon: Icons.bar_chart_rounded,
              iconColor: Colors.teal,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WeeklyMacroScreen()),
                );
              },
            ).animate().fade(delay: 500.ms).slideY(begin: 0.1),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class MacroCircularStat extends StatelessWidget {
  final String name;
  final double current;
  final double goal;
  final Color color;

  const MacroCircularStat({
    super.key,
    required this.name,
    required this.current,
    required this.goal,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    double progress = current / goal;
    if (progress > 1.0) progress = 1.0;

    return Column(
      children:[
        SizedBox(
          width: 60,
          height: 60,
          child: Stack(
            alignment: Alignment.center,
            children:[
              SizedBox(
                width: 60,
                height: 60,
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: progress),
                  duration: const Duration(milliseconds: 1200),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, child) {
                    return CircularProgressIndicator(
                      value: value,
                      strokeWidth: 6,
                      backgroundColor: Colors.grey.withValues(alpha: 0.15),
                      valueColor: AlwaysStoppedAnimation<Color>(color),
                      strokeCap: StrokeCap.round,
                    );
                  },
                ),
              ),
              Text(
                '${current.toInt()}g',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        Text(
          'Goal: ${goal.toInt()}g',
          style: TextStyle(
            fontSize: 11,
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}

class MacroNavigationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const MacroNavigationCard({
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
          boxShadow:[
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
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
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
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
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey, size: 16),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 2: LOG MACRO ENTRY ---

class LogMacroScreen extends StatefulWidget {
  const LogMacroScreen({super.key});

  @override
  State<LogMacroScreen> createState() => LogMacroScreenState();
}

class LogMacroScreenState extends State<LogMacroScreen> {
  double inputProtein = 25.0;
  double inputCarbs = 40.0;
  double inputFat = 15.0;

  final List<MacroFoodItem> loggedFoods =[
    MacroFoodItem(id: 1, name: 'Greek Yogurt & Honey', protein: 15, carbs: 20, fat: 5, mealTime: MealTime.breakfast),
    MacroFoodItem(id: 2, name: 'Chicken Breast & Rice', protein: 45, carbs: 55, fat: 8, mealTime: MealTime.lunch),
    MacroFoodItem(id: 3, name: 'Almonds (Handful)', protein: 6, carbs: 6, fat: 14, mealTime: MealTime.snack),
  ];

  void saveEntry() {
    setState(() {
      loggedFoods.insert(0, MacroFoodItem(
        id: DateTime.now().millisecondsSinceEpoch,
        name: 'Custom Entry',
        protein: inputProtein,
        carbs: inputCarbs,
        fat: inputFat,
        mealTime: MealTime.snack,
      ));
      // Reset sliders
      inputProtein = 0;
      inputCarbs = 0;
      inputFat = 0;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Custom Macro Entry Added!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    double currentCaloriePreview = (inputProtein * 4) + (inputCarbs * 4) + (inputFat * 9);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Log Macros',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            // Input Sliders Card
            Container(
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
                children:[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:[
                      const Text(
                        'Custom Entry',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.deepPurpleAccent.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${currentCaloriePreview.toInt()} kcal',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurpleAccent,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  _buildSliderInput('Protein (g)', inputProtein, 100, Colors.blueAccent, (val) {
                    setState(() => inputProtein = val);
                  }),
                  _buildSliderInput('Carbs (g)', inputCarbs, 150, Colors.teal, (val) {
                    setState(() => inputCarbs = val);
                  }),
                  _buildSliderInput('Fat (g)', inputFat, 80, Colors.orangeAccent, (val) {
                    setState(() => inputFat = val);
                  }),

                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: saveEntry,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurpleAccent,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: const Text('Save Entry', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ).animate().fade().slideY(begin: 0.1),
            const SizedBox(height: 30),

            const Text(
              'Today\'s Logs',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms).slideX(begin: -0.1),
            const SizedBox(height: 16),

            // Logged Items
            ...List.generate(loggedFoods.length, (index) {
              final food = loggedFoods[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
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
                child: Column(
                  children:[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children:[
                        Text(
                          food.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        Text(
                          '${food.totalCalories.toInt()} kcal',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurpleAccent,
                          ),
                        ),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Divider(color: Color(0xFFEEEEEE), height: 1),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children:[
                        _buildSmallMacro('Protein', food.protein, Colors.blueAccent),
                        _buildSmallMacro('Carbs', food.carbs, Colors.teal),
                        _buildSmallMacro('Fat', food.fat, Colors.orangeAccent),
                      ],
                    ),
                  ],
                ),
              ).animate().fade(delay: (300 + (index * 100)).ms).slideX(begin: 0.1);
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildSliderInput(String label, double value, double max, Color color, ValueChanged<double> onChanged) {
    return Column(
      children:[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children:[
            Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
            Text('${value.toInt()}g', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
        Slider(
          value: value,
          min: 0,
          max: max,
          activeColor: color,
          inactiveColor: color.withValues(alpha: 0.1),
          onChanged: onChanged,
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildSmallMacro(String name, double value, Color color) {
    return Row(
      children:[
        Icon(Icons.circle, color: color, size: 10),
        const SizedBox(width: 6),
        Text(
          '${value.toInt()}g $name',
          style: TextStyle(
            fontSize: 13,
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// --- SCREEN 3: WEEKLY MACRO TRENDS ---

class WeeklyMacroScreen extends StatefulWidget {
  const WeeklyMacroScreen({super.key});

  @override
  State<WeeklyMacroScreen> createState() => WeeklyMacroScreenState();
}

class WeeklyMacroScreenState extends State<WeeklyMacroScreen> {
  final List<WeeklyMacroRecord> weeklyData =[
    WeeklyMacroRecord(id: 0, dayName: 'Mon', proteinGrams: 150, carbsGrams: 200, fatGrams: 65),
    WeeklyMacroRecord(id: 1, dayName: 'Tue', proteinGrams: 160, carbsGrams: 220, fatGrams: 70),
    WeeklyMacroRecord(id: 2, dayName: 'Wed', proteinGrams: 140, carbsGrams: 180, fatGrams: 60),
    WeeklyMacroRecord(id: 3, dayName: 'Thu', proteinGrams: 155, carbsGrams: 250, fatGrams: 80),
    WeeklyMacroRecord(id: 4, dayName: 'Fri', proteinGrams: 170, carbsGrams: 210, fatGrams: 65),
    WeeklyMacroRecord(id: 5, dayName: 'Sat', proteinGrams: 180, carbsGrams: 300, fatGrams: 85),
    WeeklyMacroRecord(id: 6, dayName: 'Sun', proteinGrams: 165, carbsGrams: 240, fatGrams: 75),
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
              height: 400,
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
                    'Macro Distribution (Grams)',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children:[
                      _buildChartLegend('Protein', Colors.blueAccent),
                      _buildChartLegend('Carbs', Colors.teal),
                      _buildChartLegend('Fat', Colors.orangeAccent),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 600,
                        barTouchData: BarTouchData(
                          enabled: true,
                          touchTooltipData: BarTouchTooltipData(
                            getTooltipItem: (group, groupIndex, rod, rodIndex) {
                              return BarTooltipItem(
                                'Total: ${rod.toY.toInt()}g',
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
                              interval: 200,
                              getTitlesWidget: (value, meta) {
                                if(value == 0) return const Text('');
                                return Text(
                                  '${value.toInt()}g',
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
                          horizontalInterval: 200,
                          getDrawingHorizontalLine: (value) => FlLine(
                            color: Colors.grey.withValues(alpha: 0.1),
                            strokeWidth: 1,
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        barGroups: weeklyData.map((data) {
                          return BarChartGroupData(
                            x: data.id,
                            barRods:[
                              BarChartRodData(
                                toY: data.proteinGrams + data.carbsGrams + data.fatGrams,
                                width: 20,
                                borderRadius: BorderRadius.circular(6),
                                rodStackItems:[
                                  BarChartRodStackItem(0, data.proteinGrams, Colors.blueAccent),
                                  BarChartRodStackItem(data.proteinGrams, data.proteinGrams + data.carbsGrams, Colors.teal),
                                  BarChartRodStackItem(data.proteinGrams + data.carbsGrams, data.proteinGrams + data.carbsGrams + data.fatGrams, Colors.orangeAccent),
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
              'Weekly Summary',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms).slideX(begin: -0.1),
            const SizedBox(height: 16),

            // Info Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.indigoAccent,
                borderRadius: BorderRadius.circular(20),
                boxShadow:[
                  BoxShadow(
                    color: Colors.indigoAccent.withValues(alpha: 0.3),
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
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.fitness_center_rounded, color: Colors.white, size: 32),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const[
                        Text(
                          'Great Job!',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'You hit your protein goal on 5 out of 7 days this week. Keep maintaining muscle mass!',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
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

  Widget _buildChartLegend(String label, Color color) {
    return Row(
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
            fontSize: 13,
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}