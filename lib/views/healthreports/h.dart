import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS ---
enum ReportType { weekly, monthly }

enum MetricCategory { activity, nutrition, sleep }

// --- DUMMY DATA MODELS ---
class DailyActivity {
  String dayName;
  int steps;
  int activeMinutes;
  double distanceKm;

  DailyActivity({
    required this.dayName,
    required this.steps,
    required this.activeMinutes,
    required this.distanceKm,
  });
}

class MacroBreakdown {
  double protein;
  double carbs;
  double fats;

  MacroBreakdown({
    required this.protein,
    required this.carbs,
    required this.fats,
  });
}

class WeeklyNutrition {
  String weekLabel;
  int averageCalories;
  MacroBreakdown macros;

  WeeklyNutrition({
    required this.weekLabel,
    required this.averageCalories,
    required this.macros,
  });
}

class ReportsDummyData {
  static List<DailyActivity> weeklyActivity = [
    DailyActivity(
      dayName: 'Mon',
      steps: 6500,
      activeMinutes: 45,
      distanceKm: 4.2,
    ),
    DailyActivity(
      dayName: 'Tue',
      steps: 8200,
      activeMinutes: 60,
      distanceKm: 5.5,
    ),
    DailyActivity(
      dayName: 'Wed',
      steps: 10500,
      activeMinutes: 80,
      distanceKm: 7.1,
    ),
    DailyActivity(
      dayName: 'Thu',
      steps: 5400,
      activeMinutes: 30,
      distanceKm: 3.5,
    ),
    DailyActivity(
      dayName: 'Fri',
      steps: 9100,
      activeMinutes: 65,
      distanceKm: 6.2,
    ),
    DailyActivity(
      dayName: 'Sat',
      steps: 12000,
      activeMinutes: 90,
      distanceKm: 8.5,
    ),
    DailyActivity(
      dayName: 'Sun',
      steps: 7800,
      activeMinutes: 50,
      distanceKm: 5.0,
    ),
  ];

  static List<WeeklyNutrition> monthlyNutrition = [
    WeeklyNutrition(
      weekLabel: 'Week 1',
      averageCalories: 2100,
      macros: MacroBreakdown(protein: 30, carbs: 45, fats: 25),
    ),
    WeeklyNutrition(
      weekLabel: 'Week 2',
      averageCalories: 2350,
      macros: MacroBreakdown(protein: 28, carbs: 50, fats: 22),
    ),
    WeeklyNutrition(
      weekLabel: 'Week 3',
      averageCalories: 1950,
      macros: MacroBreakdown(protein: 35, carbs: 40, fats: 25),
    ),
    WeeklyNutrition(
      weekLabel: 'Week 4',
      averageCalories: 2200,
      macros: MacroBreakdown(protein: 32, carbs: 45, fats: 23),
    ),
  ];

  static int get totalWeeklySteps =>
      weeklyActivity.fold(0, (sum, item) => sum + item.steps);
  static int get avgMonthlyCalories =>
      (monthlyNutrition.fold(0, (sum, item) => sum + item.averageCalories) /
              monthlyNutrition.length)
          .round();
}

// --- SCREEN 1: HEALTH REPORTS DASHBOARD ---
class HealthReportsScreen extends StatefulWidget {
  const HealthReportsScreen({super.key});

  @override
  State<HealthReportsScreen> createState() => HealthReportsScreenState();
}

class HealthReportsScreenState extends State<HealthReportsScreen> {
  final Color primaryColor = const Color(0xFF6366F1); // Indigo
  final Color bgColor = const Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: const Text(
          'Health Reports',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ).animate().fade(duration: 400.ms).slideX(),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundImage: const NetworkImage(
                'https://randomuser.me/api/portraits/men/11.jpg',
              ),
              backgroundColor: primaryColor.withValues(alpha: 0.1),
            ).animate().scale(duration: 400.ms),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryColor, primaryColor.withValues(alpha: 0.8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withValues(alpha: 0.3),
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
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.insights_rounded,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Your Health is Improving!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'You are 15% more active than last week.',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fade(duration: 500.ms).slideY(begin: -0.2, end: 0),
            const SizedBox(height: 12),
            const Text(
              'Quick Summaries',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: buildSummaryCard(
                    title: 'Activity Summary',
                    value: '${ReportsDummyData.totalWeeklySteps}',
                    subtitle: 'Weekly Steps',
                    icon: Icons.directions_walk_rounded,
                    color: const Color(0xFF10B981), // Emerald
                  ).animate().fade(delay: 300.ms).slideX(begin: -0.1, end: 0),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildSummaryCard(
                    title: 'Calories Summary',
                    value: '${ReportsDummyData.avgMonthlyCalories}',
                    subtitle: 'Avg Daily kcal',
                    icon: Icons.local_fire_department_rounded,
                    color: const Color(0xFFF59E0B), // Amber
                  ).animate().fade(delay: 400.ms).slideX(begin: 0.1, end: 0),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Detailed Reports',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 500.ms),
            const SizedBox(height: 8),
            buildReportTile(
              title: 'Weekly Health Report',
              subtitle: 'View your activity and step trends',
              icon: Icons.calendar_month_rounded,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const WeeklyHealthReportScreen(),
                  ),
                );
              },
            ).animate().fade(delay: 600.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 8),
            buildReportTile(
              title: 'Monthly Nutrition Report',
              subtitle: 'Deep dive into macros and calories',
              icon: Icons.pie_chart_rounded,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MonthlyNutritionReportScreen(),
                  ),
                );
              },
            ).animate().fade(delay: 700.ms).slideY(begin: 0.1, end: 0),
          ],
        ),
      ),
    );
  }

  Widget buildSummaryCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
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
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildReportTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(10),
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
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: primaryColor, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.grey.shade400,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 2: WEEKLY HEALTH REPORT ---
class WeeklyHealthReportScreen extends StatefulWidget {
  const WeeklyHealthReportScreen({super.key});

  @override
  State<WeeklyHealthReportScreen> createState() =>
      WeeklyHealthReportScreenState();
}

class WeeklyHealthReportScreenState extends State<WeeklyHealthReportScreen> {
  final Color primaryColor = const Color(
    0xFF10B981,
  ); // Emerald Green for Activity
  final Color bgColor = const Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Weekly Health Report',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: buildStatBox(
                    'Total Steps',
                    '${ReportsDummyData.totalWeeklySteps}',
                    Icons.nordic_walking,
                  ).animate().fade().slideY(),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildStatBox(
                    'Active Mins',
                    '${ReportsDummyData.weeklyActivity.fold(0, (sum, i) => sum + i.activeMinutes)}',
                    Icons.timer,
                  ).animate().fade(delay: 100.ms).slideY(),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'Daily Step Count',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms),
            const SizedBox(height: 8),
            Container(
              height: 300,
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
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 15000,
                  barTouchData: BarTouchData(enabled: true),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              ReportsDummyData
                                  .weeklyActivity[value.toInt()]
                                  .dayName,
                              style: const TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        getTitlesWidget: (value, meta) {
                          if (value == 0) return const Text('');
                          return Text(
                            '${(value / 1000).toInt()}k',
                            style: const TextStyle(
                              color: Colors.grey,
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
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: Colors.grey.withValues(alpha: 0.1),
                      strokeWidth: 1,
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: ReportsDummyData.weeklyActivity
                      .asMap()
                      .entries
                      .map((entry) {
                        return BarChartGroupData(
                          x: entry.key,
                          barRods: [
                            BarChartRodData(
                              toY: entry.value.steps.toDouble(),
                              color: primaryColor,
                              width: 16,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(6),
                                topRight: Radius.circular(6),
                              ),
                              backDrawRodData: BackgroundBarChartRodData(
                                show: true,
                                toY: 15000,
                                color: primaryColor.withValues(alpha: 0.1),
                              ),
                            ),
                          ],
                        );
                      })
                      .toList(),
                ),
              ),
            ).animate().fade(delay: 300.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 8),
            const Text(
              'Activity Details',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 400.ms),
            const SizedBox(height: 8),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: ReportsDummyData.weeklyActivity.length,
              itemBuilder: (context, index) {
                final dayData = ReportsDummyData.weeklyActivity[index];
                return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.02),
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: primaryColor.withValues(alpha: 0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  dayData.dayName,
                                  style: TextStyle(
                                    color: primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${dayData.steps} steps',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${dayData.distanceKm} km',
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Text(
                            '${dayData.activeMinutes} min',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    )
                    .animate()
                    .fade(delay: Duration(milliseconds: 500 + (index * 100)))
                    .slideX();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildStatBox(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: primaryColor, size: 30),
          const SizedBox(height: 16),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        ],
      ),
    );
  }
}

// --- SCREEN 3: MONTHLY NUTRITION REPORT ---
class MonthlyNutritionReportScreen extends StatefulWidget {
  const MonthlyNutritionReportScreen({super.key});

  @override
  State<MonthlyNutritionReportScreen> createState() =>
      MonthlyNutritionReportScreenState();
}

class MonthlyNutritionReportScreenState
    extends State<MonthlyNutritionReportScreen> {
  final Color primaryColor = const Color(0xFFF59E0B); // Amber for Nutrition
  final Color proteinColor = const Color(0xFFEF4444); // Red
  final Color carbsColor = const Color(0xFF3B82F6); // Blue
  final Color fatsColor = const Color(0xFFEAB308); // Yellow
  final Color bgColor = const Color(0xFFF5F7FA);

  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    // Calculate average macros for the month
    double avgProtein =
        ReportsDummyData.monthlyNutrition
            .map((e) => e.macros.protein)
            .reduce((a, b) => a + b) /
        4;
    double avgCarbs =
        ReportsDummyData.monthlyNutrition
            .map((e) => e.macros.carbs)
            .reduce((a, b) => a + b) /
        4;
    double avgFats =
        ReportsDummyData.monthlyNutrition
            .map((e) => e.macros.fats)
            .reduce((a, b) => a + b) /
        4;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Monthly Nutrition',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text(
                        '${ReportsDummyData.avgMonthlyCalories}',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: primaryColor,
                        ),
                      ),
                      const Text(
                        'Avg Daily Kcal',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 50,
                    width: 1,
                    color: Colors.grey.withValues(alpha: 0.2),
                  ),
                  Column(
                    children: [
                      const Text(
                        '4 Weeks',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const Text(
                        'Tracked',
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fade().slideY(begin: -0.1, end: 0),
            const SizedBox(height: 8),
            const Text(
              'Average Macro Breakdown',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 100.ms),
            const SizedBox(height: 7),
            Container(
              height: 200,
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
              child: Row(
                children: [
                  Expanded(
                    child: PieChart(
                      PieChartData(
                        pieTouchData: PieTouchData(
                          touchCallback:
                              (FlTouchEvent event, pieTouchResponse) {
                                setState(() {
                                  if (!event.isInterestedForInteractions ||
                                      pieTouchResponse == null ||
                                      pieTouchResponse.touchedSection == null) {
                                    touchedIndex = -1;
                                    return;
                                  }
                                  touchedIndex = pieTouchResponse
                                      .touchedSection!
                                      .touchedSectionIndex;
                                });
                              },
                        ),
                        sectionsSpace: 2,
                        centerSpaceRadius: 40,
                        sections: [
                          makePieSection(
                            0,
                            avgProtein,
                            proteinColor,
                            'Protein',
                          ),
                          makePieSection(1, avgCarbs, carbsColor, 'Carbs'),
                          makePieSection(2, avgFats, fatsColor, 'Fats'),
                        ],
                      ),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      buildLegend(
                        'Protein',
                        proteinColor,
                        '${avgProtein.toStringAsFixed(1)}%',
                      ),
                      const SizedBox(height: 12),
                      buildLegend(
                        'Carbs',
                        carbsColor,
                        '${avgCarbs.toStringAsFixed(1)}%',
                      ),
                      const SizedBox(height: 12),
                      buildLegend(
                        'Fats',
                        fatsColor,
                        '${avgFats.toStringAsFixed(1)}%',
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fade(delay: 200.ms).scale(),
            const SizedBox(height: 10),
            const Text(
              'Weekly Caloric Trend',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 300.ms),
            const SizedBox(height: 8),
            Container(
              height: 250,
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
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: Colors.grey.withValues(alpha: 0.2),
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
                        getTitlesWidget: (value, meta) {
                          if (value.toInt() >= 0 &&
                              value.toInt() <
                                  ReportsDummyData.monthlyNutrition.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                ReportsDummyData
                                    .monthlyNutrition[value.toInt()]
                                    .weekLabel,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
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
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  minX: 0,
                  maxX: 3,
                  minY: 1500,
                  maxY: 3000,
                  lineBarsData: [
                    LineChartBarData(
                      spots: ReportsDummyData.monthlyNutrition
                          .asMap()
                          .entries
                          .map((e) {
                            return FlSpot(
                              e.key.toDouble(),
                              e.value.averageCalories.toDouble(),
                            );
                          })
                          .toList(),
                      isCurved: true,
                      color: primaryColor,
                      barWidth: 4,
                      isStrokeCapRound: true,
                      dotData: const FlDotData(show: true),
                      belowBarData: BarAreaData(
                        show: true,
                        color: primaryColor.withValues(alpha: 0.1),
                      ),
                    ),
                  ],
                ),
              ),
            ).animate().fade(delay: 400.ms).slideY(begin: 0.1, end: 0),
          ],
        ),
      ),
    );
  }

  PieChartSectionData makePieSection(
    int index,
    double value,
    Color color,
    String title,
  ) {
    final isTouched = index == touchedIndex;
    final fontSize = isTouched ? 18.0 : 14.0;
    final radius = isTouched ? 60.0 : 50.0;

    return PieChartSectionData(
      color: color,
      value: value,
      title: '${value.toInt()}%',
      radius: radius,
      titleStyle: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }

  Widget buildLegend(String name, Color color, String value) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          name,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}
