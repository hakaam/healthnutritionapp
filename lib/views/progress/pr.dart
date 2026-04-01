import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// --- Theme & Constants ---
const Color textDark = Color(0xFF1E1E1E);
const Color textGrey = Color(0xFF8A8A8A);
const Color primaryGreen = Color(0xFF428913);
const Color cardWhite = Colors.white;

const Color bgMint = Color(0xFFE4F6EB);
const Color textMint = Color(0xFF5AA77D);
const Color bgPeach = Color(0xFFFCEBE3);
const Color textPeach = Color(0xFFD4775B);
const Color chartBgGrey = Color(0xFFF2F2F2);

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums ---
enum TimeRange { week, month, year }

enum MacroType { protein, carbs, fat }

// --- Models ---
class WeightLog {
  final DateTime date;
  final double weight;
  WeightLog(this.date, this.weight);
}

class MealLog {
  final String name;
  final int calories;
  final int protein;
  final int carbs;
  final int fat;
  bool isEaten;

  MealLog({
    required this.name,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    this.isEaten = false,
  });
}

// ============================================================================
// SCREEN 1: PROGRESS (MAIN)
// ============================================================================

class ProgressScreenqwee extends StatefulWidget {
  const ProgressScreenqwee({super.key});

  @override
  State<ProgressScreenqwee> createState() => ProgressScreenqweeState();
}

class ProgressScreenqweeState extends State<ProgressScreenqwee> {
  TimeRange _selectedRange = TimeRange.week;
  double _currentWeight = 68.0;
  final double _goalWeight = 65.0;
  final double _startWeight = 70.0;

  void _updateWeight(double newWeight) {
    setState(() {
      _currentWeight = newWeight;
    });
  }

  @override
  Widget build(BuildContext context) {
    final double lostWeight = _startWeight - _currentWeight;
    final double progressPercent = (lostWeight / (_startWeight - _goalWeight))
        .clamp(0.0, 1.0);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        // Working back button ONLY on the first screen as requested
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: textDark),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ).animate().fadeIn(duration: 400.ms).scale(),
        title: const Text(
          'Progress',
          style: TextStyle(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(profileImageUrl),
            ),
          ).animate().fadeIn(delay: 200.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Card 1: Weight Progress
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => WeightDetailScreen(
                      currentWeight: _currentWeight,
                      goalWeight: _goalWeight,
                      onWeightUpdated: _updateWeight,
                    ),
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 7.0,
                  vertical: 7.0,
                ),
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: cardWhite,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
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
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Current Weight',
                              style: TextStyle(color: textGrey, fontSize: 14),
                            ).animate().fadeIn(delay: 200.ms),
                            const SizedBox(height: 4),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                      _currentWeight.toStringAsFixed(1),
                                      style: const TextStyle(
                                        color: textDark,
                                        fontSize: 42,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    )
                                    .animate()
                                    .fadeIn(delay: 300.ms)
                                    .slideY(begin: 0.2),
                                const SizedBox(width: 4),
                                const Text(
                                  'kg',
                                  style: TextStyle(
                                    color: textDark,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ).animate().fadeIn(delay: 350.ms),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(
                          width: 80,
                          height: 80,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              CircularProgressIndicator(
                                value: 1.0,
                                strokeWidth: 8,
                                color: chartBgGrey,
                              ),
                              CircularProgressIndicator(
                                    value: progressPercent,
                                    strokeWidth: 8,
                                    backgroundColor: Colors.transparent,
                                    color: primaryGreen,
                                    strokeCap: StrokeCap.round,
                                  )
                                  .animate(key: ValueKey(_currentWeight))
                                  .scaleXY(
                                    delay: 400.ms,
                                    duration: 800.ms,
                                    curve: Curves.easeOutCubic,
                                  ),
                              Center(
                                child: Text(
                                  '${(progressPercent * 100).toInt()}%',
                                  style: const TextStyle(
                                    color: textDark,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ).animate().fadeIn(delay: 500.ms),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(12.0),
                            decoration: BoxDecoration(
                              color: bgMint,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.trending_down,
                                      color: textMint,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    const Text(
                                      'Lost',
                                      style: TextStyle(
                                        color: textMint,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${lostWeight.toStringAsFixed(1)} kg',
                                  style: const TextStyle(
                                    color: textDark,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(12.0),
                            decoration: BoxDecoration(
                              color: bgPeach,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.track_changes,
                                      color: textPeach,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    const Text(
                                      'Goal',
                                      style: TextStyle(
                                        color: textPeach,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${_goalWeight.toStringAsFixed(1)} kg',
                                  style: const TextStyle(
                                    color: textDark,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1),
            ),

            // Card 2: Weekly Calories
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CaloriesDetailScreen(),
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 7.0,
                  vertical: 7.0,
                ),
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: cardWhite,
                  borderRadius: BorderRadius.circular(24),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Calories Intake',
                          style: TextStyle(
                            color: textDark,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ).animate().fadeIn(delay: 300.ms).slideX(),
                        const Icon(Icons.chevron_right, color: textGrey),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(4.0),
                      decoration: BoxDecoration(
                        color: chartBgGrey.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        children: [
                          _buildTab('Week', TimeRange.week),
                          _buildTab('Month', TimeRange.month),
                          _buildTab('Year', TimeRange.year),
                        ],
                      ),
                    ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 200,
                      child:
                          BarChart(
                                BarChartData(
                                  alignment: BarChartAlignment.spaceAround,
                                  maxY: 3000,
                                  barTouchData: BarTouchData(enabled: false),
                                  titlesData: FlTitlesData(
                                    show: true,
                                    bottomTitles: AxisTitles(
                                      sideTitles: SideTitles(
                                        showTitles: true,
                                        getTitlesWidget: (value, meta) {
                                          List<String> titles;
                                          if (_selectedRange ==
                                              TimeRange.week) {
                                            titles = [
                                              'M',
                                              'T',
                                              'W',
                                              'T',
                                              'F',
                                              'S',
                                              'S',
                                            ];
                                          } else if (_selectedRange ==
                                              TimeRange.month) {
                                            titles = [
                                              'W1',
                                              'W2',
                                              'W3',
                                              'W4',
                                              '',
                                              '',
                                              '',
                                            ];
                                          } else {
                                            titles = [
                                              'Q1',
                                              'Q2',
                                              'Q3',
                                              'Q4',
                                              '',
                                              '',
                                              '',
                                            ];
                                          }
                                          if (value.toInt() >= titles.length) {
                                            return const SizedBox.shrink();
                                          }
                                          return Padding(
                                            padding: const EdgeInsets.only(
                                              top: 8.0,
                                            ),
                                            child: Text(
                                              titles[value.toInt()],
                                              style: const TextStyle(
                                                color: textGrey,
                                                fontSize: 12,
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                    leftTitles: const AxisTitles(
                                      sideTitles: SideTitles(showTitles: false),
                                    ),
                                    topTitles: const AxisTitles(
                                      sideTitles: SideTitles(showTitles: false),
                                    ),
                                    rightTitles: const AxisTitles(
                                      sideTitles: SideTitles(showTitles: false),
                                    ),
                                  ),
                                  gridData: const FlGridData(show: false),
                                  borderData: FlBorderData(show: false),
                                  barGroups: _getChartData(),
                                ),
                              )
                              .animate(key: ValueKey(_selectedRange))
                              .fadeIn(duration: 600.ms)
                              .scaleY(alignment: Alignment.bottomCenter),
                    ),
                  ],
                ),
              ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1),
            ),

            // Goal Setting Card Link
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const GoalSettingScreen(),
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 7.0,
                  vertical: 7.0,
                ),
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: textDark,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Adjust Your Goals',
                          style: TextStyle(
                            color: cardWhite,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Update weight & calorie targets',
                          style: TextStyle(color: textGrey, fontSize: 14),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: primaryGreen,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.tune, color: cardWhite, size: 20),
                    ),
                  ],
                ),
              ).animate().scale(delay: 500.ms),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String title, TimeRange range) {
    final isSelected = _selectedRange == range;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedRange = range),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          decoration: BoxDecoration(
            color: isSelected ? primaryGreen : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                color: isSelected ? cardWhite : textGrey,
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<BarChartGroupData> _getChartData() {
    if (_selectedRange == TimeRange.week) {
      return [
        _buildBarGroup(0, 2100, false),
        _buildBarGroup(1, 1800, false),
        _buildBarGroup(2, 2400, false),
        _buildBarGroup(3, 2000, false),
        _buildBarGroup(4, 2800, true),
        _buildBarGroup(5, 2200, false),
        _buildBarGroup(6, 1900, false),
      ];
    } else if (_selectedRange == TimeRange.month) {
      return [
        _buildBarGroup(0, 2200, false),
        _buildBarGroup(1, 2400, true),
        _buildBarGroup(2, 2100, false),
        _buildBarGroup(3, 2300, false),
      ];
    } else {
      return [
        _buildBarGroup(0, 2100, false),
        _buildBarGroup(1, 2300, false),
        _buildBarGroup(2, 2500, true),
        _buildBarGroup(3, 2200, false),
      ];
    }
  }

  BarChartGroupData _buildBarGroup(int x, double y, bool isActive) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: isActive ? primaryGreen : textGrey.withValues(alpha: 0.3),
          width: 24,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 3000,
            color: chartBgGrey.withValues(alpha: 0.5),
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// SCREEN 2: WEIGHT DETAIL
// ============================================================================

class WeightDetailScreen extends StatefulWidget {
  final double currentWeight;
  final double goalWeight;
  final Function(double) onWeightUpdated;

  const WeightDetailScreen({
    super.key,
    required this.currentWeight,
    required this.goalWeight,
    required this.onWeightUpdated,
  });

  @override
  State<WeightDetailScreen> createState() => WeightDetailScreenState();
}

class WeightDetailScreenState extends State<WeightDetailScreen> {
  late List<WeightLog> _logs;
  late double _weight;

  @override
  void initState() {
    super.initState();
    _weight = widget.currentWeight;
    final now = DateTime.now();
    _logs = [
      WeightLog(now, _weight),
      WeightLog(now.subtract(const Duration(days: 7)), _weight + 0.5),
      WeightLog(now.subtract(const Duration(days: 14)), _weight + 1.2),
      WeightLog(now.subtract(const Duration(days: 21)), _weight + 1.8),
      WeightLog(now.subtract(const Duration(days: 28)), _weight + 2.0),
    ];
  }

  void _addSimulatedWeight() {
    setState(() {
      _weight -= 0.2; // Simulating weight loss
      _logs.insert(0, WeightLog(DateTime.now(), _weight));
    });
    widget.onWeightUpdated(_weight);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Weight History',
          style: TextStyle(color: textDark, fontWeight: FontWeight.bold),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(profileImageUrl),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Line Chart Card
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 7.0,
                vertical: 7.0,
              ),
              padding: const EdgeInsets.all(16.0),
              height: 250,
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'Last 30 Days Trend',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        lineBarsData: [
                          LineChartBarData(
                            spots: _logs
                                .asMap()
                                .entries
                                .map(
                                  (e) => FlSpot(
                                    (_logs.length - 1 - e.key).toDouble(),
                                    e.value.weight,
                                  ),
                                )
                                .toList(),
                            isCurved: true,
                            color: primaryGreen,
                            barWidth: 4,
                            dotData: FlDotData(
                              show: true,
                              getDotPainter: (spot, percent, barData, index) =>
                                  FlDotCirclePainter(
                                    radius: 4,
                                    color: cardWhite,
                                    strokeWidth: 2,
                                    strokeColor: primaryGreen,
                                  ),
                            ),
                            belowBarData: BarAreaData(
                              show: true,
                              gradient: LinearGradient(
                                colors: [
                                  primaryGreen.withValues(alpha: 0.3),
                                  primaryGreen.withValues(alpha: 0.0),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),
                          // Goal Line
                          LineChartBarData(
                            spots: [
                              FlSpot(0, widget.goalWeight),
                              FlSpot(
                                (_logs.length - 1).toDouble(),
                                widget.goalWeight,
                              ),
                            ],
                            isCurved: false,
                            color: textPeach.withValues(alpha: 0.5),
                            barWidth: 2,
                            dashArray: [5, 5],
                            dotData: const FlDotData(show: false),
                          ),
                        ],
                        minY: widget.goalWeight - 2,
                        maxY: _logs.last.weight + 2,
                      ),
                    ).animate().fadeIn(duration: 800.ms).scaleY(),
                  ),
                ],
              ),
            ),

            // Action Button
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 7.0,
                vertical: 7.0,
              ),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: bgMint,
                  foregroundColor: textMint,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: const Icon(Icons.monitor_weight),
                label: const Text(
                  'Log Weight Today',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                onPressed: _addSimulatedWeight,
              ),
            ).animate().scale(delay: 200.ms),

            // Logs List
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 7.0, vertical: 12.0),
              child: Text(
                'Past Logs',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),
            ),

            ..._logs.map(
              (log) => Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 7.0,
                  vertical: 7.0,
                ),
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: cardWhite,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 8,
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
                            color: chartBgGrey,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.calendar_today,
                            size: 16,
                            color: textGrey,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '${log.date.day}/${log.date.month}/${log.date.year}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: textDark,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '${log.weight.toStringAsFixed(1)} kg',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: primaryGreen,
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms).slideX(),
            ),

            // Go Back Button
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 7.0,
                vertical: 20.0,
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: textDark,
                  foregroundColor: cardWhite,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Back to Dashboard',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 3: CALORIES DETAIL
// ============================================================================

class CaloriesDetailScreen extends StatefulWidget {
  const CaloriesDetailScreen({super.key});

  @override
  State<CaloriesDetailScreen> createState() => CaloriesDetailScreenState();
}

class CaloriesDetailScreenState extends State<CaloriesDetailScreen> {
  int _selectedDay = 4; // Friday
  final List<String> _days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  late List<MealLog> _meals;

  @override
  void initState() {
    super.initState();
    _loadMealsForDay();
  }

  void _loadMealsForDay() {
    // Generate different simulated meals based on the selected day
    final baseCal = 300 + (_selectedDay * 50);
    _meals = [
      MealLog(
        name: 'Oatmeal & Fruits',
        calories: baseCal,
        protein: 12,
        carbs: 45,
        fat: 8,
        isEaten: true,
      ),
      MealLog(
        name: 'Chicken Salad',
        calories: baseCal + 150,
        protein: 35,
        carbs: 15,
        fat: 12,
        isEaten: _selectedDay <= 4,
      ),
      MealLog(
        name: 'Protein Shake',
        calories: 200,
        protein: 25,
        carbs: 10,
        fat: 2,
        isEaten: false,
      ),
      MealLog(
        name: 'Grilled Salmon',
        calories: baseCal + 200,
        protein: 40,
        carbs: 0,
        fat: 22,
        isEaten: false,
      ),
    ];
  }

  void _toggleMeal(int index, bool? value) {
    if (value != null) {
      setState(() {
        _meals[index].isEaten = value;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    int totalCal = _meals
        .where((m) => m.isEaten)
        .fold(0, (sum, m) => sum + m.calories);
    int totalPro = _meals
        .where((m) => m.isEaten)
        .fold(0, (sum, m) => sum + m.protein);
    int totalCarbs = _meals
        .where((m) => m.isEaten)
        .fold(0, (sum, m) => sum + m.carbs);
    int totalFat = _meals
        .where((m) => m.isEaten)
        .fold(0, (sum, m) => sum + m.fat);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: BackButton(),
        title: const Text(
          'Daily Nutrition',
          style: TextStyle(color: textDark, fontWeight: FontWeight.bold),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(profileImageUrl),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(11.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Day Selector
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 7.0,
                vertical: 7.0,
              ),
              height: 50,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _days.length,
                itemBuilder: (context, index) {
                  final isSelected = _selectedDay == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedDay = index;
                        _loadMealsForDay();
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: 60,
                      margin: const EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? primaryGreen : cardWhite,
                        borderRadius: BorderRadius.circular(16),
                        border: isSelected
                            ? null
                            : Border.all(color: chartBgGrey),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            _days[index],
                            style: TextStyle(
                              color: isSelected ? cardWhite : textGrey,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          if (isSelected)
                            Container(
                              margin: const EdgeInsets.only(top: 4),
                              width: 4,
                              height: 4,
                              decoration: const BoxDecoration(
                                color: cardWhite,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ).animate().slideX(),

            // Macros Pie Chart Card
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 7.0,
                vertical: 3.0,
              ),
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(24),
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Total Consumed',
                          style: TextStyle(color: textGrey, fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$totalCal kcal',
                          style: const TextStyle(
                            color: textDark,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        _buildMacroRow(
                          'Protein',
                          '${totalPro}g',
                          bgMint,
                          textMint,
                        ),
                        const SizedBox(height: 5),
                        _buildMacroRow(
                          'Carbs',
                          '${totalCarbs}g',
                          bgPeach,
                          textPeach,
                        ),
                        const SizedBox(height: 5),
                        _buildMacroRow(
                          'Fat',
                          '${totalFat}g',
                          chartBgGrey,
                          textDark,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                        height: 120,
                        width: 120,
                        child: PieChart(
                          PieChartData(
                            sectionsSpace: 4,
                            centerSpaceRadius: 30,
                            sections: [
                              if (totalPro > 0)
                                PieChartSectionData(
                                  value: totalPro.toDouble(),
                                  color: textMint,
                                  radius: 20,
                                  showTitle: false,
                                ),
                              if (totalCarbs > 0)
                                PieChartSectionData(
                                  value: totalCarbs.toDouble(),
                                  color: textPeach,
                                  radius: 20,
                                  showTitle: false,
                                ),
                              if (totalFat > 0)
                                PieChartSectionData(
                                  value: totalFat.toDouble(),
                                  color: textDark,
                                  radius: 20,
                                  showTitle: false,
                                ),
                              if (totalPro == 0 &&
                                  totalCarbs == 0 &&
                                  totalFat == 0)
                                PieChartSectionData(
                                  value: 1,
                                  color: chartBgGrey,
                                  radius: 20,
                                  showTitle: false,
                                ),
                            ],
                          ),
                        ),
                      )
                      .animate(key: ValueKey(totalCal))
                      .scale(duration: 500.ms, curve: Curves.easeOutBack),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),

            // Meals List
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 7.0, vertical: 7.0),
              child: Text(
                'Meals Plan',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: textDark,
                ),
              ),
            ),

            ..._meals.asMap().entries.map((entry) {
              final idx = entry.key;
              final meal = entry.value;
              return Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 7.0,
                      vertical: 7.0,
                    ),
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      color: cardWhite,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.03),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      activeColor: primaryGreen,
                      title: Text(
                        meal.name,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: textDark,
                          decoration: meal.isEaten
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      subtitle: Text(
                        '${meal.calories} kcal • P:${meal.protein} C:${meal.carbs} F:${meal.fat}',
                        style: TextStyle(color: textGrey, fontSize: 12),
                      ),
                      value: meal.isEaten,
                      onChanged: (val) => _toggleMeal(idx, val),
                      secondary: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: meal.isEaten ? bgMint : chartBgGrey,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          FontAwesomeIcons.utensils,
                          size: 14,
                          color: meal.isEaten ? textMint : textGrey,
                        ),
                      ),
                    ),
                  )
                  .animate(key: ValueKey('$_selectedDay-$idx'))
                  .fadeIn(delay: (300 + (idx * 50)).ms)
                  .slideX();
            }),

            // Go Back Button
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 7.0,
                vertical: 20.0,
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: textDark,
                  foregroundColor: cardWhite,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Back to Dashboard',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMacroRow(
    String label,
    String value,
    Color bgColor,
    Color fgColor,
  ) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: fgColor, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: textGrey, fontSize: 14)),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(color: textDark, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

// ============================================================================
// SCREEN 4: GOAL SETTING
// ============================================================================

class GoalSettingScreen extends StatefulWidget {
  const GoalSettingScreen({super.key});

  @override
  State<GoalSettingScreen> createState() => GoalSettingScreenState();
}

class GoalSettingScreenState extends State<GoalSettingScreen> {
  double _targetWeight = 65.0;
  double _dailyCalories = 2200;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Adjust Goals',
          style: TextStyle(color: textDark, fontWeight: FontWeight.bold),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(profileImageUrl),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Target Weight Card
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 7.0,
                vertical: 7.0,
              ),
              padding: const EdgeInsets.all(24.0),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    FontAwesomeIcons.scaleBalanced,
                    color: primaryGreen,
                    size: 32,
                  ).animate().scale(),
                  const SizedBox(height: 16),
                  const Text(
                    'Target Weight',
                    style: TextStyle(fontSize: 16, color: textGrey),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_targetWeight.toStringAsFixed(1)} kg',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 24),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: primaryGreen,
                      inactiveTrackColor: chartBgGrey,
                      thumbColor: primaryGreen,
                      overlayColor: primaryGreen.withValues(alpha: 0.2),
                      trackHeight: 8.0,
                    ),
                    child: Slider(
                      value: _targetWeight,
                      min: 50.0,
                      max: 100.0,
                      divisions: 100,
                      onChanged: (val) {
                        setState(() {
                          _targetWeight = val;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1),

            // Daily Calories Card
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 7.0,
                vertical: 7.0,
              ),
              padding: const EdgeInsets.all(24.0),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    FontAwesomeIcons.fireFlameCurved,
                    color: textPeach,
                    size: 32,
                  ).animate().scale(delay: 100.ms),
                  const SizedBox(height: 16),
                  const Text(
                    'Daily Calorie Goal',
                    style: TextStyle(fontSize: 16, color: textGrey),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_dailyCalories.toInt()} kcal',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildCalorieBtn(Icons.remove, () {
                        if (_dailyCalories > 1200) {
                          setState(() => _dailyCalories -= 50);
                        }
                      }),
                      const SizedBox(width: 40),
                      _buildCalorieBtn(Icons.add, () {
                        if (_dailyCalories < 4000) {
                          setState(() => _dailyCalories += 50);
                        }
                      }),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),

            // Save & Back Button
            Container(
              margin: const EdgeInsets.symmetric(
                horizontal: 7.0,
                vertical: 24.0,
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryGreen,
                  foregroundColor: cardWhite,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Save & Return to Dashboard',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ).animate().scale(delay: 300.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildCalorieBtn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: bgPeach, shape: BoxShape.circle),
        child: Icon(icon, color: textPeach, size: 24),
      ),
    );
  }
}
