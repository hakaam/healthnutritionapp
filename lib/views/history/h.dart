import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// --- Theme & Constants ---
const Color darkTextColor = Color(0xFF1A1D26);
const Color greyTextColor = Color(0xFF8E94A4);
const Color mainGreen = Color(0xFF4BA93F);
const Color lightGreen = Color(0xFFE6F4E5);
const Color redColor = Color(0xFFD84B4B);
const Color cardBgColor = Colors.white;

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums & Models ---
enum DataLoadState { loading, success, error }

class MealEntry {
  final String id;
  final String name;
  final int calories;
  final String time;

  MealEntry({
    required this.id,
    required this.name,
    required this.calories,
    required this.time,
  });
}

class DailyLog {
  final String id;
  final String dayName;
  final DateTime date;
  final String subtitle;
  List<MealEntry> meals;

  DailyLog({
    required this.id,
    required this.dayName,
    required this.date,
    required this.subtitle,
    required this.meals,
  });

  int get totalCalories => meals.fold(0, (sum, meal) => sum + meal.calories);
}

class UserProfile {
  String name;
  int dailyGoal;
  String imageUrl;

  UserProfile({
    required this.name,
    required this.dailyGoal,
    required this.imageUrl,
  });
}

// --- Global Mock Data ---
final UserProfile _currentUser = UserProfile(
  name: 'Tomas Brown',
  dailyGoal: 2000,
  imageUrl: profileImageUrl,
);

final List<DailyLog> _weeklyLogs = [
  DailyLog(
    id: '1',
    dayName: 'MON',
    date: DateTime.now().subtract(const Duration(days: 6)),
    subtitle: 'Target met',
    meals: [
      MealEntry(
        id: 'm1',
        name: 'Oatmeal & Berries',
        calories: 450,
        time: '08:00 AM',
      ),
      MealEntry(
        id: 'm2',
        name: 'Grilled Chicken Salad',
        calories: 650,
        time: '01:00 PM',
      ),
      MealEntry(
        id: 'm3',
        name: 'Salmon & Quinoa',
        calories: 800,
        time: '07:30 PM',
      ),
    ],
  ),
  DailyLog(
    id: '2',
    dayName: 'TUE',
    date: DateTime.now().subtract(const Duration(days: 5)),
    subtitle: 'Slightly over',
    meals: [
      MealEntry(
        id: 'm4',
        name: 'Avocado Toast',
        calories: 550,
        time: '08:30 AM',
      ),
      MealEntry(id: 'm5', name: 'Beef Wrap', calories: 850, time: '01:15 PM'),
      MealEntry(
        id: 'm6',
        name: 'Pasta Bolognese',
        calories: 900,
        time: '08:00 PM',
      ),
    ],
  ),
  DailyLog(
    id: '3',
    dayName: 'WED',
    date: DateTime.now().subtract(const Duration(days: 4)),
    subtitle: 'Target met',
    meals: [
      MealEntry(
        id: 'm7',
        name: 'Smoothie Bowl',
        calories: 400,
        time: '07:45 AM',
      ),
      MealEntry(
        id: 'm8',
        name: 'Turkey Sandwich',
        calories: 600,
        time: '12:30 PM',
      ),
      MealEntry(
        id: 'm9',
        name: 'Steak & Veggies',
        calories: 850,
        time: '07:00 PM',
      ),
    ],
  ),
  DailyLog(
    id: '4',
    dayName: 'THU',
    date: DateTime.now().subtract(const Duration(days: 3)),
    subtitle: 'Rest day',
    meals: [
      MealEntry(id: 'm10', name: 'Pancakes', calories: 600, time: '09:00 AM'),
      MealEntry(
        id: 'm11',
        name: 'Chicken Soup',
        calories: 450,
        time: '02:00 PM',
      ),
      MealEntry(id: 'm12', name: 'Sushi', calories: 750, time: '08:15 PM'),
    ],
  ),
  DailyLog(
    id: '5',
    dayName: 'FRI',
    date: DateTime.now().subtract(const Duration(days: 2)),
    subtitle: 'Target met',
    meals: [
      MealEntry(
        id: 'm13',
        name: 'Eggs & Bacon',
        calories: 650,
        time: '08:00 AM',
      ),
      MealEntry(
        id: 'm14',
        name: 'Burger & Fries',
        calories: 1100,
        time: '01:30 PM',
      ),
      MealEntry(
        id: 'm15',
        name: 'Light Salad',
        calories: 350,
        time: '08:00 PM',
      ),
    ],
  ),
  DailyLog(
    id: '6',
    dayName: 'SAT',
    date: DateTime.now().subtract(const Duration(days: 1)),
    subtitle: 'Cheat day',
    meals: [
      MealEntry(id: 'm16', name: 'Waffles', calories: 800, time: '10:00 AM'),
      MealEntry(id: 'm17', name: 'Pizza', calories: 1200, time: '03:00 PM'),
      MealEntry(id: 'm18', name: 'Ice Cream', calories: 500, time: '09:00 PM'),
    ],
  ),
  DailyLog(
    id: '7',
    dayName: 'SUN',
    date: DateTime.now(),
    subtitle: 'Today',
    meals: [
      MealEntry(
        id: 'm19',
        name: 'Greek Yogurt',
        calories: 350,
        time: '08:30 AM',
      ),
    ],
  ),
];

// ============================================================================
// SCREEN 1: HISTORY SCREEN
// ============================================================================

class HistoryScreenqaaa extends StatefulWidget {
  const HistoryScreenqaaa({super.key});

  @override
  State<HistoryScreenqaaa> createState() => _HistoryScreenqaaaState();
}

class _HistoryScreenqaaaState extends State<HistoryScreenqaaa> {
  int _selectedBarIndex = 6; // Default to Sunday (Today)
  DataLoadState _loadState = DataLoadState.success;

  void _refreshData() async {
    setState(() => _loadState = DataLoadState.loading);
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate network
    setState(() => _loadState = DataLoadState.success);
  }

  @override
  Widget build(BuildContext context) {
    int totalWeeklyCalories = _weeklyLogs.fold(
      0,
      (sum, log) => sum + log.totalCalories,
    );

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: darkTextColor,
          ).animate().fadeIn().scale(),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ),
        title: const Text(
          'History',
          style: TextStyle(
            color: darkTextColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.person,
              color: darkTextColor,
            ).animate().fadeIn(),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
              setState(() {}); // Refresh if profile changed
            },
          ),
          IconButton(
            icon: const Icon(
              Icons.refresh,
              color: darkTextColor,
            ).animate().rotate(duration: 600.ms),
            onPressed: _refreshData,
          ),
        ],
      ),
      body: _loadState == DataLoadState.loading
          ? const Center(child: CircularProgressIndicator(color: mainGreen))
          : SingleChildScrollView(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Chart Card
                  Container(
                    margin: const EdgeInsets.only(
                      left: 7.0,
                      right: 7.0,
                      bottom: 7.0,
                    ),
                    padding: const EdgeInsets.all(18.0),
                    decoration: BoxDecoration(
                      color: cardBgColor,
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
                        const Text(
                          'Weekly Calorie Intake',
                          style: TextStyle(
                            color: greyTextColor,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ).animate().fadeIn(delay: 100.ms).slideX(),
                        const SizedBox(height: 5),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              totalWeeklyCalories.toString(),
                              style: const TextStyle(
                                color: darkTextColor,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ).animate().fadeIn(delay: 200.ms).scale(),
                            const SizedBox(width: 4),
                            const Text(
                              'kcal',
                              style: TextStyle(
                                color: greyTextColor,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ).animate().fadeIn(delay: 300.ms),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(
                              Icons.trending_down,
                              color: redColor,
                              size: 16,
                            ).animate().fadeIn(delay: 400.ms),
                            const SizedBox(width: 4),
                            const Text(
                              '-5% ',
                              style: TextStyle(
                                color: redColor,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ).animate().fadeIn(delay: 400.ms),
                            const Text(
                              'vs last week',
                              style: TextStyle(
                                color: greyTextColor,
                                fontSize: 13,
                              ),
                            ).animate().fadeIn(delay: 400.ms),
                          ],
                        ),
                        const SizedBox(height: 1),
                        // Chart
                        SizedBox(
                          height: 180,
                          child:
                              BarChart(
                                    BarChartData(
                                      alignment: BarChartAlignment.spaceAround,
                                      maxY: 3000,
                                      barTouchData: BarTouchData(
                                        enabled: true,
                                        touchCallback:
                                            (
                                              FlTouchEvent event,
                                              barTouchResponse,
                                            ) {
                                              if (!event
                                                      .isInterestedForInteractions ||
                                                  barTouchResponse == null ||
                                                  barTouchResponse.spot ==
                                                      null) {
                                                return;
                                              }
                                              setState(() {
                                                _selectedBarIndex =
                                                    barTouchResponse
                                                        .spot!
                                                        .touchedBarGroupIndex;
                                              });
                                            },
                                      ),
                                      titlesData: FlTitlesData(
                                        show: true,
                                        bottomTitles: AxisTitles(
                                          sideTitles: SideTitles(
                                            showTitles: true,
                                            getTitlesWidget: (value, meta) {
                                              int idx = value.toInt();
                                              if (idx < 0 ||
                                                  idx >= _weeklyLogs.length) {
                                                return const SizedBox.shrink();
                                              }
                                              final isSelected =
                                                  idx == _selectedBarIndex;
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                  top: 8.0,
                                                ),
                                                child: Text(
                                                  _weeklyLogs[idx].dayName,
                                                  style: TextStyle(
                                                    color: isSelected
                                                        ? darkTextColor
                                                        : greyTextColor,
                                                    fontSize: 10,
                                                    fontWeight: isSelected
                                                        ? FontWeight.bold
                                                        : FontWeight.w600,
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                        leftTitles: const AxisTitles(
                                          sideTitles: SideTitles(
                                            showTitles: false,
                                          ),
                                        ),
                                        topTitles: const AxisTitles(
                                          sideTitles: SideTitles(
                                            showTitles: false,
                                          ),
                                        ),
                                        rightTitles: const AxisTitles(
                                          sideTitles: SideTitles(
                                            showTitles: false,
                                          ),
                                        ),
                                      ),
                                      gridData: const FlGridData(show: false),
                                      borderData: FlBorderData(show: false),
                                      barGroups: _weeklyLogs
                                          .asMap()
                                          .entries
                                          .map((entry) {
                                            int idx = entry.key;
                                            DailyLog log = entry.value;
                                            return _buildBarData(
                                              idx,
                                              log.totalCalories.toDouble(),
                                              idx == _selectedBarIndex,
                                            );
                                          })
                                          .toList(),
                                    ),
                                  )
                                  .animate()
                                  .fadeIn(duration: 600.ms)
                                  .scale(begin: const Offset(0.9, 0.9)),
                        ),
                      ],
                    ),
                  ),

                  // Daily Logs Header
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 7.0,
                      right: 7.0,
                      top: 4.0,
                      bottom: 8.0,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.history,
                          color: mainGreen,
                          size: 20,
                        ).animate().rotate(),
                        const SizedBox(width: 8),
                        const Text(
                          'Daily Logs',
                          style: TextStyle(
                            color: darkTextColor,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ).animate().fadeIn().slideX(),
                      ],
                    ),
                  ),

                  // Logs List (reversed to show latest first)
                  ..._weeklyLogs.reversed.toList().asMap().entries.map((entry) {
                    int idx = entry.key;
                    DailyLog log = entry.value;
                    bool isToday =
                        log.date.day == DateTime.now().day &&
                        log.date.month == DateTime.now().month;
                    String title = isToday
                        ? 'Today'
                        : '${log.dayName}, ${log.date.month}/${log.date.day}';

                    return DailyLogCard(
                      title: title,
                      subtitle: '${log.meals.length} meals • ${log.subtitle}',
                      calories: log.totalCalories.toString(),
                      delay: 100 + (idx * 50),
                      onTap: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DailyLogDetailScreen(log: log),
                          ),
                        );
                        setState(
                          () {},
                        ); // Refresh charts if meals were added/removed
                      },
                    );
                  }),

                  const SizedBox(height: 20),
                ],
              ),
            ),
    );
  }

  BarChartGroupData _buildBarData(int x, double y, bool isSelected) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: isSelected ? mainGreen : lightGreen,
          width: 32,
          borderRadius: BorderRadius.circular(6),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 3000, // Fixed max for background rod visual consistency
            color: Colors.transparent,
          ),
        ),
      ],
    );
  }
}

class DailyLogCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String calories;
  final int delay;
  final VoidCallback onTap;

  const DailyLogCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.calories,
    required this.delay,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(left: 7.0, right: 7.0, bottom: 8.0),
        padding: const EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          color: cardBgColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: lightGreen,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                FontAwesomeIcons.solidCircleCheck,
                color: mainGreen,
                size: 20,
              ),
            ).animate().scale(delay: delay.ms),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: darkTextColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn(delay: (delay + 50).ms).slideX(),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(color: greyTextColor, fontSize: 13),
                  ).animate().fadeIn(delay: (delay + 100).ms),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  calories,
                  style: const TextStyle(
                    color: darkTextColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn(delay: (delay + 150).ms),
                const Text(
                  'KCAL',
                  style: TextStyle(
                    color: greyTextColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn(delay: (delay + 150).ms),
              ],
            ),
            const SizedBox(width: 12),
            const Icon(
              Icons.chevron_right,
              color: greyTextColor,
            ).animate().fadeIn(delay: (delay + 200).ms),
          ],
        ),
      ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.2),
    );
  }
}

// ============================================================================
// SCREEN 2: DAILY LOG DETAIL SCREEN
// ============================================================================

class DailyLogDetailScreen extends StatefulWidget {
  final DailyLog log;

  const DailyLogDetailScreen({super.key, required this.log});

  @override
  State<DailyLogDetailScreen> createState() => _DailyLogDetailScreenState();
}

class _DailyLogDetailScreenState extends State<DailyLogDetailScreen> {
  void _addSimulatedMeal() {
    setState(() {
      widget.log.meals.add(
        MealEntry(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: 'Protein Shake',
          calories: 250,
          time: '04:00 PM',
        ),
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Simulated meal added!'),
        backgroundColor: mainGreen,
      ),
    );
  }

  void _removeMeal(int index) {
    setState(() {
      widget.log.meals.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    bool isTargetMet = widget.log.totalCalories <= _currentUser.dailyGoal;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: darkTextColor,
          ).animate().fadeIn().scale(),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '${widget.log.dayName} Details',
          style: const TextStyle(
            color: darkTextColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Summary Card
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: cardBgColor,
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
                  const Text(
                    'Total Intake',
                    style: TextStyle(
                      color: greyTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${widget.log.totalCalories} kcal',
                    style: TextStyle(
                      color: isTargetMet ? darkTextColor : redColor,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().scale(),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isTargetMet
                          ? lightGreen
                          : redColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      isTargetMet ? 'Goal Met' : 'Over Daily Goal',
                      style: TextStyle(
                        color: isTargetMet ? mainGreen : redColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1),

            // Meals List Header
            Padding(
              padding: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                top: 16.0,
                bottom: 12.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Meals Logged',
                    style: TextStyle(
                      color: darkTextColor,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn().slideX(),
                  Text(
                    '${widget.log.meals.length} items',
                    style: const TextStyle(
                      color: greyTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ).animate().fadeIn(),
                ],
              ),
            ),

            // Meals
            if (widget.log.meals.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24.0),
                child: Center(
                  child: Text(
                    'No meals logged for this day.',
                    style: TextStyle(color: greyTextColor),
                  ),
                ),
              ),

            ...widget.log.meals.asMap().entries.map((entry) {
              int idx = entry.key;
              MealEntry meal = entry.value;
              return Container(
                    margin: const EdgeInsets.only(
                      left: 7.0,
                      right: 7.0,
                      bottom: 14.0,
                    ),
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: cardBgColor,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.02),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: lightGreen,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            FontAwesomeIcons.utensils,
                            color: mainGreen,
                            size: 16,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                meal.name,
                                style: const TextStyle(
                                  color: darkTextColor,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                meal.time,
                                style: const TextStyle(
                                  color: greyTextColor,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '${meal.calories} kcal',
                          style: const TextStyle(
                            color: darkTextColor,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(
                            Icons.remove_circle_outline,
                            color: redColor,
                            size: 20,
                          ),
                          onPressed: () => _removeMeal(idx),
                        ),
                      ],
                    ),
                  )
                  .animate(key: ValueKey(meal.id))
                  .fadeIn(delay: (idx * 100).ms)
                  .slideX();
            }),

            // Action Button
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
                top: 10.0,
              ),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkTextColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                onPressed: _addSimulatedMeal,
                icon: const Icon(Icons.add, color: cardBgColor),
                label: const Text(
                  'Add Meal',
                  style: TextStyle(
                    color: cardBgColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ).animate().scale(delay: 500.ms),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 3: PROFILE SCREEN
// ============================================================================

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: darkTextColor,
          ).animate().fadeIn().scale(),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: darkTextColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            // Profile Image & Badge
            Center(
              child: SizedBox(
                width: 120,
                height: 120,
                child: Stack(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                        image: DecorationImage(
                          image: NetworkImage(_currentUser.imageUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ).animate().scale(
                      duration: 500.ms,
                      curve: Curves.easeOutBack,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 10,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: cardBgColor,
                          shape: BoxShape.circle,
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: mainGreen,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            color: cardBgColor,
                            size: 16,
                          ),
                        ),
                      ).animate().scale(delay: 300.ms),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Name
            Text(
              _currentUser.name,
              style: const TextStyle(
                color: darkTextColor,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),

            const SizedBox(height: 12),

            // Goal Badge
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: lightGreen,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                'Daily Goal: ${_currentUser.dailyGoal} kcal',
                style: const TextStyle(
                  color: mainGreen,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ).animate().fadeIn(delay: 200.ms).scale(),

            // Edit Profile Button
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
                top: 10.0,
              ),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkTextColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EditProfileScreen(),
                    ),
                  );
                  setState(() {}); // Reflect edited name/goal
                },
                icon: const Icon(Icons.edit, color: cardBgColor, size: 16),
                label: const Text(
                  'Edit Profile',
                  style: TextStyle(
                    color: cardBgColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ).animate().fadeIn(delay: 300.ms),

            const SizedBox(height: 20),

            // Account Settings Section
            Padding(
              padding: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                top: 8.0,
                bottom: 8.0,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  'Account Settings',
                  style: TextStyle(
                    color: greyTextColor,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn(delay: 400.ms).slideX(),
              ),
            ),

            SettingsTile(
              icon: Icons.flag_outlined,
              title: 'My Goals',
              delay: 500,
              onTap: () {},
            ),
            SettingsTile(
              icon: Icons.bar_chart_outlined,
              title: 'Connected Apps',
              delay: 600,
              onTap: () {},
            ),
            SettingsTile(
              icon: Icons.lock_outline,
              title: 'Privacy & Security',
              delay: 700,
              onTap: () {},
            ),

            const SizedBox(height: 16),

            // Support Section
            Padding(
              padding: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                top: 8.0,
                bottom: 8.0,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  'Support',
                  style: TextStyle(
                    color: greyTextColor,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn(delay: 800.ms).slideX(),
              ),
            ),

            SettingsTile(
              icon: FontAwesomeIcons.sliders,
              title: 'Help Center',
              delay: 900,
              isFontAwesome: true,
              onTap: () {},
            ),
            SettingsTile(
              icon: Icons.info_outline,
              title: 'About Us',
              delay: 1000,
              onTap: () {},
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final int delay;
  final bool isFontAwesome;
  final VoidCallback onTap;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    required this.delay,
    this.isFontAwesome = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(left: 7.0, right: 7.0, bottom: 14.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: cardBgColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: darkTextColor.withValues(alpha: 0.04),
                borderRadius: BorderRadius.circular(12),
              ),
              child: isFontAwesome
                  ? FaIcon(
                      icon,
                      color: darkTextColor.withValues(alpha: 0.8),
                      size: 18,
                    )
                  : Icon(
                      icon,
                      color: darkTextColor.withValues(alpha: 0.8),
                      size: 20,
                    ),
            ).animate().scale(delay: delay.ms),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  color: darkTextColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(delay: (delay + 100).ms).slideX(),
            ),
            const Icon(
              Icons.chevron_right,
              color: greyTextColor,
              size: 20,
            ).animate().fadeIn(delay: (delay + 150).ms),
          ],
        ),
      ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.1),
    );
  }
}

// ============================================================================
// SCREEN 4: EDIT PROFILE SCREEN
// ============================================================================

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameController;
  late TextEditingController _goalController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: _currentUser.name);
    _goalController = TextEditingController(
      text: _currentUser.dailyGoal.toString(),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _goalController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    setState(() {
      _currentUser.name = _nameController.text;
      _currentUser.dailyGoal = int.tryParse(_goalController.text) ?? 2000;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profile updated successfully!'),
        backgroundColor: mainGreen,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: darkTextColor,
          ).animate().fadeIn().scale(),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Edit Profile',
          style: TextStyle(
            color: darkTextColor,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
                top: 20.0,
              ),
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: cardBgColor,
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
                  const Text(
                    'Full Name',
                    style: TextStyle(
                      color: greyTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _nameController,
                    style: const TextStyle(
                      color: darkTextColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: darkTextColor.withValues(alpha: 0.03),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: const Icon(
                        Icons.person_outline,
                        color: greyTextColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Daily Calorie Goal (kcal)',
                    style: TextStyle(
                      color: greyTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _goalController,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(
                      color: darkTextColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: darkTextColor.withValues(alpha: 0.03),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: const Icon(
                        FontAwesomeIcons.fire,
                        color: greyTextColor,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1),

            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
                top: 10.0,
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: mainGreen,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                onPressed: _saveProfile,
                child: const Text(
                  'Save Changes',
                  style: TextStyle(
                    color: cardBgColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ).animate().scale(delay: 300.ms),
          ],
        ),
      ),
    );
  }
}
