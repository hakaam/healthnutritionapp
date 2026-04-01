import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Theme Constants ---
const Color darkGreenHeader = Color(0xFF073A16);
const Color neonGreen = Color(0xFF3FE03F);
const Color limeGreen = Color(0xFF9FE320);
const Color yellowFat = Color(0xFFF3C623);
const Color textWhite = Colors.white;
const Color textDark = Color(0xFF1E293B);
const Color textGrey = Color(0xFF64748B);
const Color cardWhite = Colors.white;

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums & Models ---
enum MealType { breakfast, lunch, dinner, snack }
enum TimeFilter { weekly, monthly }

class FoodItem {
  final String name;
  final int calories;
  final int protein;
  final int carbs;
  final int fat;
  bool isEaten;

  FoodItem({
    required this.name,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    this.isEaten = false,
  });
}

class MealData {
  final MealType type;
  final String title;
  final String emoji;
  final int targetCalories;
  final List<FoodItem> items;

  MealData({
    required this.type,
    required this.title,
    required this.emoji,
    required this.targetCalories,
    required this.items,
  });

  int get consumedCalories =>
      items.where((i) => i.isEaten).fold(0, (sum, i) => sum + i.calories);
}

// Global-ish mock data to share state across screens for demonstration
final List<MealData> _todayMeals =[
  MealData(
    type: MealType.breakfast,
    title: 'Breakfast',
    emoji: '🍞',
    targetCalories: 764,
    items:[
      FoodItem(name: 'Oatmeal & Berries', calories: 320, protein: 10, carbs: 55, fat: 6),
      FoodItem(name: 'Scrambled Eggs', calories: 210, protein: 18, carbs: 2, fat: 14),
    ],
  ),
  MealData(
    type: MealType.lunch,
    title: 'Lunch',
    emoji: '🍲',
    targetCalories: 1013,
    items:[
      FoodItem(name: 'Grilled Chicken Salad', calories: 450, protein: 40, carbs: 12, fat: 22),
      FoodItem(name: 'Quinoa Bowl', calories: 350, protein: 12, carbs: 60, fat: 8),
    ],
  ),
  MealData(
    type: MealType.dinner,
    title: 'Dinner',
    emoji: '🥗',
    targetCalories: 688,
    items:[
      FoodItem(name: 'Baked Salmon', calories: 420, protein: 35, carbs: 0, fat: 28),
      FoodItem(name: 'Steamed Broccoli', calories: 80, protein: 5, carbs: 15, fat: 0),
    ],
  ),
  MealData(
    type: MealType.snack,
    title: 'Snacks',
    emoji: '🍫',
    targetCalories: 534,
    items:[
      FoodItem(name: 'Protein Bar', calories: 220, protein: 20, carbs: 25, fat: 7),
    ],
  ),
];

// ============================================================================
// SCREEN: SUMMARY
// ============================================================================

class SummaryScreenqa extends StatefulWidget {
  const SummaryScreenqa({super.key});

  @override
  State<SummaryScreenqa> createState() => SummaryScreenqaState();
}

class SummaryScreenqaState extends State<SummaryScreenqa> {
  DateTime _currentDate = DateTime.now();
  int _waterConsumed = 341;
  final int _waterGoal = 3000;
  int _stepsTaken = 899;
  final int _stepGoal = 8000;

  void _changeDate(int days) {
    setState(() {
      _currentDate = _currentDate.add(Duration(days: days));
      // Simulate data changes for different days
      _stepsTaken = days > 0 ? 1200 : 5400;
      _waterConsumed = days > 0 ? 0 : 2100;
    });
  }

  int get _totalEatenCalories =>
      _todayMeals.fold(0, (sum, meal) => sum + meal.consumedCalories);

  @override
  Widget build(BuildContext context) {
    final int remainingCals = 2804 - _totalEatenCalories;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: textDark),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ),
        title: const Text(
          'Summary',
          style: TextStyle(color: textDark, fontSize: 18, fontWeight: FontWeight.bold),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
        actions:[
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(profileImageUrl),
            ),
          ),
        ],
      ),
      body: Column(
        children:[
          // TOP SECTION (Dark Green Header)
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: darkGreenHeader,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: SafeArea(
              top: false,
              bottom: false,
              child: Column(
                children:[
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children:[
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children:[
                              _buildMacroLine('Protein', '45/160 g', neonGreen, 0.28, 200),
                              const SizedBox(height: 12),
                              _buildMacroLine('Carbs', '80/240 g', limeGreen, 0.33, 300),
                              const SizedBox(height: 12),
                              _buildMacroLine('Fat', '25/60 g', yellowFat, 0.41, 400),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Center(
                            child: SizedBox(
                              width: 130,
                              height: 130,
                              child: Stack(
                                alignment: Alignment.center,
                                children:[
                                  CircularProgressIndicator(
                                    value: 1.0,
                                    strokeWidth: 8,
                                    color: textWhite.withValues(alpha: 0.2),
                                  ),
                                  CircularProgressIndicator(
                                    value: remainingCals > 0 ? remainingCals / 2804 : 0,
                                    strokeWidth: 8,
                                    backgroundColor: Colors.transparent,
                                    color: neonGreen,
                                    strokeCap: StrokeCap.round,
                                  ).animate().scaleXY(delay: 500.ms, duration: 800.ms, curve: Curves.easeOutBack),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children:[
                                      Text(
                                        remainingCals.toString(),
                                        style: const TextStyle(color: textWhite, fontSize: 26, fontWeight: FontWeight.bold),
                                      ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
                                      const Text(
                                        'Remaining',
                                        style: TextStyle(color: textWhite, fontSize: 11),
                                      ).animate().fadeIn(delay: 650.ms),
                                    ],
                                  ),
                                  Positioned(
                                    bottom: 0,
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: const BoxDecoration(color: darkGreenHeader, shape: BoxShape.circle),
                                      child: Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: const BoxDecoration(color: textWhite, shape: BoxShape.circle),
                                        child: const Icon(Icons.eco, color: neonGreen, size: 12),
                                      ),
                                    ).animate().scale(delay: 700.ms, curve: Curves.easeOutBack),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children:[
                              _buildSmallStatCard('Eaten', _totalEatenCalories.toString(), '🥗', 300),
                              _buildSmallStatCard('Burned', '516', '🔥', 400),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:[
                      IconButton(
                        icon: const Icon(Icons.chevron_left, color: textWhite, size: 24),
                        onPressed: () => _changeDate(-1),
                      ).animate().fadeIn(delay: 500.ms),
                      const SizedBox(width: 8),
                      const Text('📅', style: TextStyle(fontSize: 14)).animate().fadeIn(delay: 550.ms),
                      const SizedBox(width: 4),
                      Text(
                        'Today, ${_currentDate.day}/${_currentDate.month}',
                        style: const TextStyle(color: textWhite, fontSize: 14, fontWeight: FontWeight.w600),
                      ).animate().fadeIn(delay: 600.ms),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: const Icon(Icons.chevron_right, color: textWhite, size: 24),
                        onPressed: () => _changeDate(1),
                      ).animate().fadeIn(delay: 650.ms),
                    ],
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ).animate().fadeIn(duration: 800.ms),
          ),

          // BOTTOM SECTION
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                children:[
                  Row(
                    children:[
                      Expanded(
                        child: GestureDetector(
                          onTap: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => WaterTrackerScreenqass(currentWater: _waterConsumed)),
                            );
                            if (result != null && result is int) {
                              setState(() => _waterConsumed = result);
                            }
                          },
                          child: _buildInfoCard('Water', '$_waterConsumed/$_waterGoal ml', '💧', Colors.blue, 700),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => StepsTrackerScreenqawa(currentSteps: _stepsTaken)),
                            );
                            if (result != null && result is int) {
                              setState(() => _stepsTaken = result);
                            }
                          },
                          child: _buildInfoCard('Steps', '$_stepsTaken/$_stepGoal st', '👣', Colors.deepOrange, 800),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ..._todayMeals.asMap().entries.map((entry) {
                    final index = entry.key;
                    final meal = entry.value;
                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => MealDetailScreen(mealData: meal)),
                        ).then((_) => setState(() {})); // Update stats on return
                      },
                      child: _buildMealCard(meal.title, '${meal.consumedCalories}/${meal.targetCalories} kcal', meal.emoji, 900 + (index * 100)),
                    );
                  }),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMacroLine(String title, String value, Color color, double fraction, int delay) {
    return Padding(
      padding: const EdgeInsets.only(left: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          Text(title, style: const TextStyle(color: textWhite, fontSize: 10)).animate().fadeIn(delay: delay.ms),
          const SizedBox(height: 4),
          Stack(
            children:[
              Container(
                height: 3,
                width: 60,
                decoration: BoxDecoration(color: textWhite.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(2)),
              ),
              FractionallySizedBox(
                widthFactor: fraction.clamp(0.0, 1.0),
                child: Container(
                  height: 3,
                  width: 60,
                  decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2)),
                ),
              ).animate().scaleX(delay: (delay + 100).ms, alignment: Alignment.centerLeft, duration: 600.ms, curve: Curves.easeOut),
            ],
          ),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(color: textWhite, fontSize: 10, fontWeight: FontWeight.bold)).animate().fadeIn(delay: (delay + 150).ms),
        ],
      ),
    );
  }

  Widget _buildSmallStatCard(String title, String value, String emoji, int delay) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: cardWhite, borderRadius: BorderRadius.circular(16)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children:[
          Text(emoji, style: const TextStyle(fontSize: 14)).animate().scale(delay: (delay + 50).ms),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children:[
              Text(title, style: const TextStyle(color: textGrey, fontSize: 9)).animate().fadeIn(delay: (delay + 100).ms),
              Text(value, style: const TextStyle(color: textDark, fontSize: 12, fontWeight: FontWeight.bold)).animate().fadeIn(delay: (delay + 150).ms),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms).slideX(begin: 0.2);
  }

  Widget _buildInfoCard(String title, String value, String emoji, Color iconColor, int delay) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow:[
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Row(
        children:[
          Container(
            padding: const EdgeInsets.all(8),
            child: Text(emoji, style: const TextStyle(fontSize: 18)),
          ).animate().scale(delay: (delay + 50).ms),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children:[
                Text(title, style: const TextStyle(color: textDark, fontSize: 14, fontWeight: FontWeight.bold)).animate().fadeIn(delay: (delay + 100).ms),
                const SizedBox(height: 2),
                Text(value, style: const TextStyle(color: textGrey, fontSize: 12)).animate().fadeIn(delay: (delay + 150).ms),
              ],
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.1);
  }

  Widget _buildMealCard(String title, String cals, String emoji, int delay) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(24),
        boxShadow:[
          BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 3))
        ],
      ),
      child: Row(
        children:[
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: textGrey.withValues(alpha: 0.1), shape: BoxShape.circle),
            child: Text(emoji, style: const TextStyle(fontSize: 20)),
          ).animate().scale(delay: (delay + 50).ms),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children:[
                Text(title, style: const TextStyle(color: textDark, fontSize: 15, fontWeight: FontWeight.bold)).animate().fadeIn(delay: (delay + 100).ms).slideX(),
                const SizedBox(height: 4),
                Text(cals, style: const TextStyle(color: textGrey, fontSize: 13)).animate().fadeIn(delay: (delay + 150).ms),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(color: darkGreenHeader, shape: BoxShape.circle),
            child: const Icon(Icons.add, color: textWhite, size: 20),
          ).animate().scale(delay: (delay + 200).ms, curve: Curves.easeOutBack),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.2);
  }
}

// ============================================================================
// SCREEN: WATER TRACKER
// ============================================================================

class WaterTrackerScreenqass extends StatefulWidget {
  final int currentWater;
  const WaterTrackerScreenqass({super.key, required this.currentWater});

  @override
  State<WaterTrackerScreenqass> createState() => WaterTrackerScreenqassState();
}

class WaterTrackerScreenqassState extends State<WaterTrackerScreenqass> {
  late int _water;
  final int _goal = 3000;
  final List<String> _logs =[];

  @override
  void initState() {
    super.initState();
    _water = widget.currentWater;
  }

  void _addWater(int amount) {
    setState(() {
      _water += amount;
      final now = DateTime.now();
      _logs.insert(0, '${now.hour}:${now.minute.toString().padLeft(2, '0')} - Added $amount ml');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text('Water Tracker', style: TextStyle(color: textDark, fontWeight: FontWeight.bold)),
        actions:[
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: const CircleAvatar(radius: 16, backgroundImage: NetworkImage(profileImageUrl)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:[
            // Current Progress Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children:[
                  const Icon(FontAwesomeIcons.glassWater, color: Colors.blue, size: 40).animate().scale(delay: 100.ms),
                  const SizedBox(height: 16),
                  Text('$_water / $_goal ml', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
                  const SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: (_water / _goal).clamp(0.0, 1.0),
                    backgroundColor: Colors.blue.withValues(alpha: 0.2),
                    color: Colors.blueAccent,
                    minHeight: 12,
                    borderRadius: BorderRadius.circular(6),
                  ).animate().scaleX(alignment: Alignment.centerLeft, delay: 200.ms),
                ],
              ),
            ).animate().fadeIn().slideY(begin: 0.1),

            // Add Actions
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
              padding: const EdgeInsets.all(12),
              child: Row(
                children:[
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: cardWhite,
                        foregroundColor: Colors.blueAccent,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(color: Colors.blue.shade100),
                        ),
                      ),
                      icon: const Icon(Icons.add),
                      label: const Text('250 ml'),
                      onPressed: () => _addWater(250),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: textWhite,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        elevation: 2,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      icon: const Icon(Icons.add),
                      label: const Text('500 ml'),
                      onPressed: () => _addWater(500),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 300.ms),

            // Chart Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
              padding: const EdgeInsets.all(16),
              height: 200,
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(20),
                boxShadow:[BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: BarChart(
                BarChartData(
                  barTouchData: BarTouchData(enabled: false),
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (val, meta) {
                          const days =['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                          if (val.toInt() >= days.length) return const SizedBox.shrink();
                          return Padding(padding: const EdgeInsets.only(top: 8), child: Text(days[val.toInt()], style: const TextStyle(fontSize: 12, color: textGrey)));
                        },
                      ),
                    ),
                  ),
                  barGroups: List.generate(7, (index) {
                    return BarChartGroupData(
                      x: index,
                      barRods:[
                        BarChartRodData(
                          toY: (1500 + (index * 200)) % 3000.0,
                          color: index == 6 ? Colors.blueAccent : Colors.blue.withValues(alpha: 0.3),
                          width: 16,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ],
                    );
                  }),
                ),
              ),
            ).animate().scale(delay: 400.ms),

            // Logs
            if (_logs.isNotEmpty)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: cardWhite,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow:[BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:[
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Today\'s Logs', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                    ..._logs.map((log) => ListTile(
                      leading: const Icon(FontAwesomeIcons.droplet, color: Colors.blueAccent, size: 16),
                      title: Text(log, style: const TextStyle(fontSize: 14)),
                    )),
                  ],
                ),
              ).animate().fadeIn(delay: 500.ms),

            // Save back button inside body to ensure user knows state is returning
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 14),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkGreenHeader,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () => Navigator.pop(context, _water),
                child: const Text('Save & Go Back', style: TextStyle(color: textWhite, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN: STEPS TRACKER
// ============================================================================

class StepsTrackerScreenqawa extends StatefulWidget {
  final int currentSteps;
  const StepsTrackerScreenqawa({super.key, required this.currentSteps});

  @override
  State<StepsTrackerScreenqawa> createState() => StepsTrackerScreenqawaState();
}

class StepsTrackerScreenqawaState extends State<StepsTrackerScreenqawa> {
  late int _steps;
  int _goal = 8000;
  TimeFilter _filter = TimeFilter.weekly;
  final Set<int> _expandedWalks = {};

  final List<Map<String, dynamic>> _walks =[
    {'id': 1, 'time': 'Morning Walk', 'steps': 2400, 'duration': '25 min', 'cals': 110},
    {'id': 2, 'time': 'Lunch Stroll', 'steps': 1200, 'duration': '12 min', 'cals': 55},
  ];

  @override
  void initState() {
    super.initState();
    _steps = widget.currentSteps;
  }

  void _addSimulatedSteps() {
    setState(() {
      _steps += 500;
      _walks.insert(0, {'id': DateTime.now().millisecondsSinceEpoch, 'time': 'Quick Pace', 'steps': 500, 'duration': '5 min', 'cals': 25});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text('Steps Tracker', style: TextStyle(color: textDark, fontWeight: FontWeight.bold)),
        actions:[
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: const CircleAvatar(radius: 16, backgroundImage: NetworkImage(profileImageUrl)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:[
            // Current Progress
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepOrange.shade50,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children:[
                  const Icon(FontAwesomeIcons.shoePrints, color: Colors.deepOrange, size: 36).animate().scale(),
                  const SizedBox(height: 12),
                  Text('$_steps', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.deepOrange)),
                  const Text('Steps Today', style: TextStyle(color: textGrey)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:[
                      const Text('Goal: ', style: TextStyle(fontWeight: FontWeight.bold)),
                      DropdownButton<int>(
                        value: _goal,
                        underline: const SizedBox(),
                        items:[5000, 8000, 10000, 12000].map((v) => DropdownMenuItem(value: v, child: Text('$v'))).toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _goal = val);
                        },
                      ),
                    ],
                  )
                ],
              ),
            ).animate().fadeIn().slideY(begin: 0.1),

            // Chart Filter & Chart
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(20),
                boxShadow:[BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: Column(
                children:[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:[
                      ChoiceChip(
                        label: const Text('Weekly'),
                        selected: _filter == TimeFilter.weekly,
                        selectedColor: Colors.deepOrange.withValues(alpha: 0.2),
                        onSelected: (val) { if (val) setState(() => _filter = TimeFilter.weekly); },
                      ),
                      const SizedBox(width: 12),
                      ChoiceChip(
                        label: const Text('Monthly'),
                        selected: _filter == TimeFilter.monthly,
                        selectedColor: Colors.deepOrange.withValues(alpha: 0.2),
                        onSelected: (val) { if (val) setState(() => _filter = TimeFilter.monthly); },
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 150,
                    child: LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        lineBarsData:[
                          LineChartBarData(
                            spots: _filter == TimeFilter.weekly
                                ? const[FlSpot(0, 3), FlSpot(1, 4), FlSpot(2, 8), FlSpot(3, 5), FlSpot(4, 7), FlSpot(5, 9)]
                                : const[FlSpot(0, 10), FlSpot(1, 15), FlSpot(2, 12), FlSpot(3, 20), FlSpot(4, 25)],
                            isCurved: true,
                            color: Colors.deepOrange,
                            barWidth: 4,
                            dotData: const FlDotData(show: false),
                            belowBarData: BarAreaData(show: true, color: Colors.deepOrange.withValues(alpha: 0.1)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().scale(delay: 200.ms),

            // Action Button
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black87,
                  foregroundColor: textWhite,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                icon: const Icon(FontAwesomeIcons.personWalkingArrowRight, size: 18),
                label: const Text('Simulate Walk (+500 steps)'),
                onPressed: _addSimulatedSteps,
              ),
            ),

            // Sessions List
            const Padding(
              padding: EdgeInsets.only(left: 14, top: 14, bottom: 4),
              child: Text('Today\'s Sessions', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
            ..._walks.map((walk) {
              final id = walk['id'] as int;
              final isExpanded = _expandedWalks.contains(id);
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: cardWhite,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow:[BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))],
                ),
                child: Column(
                  children:[
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const CircleAvatar(backgroundColor: Colors.orangeAccent, child: Icon(Icons.directions_walk, color: textWhite)),
                      title: Text(walk['time'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text('${walk['steps']} steps'),
                      trailing: IconButton(
                        icon: Icon(isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down),
                        onPressed: () {
                          setState(() {
                            if (isExpanded) { _expandedWalks.remove(id); } else { _expandedWalks.add(id); }
                          });
                        },
                      ),
                    ),
                    if (isExpanded)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(children:[const Icon(Icons.timer, size: 16, color: textGrey), const SizedBox(height: 4), Text(walk['duration'] as String, style: const TextStyle(color: textDark))]),
                            Column(children:[const Icon(FontAwesomeIcons.fire, size: 16, color: Colors.redAccent), const SizedBox(height: 4), Text('${walk['cals']} kcal', style: const TextStyle(color: textDark))]),
                          ],
                        ),
                      ).animate().fadeIn(),
                  ],
                ),
              );
            }),

            // Go Back Button
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 14),
              child: TextButton(
                onPressed: () => Navigator.pop(context, _steps),
                child: const Text('Back to Summary', style: TextStyle(color: textGrey, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN: MEAL DETAIL
// ============================================================================

class MealDetailScreen extends StatefulWidget {
  final MealData mealData;
  const MealDetailScreen({super.key, required this.mealData});

  @override
  State<MealDetailScreen> createState() => MealDetailScreenState();
}

class MealDetailScreenState extends State<MealDetailScreen> {
  late MealData _meal;

  @override
  void initState() {
    super.initState();
    _meal = widget.mealData;
  }

  void _toggleItem(int index, bool? value) {
    if (value == null) return;
    setState(() {
      _meal.items[index].isEaten = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    int totalProtein = _meal.items.fold(0, (sum, i) => sum + i.protein);
    int totalCarbs = _meal.items.fold(0, (sum, i) => sum + i.carbs);
    int totalFat = _meal.items.fold(0, (sum, i) => sum + i.fat);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text('${_meal.emoji} ${_meal.title}', style: const TextStyle(color: textDark, fontWeight: FontWeight.bold)),
        actions:[
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: const CircleAvatar(radius: 16, backgroundImage: NetworkImage(profileImageUrl)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:[
            // Macro Chart Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(20),
                boxShadow:[BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: Row(
                children:[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:[
                        const Text('Macros Overview', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 12),
                        _buildMacroLegend('Protein', '${totalProtein}g', neonGreen),
                        const SizedBox(height: 8),
                        _buildMacroLegend('Carbs', '${totalCarbs}g', limeGreen),
                        const SizedBox(height: 8),
                        _buildMacroLegend('Fat', '${totalFat}g', yellowFat),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 100,
                    width: 100,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 2,
                        centerSpaceRadius: 20,
                        sections:[
                          if (totalProtein > 0) PieChartSectionData(value: totalProtein.toDouble(), color: neonGreen, radius: 15, showTitle: false),
                          if (totalCarbs > 0) PieChartSectionData(value: totalCarbs.toDouble(), color: limeGreen, radius: 15, showTitle: false),
                          if (totalFat > 0) PieChartSectionData(value: totalFat.toDouble(), color: yellowFat, radius: 15, showTitle: false),
                        ],
                      ),
                    ),
                  ).animate().scale(),
                ],
              ),
            ).animate().slideY(begin: 0.1),

            // Target Info
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: darkGreenHeader,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:[
                  const Text('Meal Target', style: TextStyle(color: textWhite, fontWeight: FontWeight.bold)),
                  Text('${_meal.consumedCalories} / ${_meal.targetCalories} kcal', style: const TextStyle(color: neonGreen, fontWeight: FontWeight.bold)),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms),

            // Food Items List
            const Padding(
              padding: EdgeInsets.only(left: 14, top: 14, bottom: 4),
              child: Text('Food Items', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
            ..._meal.items.asMap().entries.map((entry) {
              final idx = entry.key;
              final item = entry.value;
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: cardWhite,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow:[BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))],
                ),
                child: CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  activeColor: darkGreenHeader,
                  title: Text(item.name, style: TextStyle(fontWeight: FontWeight.bold, decoration: item.isEaten ? TextDecoration.lineThrough : null)),
                  subtitle: Text('${item.calories} kcal • P:${item.protein} C:${item.carbs} F:${item.fat}', style: const TextStyle(fontSize: 12)),
                  value: item.isEaten,
                  onChanged: (val) => _toggleItem(idx, val),
                ),
              ).animate().fadeIn(delay: (300 + (idx * 100)).ms);
            }),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildMacroLegend(String label, String value, Color color) {
    return Row(
      children:[
        Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: textGrey, fontSize: 13)),
        const Spacer(),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}