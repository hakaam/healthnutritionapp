import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS ---
enum ScoreTier { excellent, good, average, needsimprovement }

enum ScoreCategory { activity, nutrition, recovery }

// --- DUMMY DATA MODELS ---
class DailyMetric {
  String name;
  String value;
  String target;
  IconData icon;
  Color color;
  double progress;

  DailyMetric({
    required this.name,
    required this.value,
    required this.target,
    required this.icon,
    required this.color,
    required this.progress,
  });
}

class HealthScoreData {
  static int overallScore = 88;
  static int activityScore = 82;
  static int nutritionScore = 94;

  static ScoreTier getTier(int score) {
    if (score >= 85) return ScoreTier.excellent;
    if (score >= 70) return ScoreTier.good;
    if (score >= 50) return ScoreTier.average;
    return ScoreTier.needsimprovement;
  }

  static String getTierName(ScoreTier tier) {
    switch (tier) {
      case ScoreTier.excellent:
        return 'Excellent';
      case ScoreTier.good:
        return 'Good';
      case ScoreTier.average:
        return 'Average';
      case ScoreTier.needsimprovement:
        return 'Needs Improvement';
    }
  }

  static Color getTierColor(ScoreTier tier) {
    switch (tier) {
      case ScoreTier.excellent:
        return const Color(0xFF10B981); // Emerald
      case ScoreTier.good:
        return const Color(0xFF3B82F6); // Blue
      case ScoreTier.average:
        return const Color(0xFFF59E0B); // Amber
      case ScoreTier.needsimprovement:
        return const Color(0xFFEF4444); // Red
    }
  }

  // Activity weekly trend (0-100)
  static List<int> activityTrend = [65, 70, 68, 75, 80, 85, 82];

  // Nutrition weekly trend (0-100)
  static List<int> nutritionTrend = [85, 88, 82, 90, 92, 95, 94];

  static List<DailyMetric> activityMetrics = [
    DailyMetric(
      name: 'Steps',
      value: '8,432',
      target: '10,000',
      icon: Icons.directions_walk_rounded,
      color: const Color(0xFF3B82F6),
      progress: 0.84,
    ),
    DailyMetric(
      name: 'Active Mins',
      value: '45',
      target: '60',
      icon: Icons.timer_rounded,
      color: const Color(0xFFF59E0B),
      progress: 0.75,
    ),
    DailyMetric(
      name: 'Calories',
      value: '650',
      target: '500',
      icon: Icons.local_fire_department_rounded,
      color: const Color(0xFFEF4444),
      progress: 1.0,
    ), // Overachieved
  ];

  static List<DailyMetric> nutritionMetrics = [
    DailyMetric(
      name: 'Calories Adherence',
      value: '2',
      target: '2 kcal',
      icon: Icons.restaurant_rounded,
      color: const Color(0xFF10B981),
      progress: 0.95,
    ),
    DailyMetric(
      name: 'Protein',
      value: '140g',
      target: '150g',
      icon: Icons.fitness_center_rounded,
      color: const Color(0xFF8B5CF6),
      progress: 0.93,
    ),
    DailyMetric(
      name: 'Hydration',
      value: '2.5L',
      target: '3.0L',
      icon: Icons.water_drop_rounded,
      color: const Color(0xFF0EA5E9),
      progress: 0.83,
    ),
  ];
}

// --- SCREEN 1: HEALTH SCORE DASHBOARD ---
class HealthScoreDashboardScreen extends StatefulWidget {
  const HealthScoreDashboardScreen({super.key});

  @override
  State<HealthScoreDashboardScreen> createState() =>
      HealthScoreDashboardScreenState();
}

class HealthScoreDashboardScreenState
    extends State<HealthScoreDashboardScreen> {
  final Color bgColor = const Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) {
    final tier = HealthScoreData.getTier(HealthScoreData.overallScore);
    final tierColor = HealthScoreData.getTierColor(tier);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: const Text(
          'Health Score',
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
              backgroundColor: tierColor.withValues(alpha: 0.1),
            ).animate().scale(duration: 400.ms),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'Daily Health Rating',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    height: 180,
                    width: 180,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          height: 180,
                          width: 180,
                          child: TweenAnimationBuilder<double>(
                            tween: Tween<double>(
                              begin: 0,
                              end: HealthScoreData.overallScore / 100,
                            ),
                            duration: const Duration(seconds: 2),
                            curve: Curves.easeOutCubic,
                            builder: (context, value, child) {
                              return CircularProgressIndicator(
                                value: value,
                                strokeWidth: 16,
                                backgroundColor: bgColor,
                                color: tierColor,
                                strokeCap: StrokeCap.round,
                              );
                            },
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${HealthScoreData.overallScore}',
                              style: TextStyle(
                                fontSize: 56,
                                fontWeight: FontWeight.bold,
                                color: tierColor,
                                height: 1.0,
                              ),
                            ).animate().scale(delay: 500.ms, duration: 400.ms),
                            const Text(
                              '/ 100',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: tierColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      HealthScoreData.getTierName(tier).toUpperCase(),
                      style: TextStyle(
                        color: tierColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ).animate().fade(delay: 800.ms).slideY(begin: 0.2, end: 0),
                ],
              ),
            ).animate().fade(duration: 600.ms).slideY(begin: -0.1, end: 0),
            const SizedBox(height: 5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Score Breakdown',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ).animate().fade(delay: 200.ms),
              ],
            ),
            const SizedBox(height: 6),
            buildCategoryCard(
              context: context,
              title: 'Activity Score',
              score: HealthScoreData.activityScore,
              icon: Icons.directions_run_rounded,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ActivityScoreScreen(),
                  ),
                );
              },
            ).animate().fade(delay: 300.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 10),
            buildCategoryCard(
              context: context,
              title: 'Nutrition Score',
              score: HealthScoreData.nutritionScore,
              icon: Icons.restaurant_menu_rounded,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const NutritionScoreScreen(),
                  ),
                );
              },
            ).animate().fade(delay: 400.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 10),
            buildCategoryCard(
              context: context,
              title: 'Sleep Score',
              score: 70,
              icon: Icons.nightlight_round,
              onTap: () {

              },
            ).animate().fade(delay: 500.ms).slideX(begin: -0.1, end: 0),

            const SizedBox(height: 10),
            buildCategoryCard(
              context: context,
              title: 'Hydration Score',
              score: 58,
              icon: Icons.water_drop_rounded,
              onTap: () {

              },
            ).animate().fade(delay: 600.ms).slideX(begin: 0.1, end: 0),

            const SizedBox(height: 10),
            buildCategoryCard(
              context: context,
              title: 'Mental Wellness',
              score: 30,
              icon: Icons.self_improvement_rounded,
              onTap: () {

              },
            ).animate().fade(delay: 700.ms).slideX(begin: -0.1, end: 0),

            const SizedBox(height: 10),
            buildCategoryCard(
              context: context,
              title: 'Heart Health',
              score: 45,
              icon: Icons.favorite_rounded,
              onTap: () {

              },
            ).animate().fade(delay: 800.ms).slideX(begin: 0.1, end: 0),
          ],
        ),
      ),
    );
  }

  Widget buildCategoryCard({
    required BuildContext context,
    required String title,
    required int score,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    final tierColor = HealthScoreData.getTierColor(
      HealthScoreData.getTier(score),
    );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(9),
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
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: tierColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: tierColor, size: 30),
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
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: score / 100,
                      minHeight: 8,
                      backgroundColor: bgColor,
                      valueColor: AlwaysStoppedAnimation<Color>(tierColor),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Text(
              '$score',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: tierColor,
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.grey.shade400,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 2: ACTIVITY SCORE DETAILS ---
class ActivityScoreScreen extends StatefulWidget {
  const ActivityScoreScreen({super.key});

  @override
  State<ActivityScoreScreen> createState() => ActivityScoreScreenState();
}

class ActivityScoreScreenState extends State<ActivityScoreScreen> {
  final Color bgColor = const Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) {
    final score = HealthScoreData.activityScore;
    final tier = HealthScoreData.getTier(score);
    final tierColor = HealthScoreData.getTierColor(tier);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Activity Score',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [tierColor, tierColor.withValues(alpha: 0.8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: tierColor.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Your Score',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$score',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          height: 1.0,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          HealthScoreData.getTierName(tier),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.directions_run_rounded,
                      color: Colors.white,
                      size: 48,
                    ),
                  ),
                ],
              ),
            ).animate().fade().slideY(begin: -0.1, end: 0),
            const SizedBox(height: 8),
            const Text(
              'Daily Metrics',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 100.ms),
            const SizedBox(height: 8),
            ...HealthScoreData.activityMetrics.asMap().entries.map((entry) {
              final index = entry.key;
              final metric = entry.value;
              return Container(
                    margin: const EdgeInsets.only(bottom: 9),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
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
                            color: metric.color.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(metric.icon, color: metric.color),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    metric.name,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  Text(
                                    '${metric.value} / ${metric.target}',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: LinearProgressIndicator(
                                  value: metric.progress,
                                  minHeight: 8,
                                  backgroundColor: bgColor,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    metric.progress >= 1.0
                                        ? const Color(0xFF10B981)
                                        : metric.color,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                  .animate()
                  .fade(delay: Duration(milliseconds: 200 + (index * 100)))
                  .slideX();
            }),
            const SizedBox(height: 1),
            const Text(
              'Weekly Trend',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 500.ms),
            const SizedBox(height: 7),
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
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 100,
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (value) => FlLine(
                      color: Colors.grey.withValues(alpha: 0.1),
                      strokeWidth: 1,
                    ),
                  ),
                  borderData: FlBorderData(show: false),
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
                          const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              days[value.toInt()],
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
                        reservedSize: 30,
                        getTitlesWidget: (value, meta) {
                          if (value == 0) return const Text('');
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
                  barGroups: HealthScoreData.activityTrend.asMap().entries.map((
                    entry,
                  ) {
                    return BarChartGroupData(
                      x: entry.key,
                      barRods: [
                        BarChartRodData(
                          toY: entry.value.toDouble(),
                          color: tierColor,
                          width: 16,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(6),
                            topRight: Radius.circular(6),
                          ),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            toY: 100,
                            color: tierColor.withValues(alpha: 0.1),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ).animate().fade(delay: 600.ms).scale(),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 3: NUTRITION SCORE DETAILS ---
class NutritionScoreScreen extends StatefulWidget {
  const NutritionScoreScreen({super.key});

  @override
  State<NutritionScoreScreen> createState() => NutritionScoreScreenState();
}

class NutritionScoreScreenState extends State<NutritionScoreScreen> {
  final Color bgColor = const Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) {
    final score = HealthScoreData.nutritionScore;
    final tier = HealthScoreData.getTier(score);
    final tierColor = HealthScoreData.getTierColor(tier);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Nutrition Score',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [tierColor, tierColor.withValues(alpha: 0.8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: tierColor.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Your Score',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$score',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          height: 1.0,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          HealthScoreData.getTierName(tier),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.eco_rounded,
                      color: Colors.white,
                      size: 48,
                    ),
                  ),
                ],
              ),
            ).animate().fade().slideY(begin: -0.1, end: 0),
            const SizedBox(height: 8),
            const Text(
              'Daily Metrics',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 100.ms),
            const SizedBox(height: 8),
            ...HealthScoreData.nutritionMetrics.asMap().entries.map((entry) {
              final index = entry.key;
              final metric = entry.value;
              return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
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
                            color: metric.color.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(metric.icon, color: metric.color),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    metric.name,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  Text(
                                    '${metric.value} / ${metric.target}',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: LinearProgressIndicator(
                                  value: metric.progress,
                                  minHeight: 8,
                                  backgroundColor: bgColor,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    metric.color,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                  .animate()
                  .fade(delay: Duration(milliseconds: 200 + (index * 100)))
                  .slideX();
            }),
            const SizedBox(height: 1),
            const Text(
              'Weekly Trend',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 500.ms),
            const SizedBox(height: 7),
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
                          const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                          if (value.toInt() >= 0 &&
                              value.toInt() < days.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                days[value.toInt()],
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
                        reservedSize: 30,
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
                  maxX: 6,
                  minY: 50,
                  maxY: 100,
                  lineBarsData: [
                    LineChartBarData(
                      spots: HealthScoreData.nutritionTrend.asMap().entries.map(
                        (e) {
                          return FlSpot(e.key.toDouble(), e.value.toDouble());
                        },
                      ).toList(),
                      isCurved: true,
                      color: tierColor,
                      barWidth: 4,
                      isStrokeCapRound: true,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) =>
                            FlDotCirclePainter(
                              radius: 5,
                              color: Colors.white,
                              strokeWidth: 3,
                              strokeColor: tierColor,
                            ),
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        color: tierColor.withValues(alpha: 0.1),
                      ),
                    ),
                  ],
                ),
              ),
            ).animate().fade(delay: 600.ms).slideY(begin: 0.1, end: 0),
          ],
        ),
      ),
    );
  }
}
