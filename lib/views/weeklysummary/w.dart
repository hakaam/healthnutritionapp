import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS & DATA MODELS ---

enum SummaryTrend { up, down, neutral }

class DailySummaryData {
  final int id;
  final String dayName;
  final double caloriesConsumed;
  final double caloriesBurned;
  final int steps;
  final int activeMinutes;

  DailySummaryData({
    required this.id,
    required this.dayName,
    required this.caloriesConsumed,
    required this.caloriesBurned,
    required this.steps,
    required this.activeMinutes,
  });
}

class WeeklyMacroAverages {
  final double proteinGrams;
  final double carbsGrams;
  final double fatGrams;

  WeeklyMacroAverages({
    required this.proteinGrams,
    required this.carbsGrams,
    required this.fatGrams,
  });

  double get totalGrams => proteinGrams + carbsGrams + fatGrams;
  double get proteinPercent => (proteinGrams / totalGrams) * 100;
  double get carbsPercent => (carbsGrams / totalGrams) * 100;
  double get fatPercent => (fatGrams / totalGrams) * 100;
}

// --- MAIN WEEKLY SUMMARY DASHBOARD ---

class WeeklySummaryDashboard extends StatefulWidget {
  const WeeklySummaryDashboard({super.key});

  @override
  State<WeeklySummaryDashboard> createState() => WeeklySummaryDashboardState();
}

class WeeklySummaryDashboardState extends State<WeeklySummaryDashboard> {
  final List<DailySummaryData> weeklyData = [
    DailySummaryData(
      id: 0,
      dayName: 'Mon',
      caloriesConsumed: 2100,
      caloriesBurned: 2400,
      steps: 8500,
      activeMinutes: 45,
    ),
    DailySummaryData(
      id: 1,
      dayName: 'Tue',
      caloriesConsumed: 2300,
      caloriesBurned: 2600,
      steps: 10200,
      activeMinutes: 60,
    ),
    DailySummaryData(
      id: 2,
      dayName: 'Wed',
      caloriesConsumed: 2500,
      caloriesBurned: 2200,
      steps: 6400,
      activeMinutes: 30,
    ),
    DailySummaryData(
      id: 3,
      dayName: 'Thu',
      caloriesConsumed: 2200,
      caloriesBurned: 2500,
      steps: 9100,
      activeMinutes: 50,
    ),
    DailySummaryData(
      id: 4,
      dayName: 'Fri',
      caloriesConsumed: 2600,
      caloriesBurned: 2800,
      steps: 11500,
      activeMinutes: 75,
    ),
    DailySummaryData(
      id: 5,
      dayName: 'Sat',
      caloriesConsumed: 2900,
      caloriesBurned: 3100,
      steps: 14000,
      activeMinutes: 90,
    ),
    DailySummaryData(
      id: 6,
      dayName: 'Sun',
      caloriesConsumed: 2400,
      caloriesBurned: 2100,
      steps: 5200,
      activeMinutes: 20,
    ),
  ];

  final WeeklyMacroAverages weeklyMacros = WeeklyMacroAverages(
    proteinGrams: 145,
    carbsGrams: 220,
    fatGrams: 65,
  );

  @override
  Widget build(BuildContext context) {
    double avgConsumed =
        weeklyData.fold(0.0, (sum, item) => sum + item.caloriesConsumed) / 7;
    double avgBurned =
        weeklyData.fold(0.0, (sum, item) => sum + item.caloriesBurned) / 7;
    int avgSteps = (weeklyData.fold(0, (sum, item) => sum + item.steps) / 7)
        .toInt();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Weekly Summary',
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
              'March 2 - March 8, 2026',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ).animate().fade().slideY(begin: -0.2),
            const SizedBox(height: 11),

            // 1. WEEKLY CALORIES CARD (Double Bar Chart)
            Container(
              height: 380,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Calories Overview',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      buildChartLegend('Consumed', Colors.orangeAccent),
                      buildChartLegend('Burned', Colors.teal),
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
                              String label = rodIndex == 0
                                  ? 'Consumed'
                                  : 'Burned';
                              return BarTooltipItem(
                                '$label: ${rod.toY.toInt()} kcal',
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
                        barGroups: weeklyData.map((data) {
                          return BarChartGroupData(
                            x: data.id,
                            barsSpace: 4,
                            barRods: [
                              BarChartRodData(
                                toY: data.caloriesConsumed,
                                color: Colors.orangeAccent,
                                width: 10,
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(4),
                                ),
                              ),
                              BarChartRodData(
                                toY: data.caloriesBurned,
                                color: Colors.teal,
                                width: 10,
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(4),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          Text(
                            '${avgConsumed.toInt()} kcal',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.orangeAccent,
                            ),
                          ),
                          Text(
                            'Avg Consumed',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade500,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        width: 1,
                        height: 30,
                        color: Colors.grey.shade300,
                      ),
                      Column(
                        children: [
                          Text(
                            '${avgBurned.toInt()} kcal',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal,
                            ),
                          ),
                          Text(
                            'Avg Burned',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade500,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fade(delay: 100.ms).scale(curve: Curves.easeOut),
            const SizedBox(height: 10),

            // 2. WEEKLY NUTRITION CARD
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const WeeklyNutritionDetailScreen(),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.indigoAccent, Colors.deepPurpleAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.indigoAccent.withValues(alpha: 0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    SizedBox(
                      height: 80,
                      width: 80,
                      child: PieChart(
                        PieChartData(
                          sectionsSpace: 2,
                          centerSpaceRadius: 25,
                          sections: [
                            PieChartSectionData(
                              value: weeklyMacros.proteinPercent,
                              color: Colors.blueAccent,
                              radius: 12,
                              showTitle: false,
                            ),
                            PieChartSectionData(
                              value: weeklyMacros.carbsPercent,
                              color: Colors.greenAccent,
                              radius: 12,
                              showTitle: false,
                            ),
                            PieChartSectionData(
                              value: weeklyMacros.fatPercent,
                              color: Colors.amberAccent,
                              radius: 12,
                              showTitle: false,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Weekly Nutrition',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Tap to view your detailed macronutrient breakdown and daily vitamin intake.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white70,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ).animate().fade(delay: 200.ms).slideY(begin: 0.1),
            const SizedBox(height: 9),

            // 3. ACTIVITY SUMMARY CARD
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const WeeklyActivityDetailScreen(),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(12),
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
                      children: const [
                        Text(
                          'Activity Summary',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.grey,
                          size: 16,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        buildActivityMiniStat(
                          'Avg Steps',
                          '$avgSteps',
                          Icons.directions_walk_rounded,
                          Colors.orangeAccent,
                        ),
                        buildActivityMiniStat(
                          'Workouts',
                          '5',
                          Icons.fitness_center_rounded,
                          Colors.deepPurpleAccent,
                        ),
                        buildActivityMiniStat(
                          'Active Mins',
                          '370',
                          Icons.timer_rounded,
                          Colors.redAccent,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ).animate().fade(delay: 300.ms).slideY(begin: 0.1),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget buildChartLegend(String label, Color color) {
    return Row(
      children: [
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

  Widget buildActivityMiniStat(
    String label,
    String value,
    IconData icon,
    Color color,
  ) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 10),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade500,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// --- DETAILED SCREEN 1: WEEKLY NUTRITION ---

class WeeklyNutritionDetailScreen extends StatelessWidget {
  const WeeklyNutritionDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Nutrition Details',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Weekly Averages',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade().slideX(begin: -0.1),
            const SizedBox(height: 10),

            // Large Pie Chart
            Container(
              padding: const EdgeInsets.all(10),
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
                    height: 200,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 4,
                        centerSpaceRadius: 50,
                        sections: [
                          PieChartSectionData(
                            value: 33,
                            color: Colors.blueAccent,
                            title: '33%',
                            radius: 40,
                            titleStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          PieChartSectionData(
                            value: 52,
                            color: Colors.green,
                            title: '52%',
                            radius: 40,
                            titleStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          PieChartSectionData(
                            value: 15,
                            color: Colors.amber,
                            title: '15%',
                            radius: 40,
                            titleStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      buildMacroStat('Protein', '145g', Colors.blueAccent),
                      buildMacroStat('Carbs', '220g', Colors.green),
                      buildMacroStat('Fats', '65g', Colors.amber),
                    ],
                  ),
                ],
              ),
            ).animate().fade(delay: 100.ms).scale(curve: Curves.easeOutBack),
            const SizedBox(height: 7),

            const Text(
              'Micronutrients & Hydration',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms).slideX(begin: -0.1),
            const SizedBox(height: 9),

            // Micro goals
            Container(
              padding: const EdgeInsets.all(20),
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
                  buildProgressBar(
                    'Average Water Intake',
                    2.8,
                    3.0,
                    'Liters',
                    Colors.lightBlue,
                  ),
                  const SizedBox(height: 20),
                  buildProgressBar('Fiber Intake', 22, 25, 'g', Colors.brown),
                  const SizedBox(height: 20),
                  buildProgressBar(
                    'Sugar Intake',
                    40,
                    50,
                    'g (Limit)',
                    Colors.pinkAccent,
                    reverseLogic: true,
                  ),
                  buildProgressBar('Protein Intake', 65, 80, 'g', Colors.green),
                  const SizedBox(height: 20),

                  buildProgressBar(
                    'Sodium Intake',
                    1500,
                    2300,
                    'mg (Limit)',
                    Colors.orange,
                    reverseLogic: true,
                  ),
                  const SizedBox(height: 20),

                  buildProgressBar(
                    'Calorie Intake',
                    1800,
                    2200,
                    'kcal',
                    Colors.deepPurple,
                  ),
                ],
              ),
            ).animate().fade(delay: 300.ms).slideY(begin: 0.1),
          ],
        ),
      ),
    );
  }

  Widget buildMacroStat(String label, String value, Color color) {
    return Column(
      children: [
        Row(
          children: [
            Icon(Icons.circle, color: color, size: 12),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget buildProgressBar(
    String title,
    double current,
    double goal,
    String unit,
    Color color, {
    bool reverseLogic = false,
  }) {
    double progress = current / goal;
    if (progress > 1.0) progress = 1.0;

    // If reverse logic is true (like sugar limits), color changes if over limit
    Color activeColor = color;
    if (reverseLogic && current > goal) activeColor = Colors.redAccent;

    return Column(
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
                color: Colors.black87,
              ),
            ),
            Text(
              '${current.toStringAsFixed(1)} / ${goal.toInt()} $unit',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: activeColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.grey.withValues(alpha: 0.15),
          valueColor: AlwaysStoppedAnimation<Color>(activeColor),
          minHeight: 8,
          borderRadius: BorderRadius.circular(10),
        ),
      ],
    );
  }
}

// --- DETAILED SCREEN 2: WEEKLY ACTIVITY ---

class WeeklyActivityDetailScreen extends StatelessWidget {
  const WeeklyActivityDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy steps data
    final List<double> stepsData = [
      8500,
      10200,
      6400,
      9100,
      11500,
      14000,
      5200,
    ];
    final List<String> days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Activity Details',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Steps Line Chart Card
            Container(
              height: 320,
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
                  const Text(
                    'Steps Over Time',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: false,
                          getDrawingHorizontalLine: (value) => FlLine(
                            color: Colors.grey.withValues(alpha: 0.1),
                            strokeWidth: 1,
                          ),
                        ),
                        titlesData: FlTitlesData(
                          show: true,
                          rightTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: const AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 30,
                              interval: 1,
                              getTitlesWidget: (value, meta) {
                                if (value.toInt() >= 0 &&
                                    value.toInt() < days.length) {
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Text(
                                      days[value.toInt()],
                                      style: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  );
                                }
                                return const Text('');
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 40,
                              interval: 5000,
                              getTitlesWidget: (value, meta) {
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
                        ),
                        borderData: FlBorderData(show: false),
                        minX: 0,
                        maxX: 6,
                        minY: 0,
                        maxY: 16000,
                        lineBarsData: [
                          LineChartBarData(
                            spots: List.generate(
                              stepsData.length,
                              (index) =>
                                  FlSpot(index.toDouble(), stepsData[index]),
                            ),
                            isCurved: true,
                            color: Colors.orangeAccent,
                            barWidth: 4,
                            isStrokeCapRound: true,
                            dotData: const FlDotData(show: true),
                            belowBarData: BarAreaData(
                              show: true,
                              color: Colors.orangeAccent.withValues(alpha: 0.1),
                            ),
                          ),
                        ],
                        extraLinesData: ExtraLinesData(
                          horizontalLines: [
                            HorizontalLine(
                              y: 10000,
                              color: Colors.teal.withValues(alpha: 0.6),
                              strokeWidth: 2,
                              dashArray: [5, 5],
                              label: HorizontalLineLabel(
                                show: true,
                                labelResolver: (_) => 'Goal',
                                style: const TextStyle(
                                  color: Colors.teal,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10,
                                ),
                                alignment: Alignment.topRight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fade().scale(curve: Curves.easeOut),
            const SizedBox(height: 30),

            const Text(
              'Activity Breakdown',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms).slideX(begin: -0.1),
            const SizedBox(height: 16),

            // Metrics Grid
            Row(
              children: [
                Expanded(
                  child: buildActivityMetricCard(
                    'Total Distance',
                    '42 km',
                    Icons.map_rounded,
                    Colors.blueAccent,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildActivityMetricCard(
                    'Total Floors',
                    '64',
                    Icons.stairs_rounded,
                    Colors.deepPurpleAccent,
                  ),
                ),
              ],
            ).animate().fade(delay: 300.ms).slideY(begin: 0.1),

            const SizedBox(height: 16),

            // Highlight Box
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.teal,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.star_rounded,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Most Active Day',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Saturday! You logged 14,000 steps and 90 active minutes. Amazing effort!',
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
            ).animate().fade(delay: 400.ms).slideY(begin: 0.1),
          ],
        ),
      ),
    );
  }

  Widget buildActivityMetricCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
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
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
