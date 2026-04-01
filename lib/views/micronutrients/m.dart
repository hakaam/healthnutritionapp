import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS ---
enum NutrientType { vitamin, mineral, protein, carbs, fat, fiber, sugar, sodium }

// --- DUMMY DATA MODELS ---
class NutrientItem {
  String id;
  String name;
  NutrientType type;
  double currentAmount;
  double targetAmount;
  String unit;
  Color color;
  IconData icon;

  NutrientItem({
    required this.id,
    required this.name,
    required this.type,
    required this.currentAmount,
    required this.targetAmount,
    required this.unit,
    required this.color,
    required this.icon,
  });

  double get progress => (currentAmount / targetAmount).clamp(0.0, 1.0);
  bool get isGoalMet => currentAmount >= targetAmount;
}

class MicronutrientDummyData {
  static List<NutrientItem> nutrients = [
    // Vitamins
    NutrientItem(
      id: 'v1',
      name: 'Vitamin C',
      type: NutrientType.vitamin,
      currentAmount: 45,
      targetAmount: 90,
      unit: 'mg',
      color: const Color(0xFFF59E0B),
      icon: Icons.wb_sunny_rounded,
    ),
    NutrientItem(
      id: 'v2',
      name: 'Vitamin D',
      type: NutrientType.vitamin,
      currentAmount: 10,
      targetAmount: 20,
      unit: 'mcg',
      color: const Color(0xFF3B82F6),
      icon: Icons.brightness_high_rounded,
    ),
    NutrientItem(
      id: 'v3',
      name: 'Vitamin B12',
      type: NutrientType.vitamin,
      currentAmount: 2.4,
      targetAmount: 2.4,
      unit: 'mcg',
      color: const Color(0xFF8B5CF6),
      icon: Icons.bolt_rounded,
    ),
    NutrientItem(
      id: 'v4',
      name: 'Vitamin A',
      type: NutrientType.vitamin,
      currentAmount: 300,
      targetAmount: 900,
      unit: 'mcg',
      color: const Color(0xFFEC4899),
      icon: Icons.remove_red_eye_rounded,
    ),
    NutrientItem(
      id: 'm1',
      name: 'Calcium',
      type: NutrientType.mineral,
      currentAmount: 500,
      targetAmount: 1000,
      unit: 'mg',
      color: const Color(0xFF22C55E),
      icon: Icons.square_foot_rounded,
    ),
    NutrientItem(
      id: 'm2',
      name: 'Iron',
      type: NutrientType.mineral,
      currentAmount: 12,
      targetAmount: 18,
      unit: 'mg',
      color: const Color(0xFFEF4444),
      icon: Icons.bloodtype_rounded,
    ),
    NutrientItem(
      id: 'p1',
      name: 'Protein',
      type: NutrientType.protein,
      currentAmount: 50,
      targetAmount: 70,
      unit: 'g',
      color: const Color(0xFF10B981),
      icon: Icons.egg_alt_rounded,
    ),
    NutrientItem(
      id: 'c1',
      name: 'Carbs',
      type: NutrientType.carbs,
      currentAmount: 180,
      targetAmount: 250,
      unit: 'g',
      color: const Color(0xFF6366F1),
      icon: Icons.grain_rounded,
    ),

    // Minerals
    NutrientItem(
      id: 'm1',
      name: 'Iron',
      type: NutrientType.mineral,
      currentAmount: 8,
      targetAmount: 18,
      unit: 'mg',
      color: const Color(0xFFEF4444),
      icon: Icons.fitness_center_rounded,
    ),
    NutrientItem(
      id: 'm2',
      name: 'Calcium',
      type: NutrientType.mineral,
      currentAmount: 500,
      targetAmount: 1000,
      unit: 'mg',
      color: const Color(0xFF10B981),
      icon: Icons.accessibility_new_rounded,
    ),
    NutrientItem(
      id: 'm3',
      name: 'Magnesium',
      type: NutrientType.mineral,
      currentAmount: 300,
      targetAmount: 400,
      unit: 'mg',
      color: const Color(0xFF14B8A6),
      icon: Icons.spa_rounded,
    ),
    NutrientItem(
      id: 'm4',
      name: 'Zinc',
      type: NutrientType.mineral,
      currentAmount: 11,
      targetAmount: 11,
      unit: 'mg',
      color: const Color(0xFF6366F1),
      icon: Icons.health_and_safety_rounded,
    ),
    NutrientItem(
      id: 'm5',
      name: 'Potassium',
      type: NutrientType.mineral,
      currentAmount: 2500,
      targetAmount: 3500,
      unit: 'mg',
      color: const Color(0xFFF59E0B),
      icon: Icons.local_florist_rounded,
    ),
    NutrientItem(
      id: 'm6',
      name: 'Sodium',
      type: NutrientType.mineral,
      currentAmount: 1800,
      targetAmount: 2300,
      unit: 'mg',
      color: const Color(0xFFEF4444),
      icon: Icons.water_damage_rounded,
    ),
    NutrientItem(
      id: 'p2',
      name: 'Protein',
      type: NutrientType.protein,
      currentAmount: 60,
      targetAmount: 75,
      unit: 'g',
      color: const Color(0xFF10B981),
      icon: Icons.egg_alt_rounded,
    ),
    NutrientItem(
      id: 'c2',
      name: 'Carbohydrates',
      type: NutrientType.carbs,
      currentAmount: 200,
      targetAmount: 300,
      unit: 'g',
      color: const Color(0xFF6366F1),
      icon: Icons.grain_rounded,
    ),
  ];

  static double get overallProgress {
    double totalProgress = 0;
    for (var n in nutrients) {
      totalProgress += n.progress;
    }
    return totalProgress / nutrients.length;
  }
}

// --- SCREEN 1: MICRONUTRIENTS DASHBOARD ---
class MicronutrientsScreen extends StatefulWidget {
  const MicronutrientsScreen({super.key});

  @override
  State<MicronutrientsScreen> createState() => MicronutrientsScreenState();
}

class MicronutrientsScreenState extends State<MicronutrientsScreen> {
  final Color primaryColor = const Color(0xFF8B5CF6); // Purple
  final Color bgColor = const Color(0xFFF5F7FA);

  void refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final metGoals = MicronutrientDummyData.nutrients
        .where((n) => n.isGoalMet)
        .length;
    final totalGoals = MicronutrientDummyData.nutrients.length;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: const Text(
          'Micronutrients',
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
              padding: const EdgeInsets.all(12),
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
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        height: 80,
                        width: 80,
                        child: CircularProgressIndicator(
                          value: MicronutrientDummyData.overallProgress,
                          backgroundColor: Colors.white.withValues(alpha: 0.3),
                          color: Colors.white,
                          strokeWidth: 8,
                        ),
                      ),
                      Text(
                        '${(MicronutrientDummyData.overallProgress * 100).toInt()}%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Daily Intake',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$metGoals of $totalGoals daily goals met today.',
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
            const SizedBox(height: 6),
            const Text(
              'Manage & Track',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms),
            const SizedBox(height: 8),
            buildNavigationCard(
              title: 'Vitamins Tracker',
              subtitle: 'Log your daily intake of micronutrients',
              icon: Icons.track_changes_rounded,
              color: const Color(0xFF3B82F6), // Blue
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MicronutrientsTrackerScreen(),
                  ),
                ).then((_) => refresh());
              },
            ).animate().fade(delay: 300.ms).slideX(begin: -0.1, end: 0),
            const SizedBox(height: 8),
            buildNavigationCard(
              title: 'Daily Intake Report',
              subtitle: 'Analyze your daily consumption targets',
              icon: Icons.bar_chart_rounded,
              color: const Color(0xFF10B981), // Green
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const DailyIntakeReportScreen(),
                  ),
                );
              },
            ).animate().fade(delay: 400.ms).slideX(begin: 0.1, end: 0),
            const SizedBox(height: 7),
            const Text(
              'Quick Glance',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 500.ms),
            const SizedBox(height: 7),
            Row(
              children: [
                Expanded(
                  child: buildQuickGlanceBox(
                    'Vitamins',
                    Icons.wb_sunny_rounded,
                    const Color(0xFFF59E0B),
                    NutrientType.vitamin,
                  ).animate().fade(delay: 600.ms).slideY(begin: 0.1, end: 0),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildQuickGlanceBox(
                    'Minerals',
                    Icons.fitness_center_rounded,
                    const Color(0xFFEF4444),
                    NutrientType.mineral,
                  ).animate().fade(delay: 700.ms).slideY(begin: 0.1, end: 0),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: buildQuickGlanceBox(
                    'Protein',
                    Icons.egg_alt_rounded,
                    const Color(0xFF10B981),
                    NutrientType.protein,
                  ).animate().fade(delay: 800.ms).slideY(begin: 0.1, end: 0),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildQuickGlanceBox(
                    'Carbs',
                    Icons.grain_rounded,
                    const Color(0xFF6366F1),
                    NutrientType.carbs,
                  ).animate().fade(delay: 900.ms).slideY(begin: 0.1, end: 0),
                ),
              ],
            ),
            SizedBox(height: 10,),
            // First Row
            Row(
              children: [
                Expanded(
                  child: buildQuickGlanceBox(
                    'Fat',
                    Icons.opacity_rounded,
                    const Color(0xFFF97316),
                    NutrientType.fat,
                  ).animate().fade(delay: 1000.ms).slideY(begin: 0.1, end: 0),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildQuickGlanceBox(
                    'Fiber',
                    Icons.grass_rounded,
                    const Color(0xFF8B5CF6),
                    NutrientType.fiber,
                  ).animate().fade(delay: 1100.ms).slideY(begin: 0.1, end: 0),
                ),
              ],
            ),
            const SizedBox(height: 10),
// Second Row
            Row(
              children: [
                Expanded(
                  child: buildQuickGlanceBox(
                    'Sugar',
                    Icons.cake_rounded,
                    const Color(0xFFEC4899),
                    NutrientType.sugar,
                  ).animate().fade(delay: 1200.ms).slideY(begin: 0.1, end: 0),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildQuickGlanceBox(
                    'Sodium',
                    Icons.water_damage_rounded,
                    const Color(0xFFEF4444),
                    NutrientType.sodium,
                  ).animate().fade(delay: 1300.ms).slideY(begin: 0.1, end: 0),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildNavigationCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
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
                color: color.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: color, size: 30),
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

  Widget buildQuickGlanceBox(
    String title,
    IconData icon,
    Color color,
    NutrientType type,
  ) {
    final items = MicronutrientDummyData.nutrients
        .where((n) => n.type == type)
        .toList();
    final met = items.where((n) => n.isGoalMet).length;

    return Container(
      padding: const EdgeInsets.all(10),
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
      child: Row(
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
          const SizedBox(width: 6),
          Column(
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
                '$met / ${items.length} Met',
                style: TextStyle(
                  fontSize: 14,
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// --- SCREEN 2: VITAMINS & MINERALS TRACKER ---
class MicronutrientsTrackerScreen extends StatefulWidget {
  const MicronutrientsTrackerScreen({super.key});

  @override
  State<MicronutrientsTrackerScreen> createState() =>
      MicronutrientsTrackerScreenState();
}

class MicronutrientsTrackerScreenState
    extends State<MicronutrientsTrackerScreen>
    with SingleTickerProviderStateMixin {
  final Color bgColor = const Color(0xFFF5F7FA);
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  void addNutrient(NutrientItem nutrient) {
    setState(() {
      // Adding a fixed 10% of target amount to simulate logging
      double increment = nutrient.targetAmount * 0.1;
      if (increment < 1) increment = 1;

      nutrient.currentAmount += increment;
      if (nutrient.currentAmount > nutrient.targetAmount * 1.5) {
        nutrient.currentAmount = nutrient.targetAmount * 1.5; // Cap at 150%
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Nutrient Tracker',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        bottom: TabBar(
          controller: tabController,
          labelColor: const Color(0xFF8B5CF6),
          unselectedLabelColor: Colors.grey,
          indicatorColor: const Color(0xFF8B5CF6),
          indicatorWeight: 3,
          labelStyle: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
          tabs: const [
            Tab(text: 'Vitamins'),
            Tab(text: 'Minerals'),
          ],
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: [
          buildNutrientList(NutrientType.vitamin),
          buildNutrientList(NutrientType.mineral),
        ],
      ),
    );
  }

  Widget buildNutrientList(NutrientType type) {
    final list = MicronutrientDummyData.nutrients
        .where((n) => n.type == type)
        .toList();

    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final nutrient = list[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(8),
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
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: nutrient.color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(nutrient.icon, color: nutrient.color, size: 28),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          nutrient.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${nutrient.currentAmount.toStringAsFixed(1)} / ${nutrient.targetAmount.toInt()} ${nutrient.unit}',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () => addNutrient(nutrient),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: nutrient.isGoalMet
                            ? Colors.green.withValues(alpha: 0.1)
                            : nutrient.color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        nutrient.isGoalMet
                            ? Icons.check_rounded
                            : Icons.add_rounded,
                        color: nutrient.isGoalMet
                            ? Colors.green
                            : nutrient.color,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: nutrient.progress,
                  minHeight: 10,
                  backgroundColor: nutrient.color.withValues(alpha: 0.1),
                  valueColor: AlwaysStoppedAnimation<Color>(
                    nutrient.isGoalMet ? Colors.green : nutrient.color,
                  ),
                ),
              ),
            ],
          ),
        ).animate().fade(delay: Duration(milliseconds: 100 * index)).slideX();
      },
    );
  }
}

// --- SCREEN 3: DAILY INTAKE REPORT ---
class DailyIntakeReportScreen extends StatefulWidget {
  const DailyIntakeReportScreen({super.key});

  @override
  State<DailyIntakeReportScreen> createState() =>
      DailyIntakeReportScreenState();
}

class DailyIntakeReportScreenState extends State<DailyIntakeReportScreen> {
  final Color bgColor = const Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) {
    // Only taking top 6 for chart readability
    final chartData = MicronutrientDummyData.nutrients.take(6).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Daily Report',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Intake vs Target (%)',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade().slideY(),
            const SizedBox(height: 8),
            Container(
              height: 350,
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
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 120, // Allowing up to 120% to show overachieving
                  barTouchData: BarTouchData(
                    enabled: true,
                    touchTooltipData: BarTouchTooltipData(
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          '${rod.toY.toInt()}%\n${chartData[group.x.toInt()].name}',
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
                        getTitlesWidget: (value, meta) {
                          if (value.toInt() >= chartData.length) {
                            return const Text('');
                          }
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              chartData[value.toInt()].name
                                  .substring(0, 3)
                                  .toUpperCase(),
                              style: const TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                                fontSize: 10,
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
                            '${value.toInt()}%',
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
                    getDrawingHorizontalLine: (value) {
                      if (value == 100) {
                        return const FlLine(
                          color: Colors.green,
                          strokeWidth: 1.5,
                          dashArray: [5, 5],
                        );
                      }
                      return FlLine(
                        color: Colors.grey.withValues(alpha: 0.1),
                        strokeWidth: 1,
                      );
                    },
                  ),
                  borderData: FlBorderData(show: false),
                  barGroups: chartData.asMap().entries.map((entry) {
                    final item = entry.value;
                    final percentage = (item.progress * 100).clamp(0.0, 120.0);

                    return BarChartGroupData(
                      x: entry.key,
                      barRods: [
                        BarChartRodData(
                          toY: percentage,
                          color: item.color,
                          width: 20,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(6),
                            topRight: Radius.circular(6),
                          ),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            toY: 120,
                            color: item.color.withValues(alpha: 0.05),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ).animate().fade(delay: 200.ms).scale(),
            const SizedBox(height: 8),
            const Text(
              'Detailed Breakdown',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 300.ms),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: MicronutrientDummyData.nutrients.length,
              itemBuilder: (context, index) {
                final item = MicronutrientDummyData.nutrients[index];
                return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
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
                        children: [
                          Container(
                            width: 12,
                            height: 12,
                            decoration: BoxDecoration(
                              color: item.color,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              item.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          Text(
                            '${(item.progress * 100).toInt()}%',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: item.isGoalMet
                                  ? Colors.green
                                  : Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    )
                    .animate()
                    .fade(delay: Duration(milliseconds: 400 + (index * 50)))
                    .slideX();
              },
            ),
          ],
        ),
      ),
    );
  }
}
