import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';



// --- ENUMS ---
enum HabitCategory {
  water,
  exercise,
  nutrition,
  productivity,
  mindfulness,
  sleep,
  mentalHealth,
  selfCare,
  learning,
  other,
  diet
}

// --- HELPERS ---
bool isSameDay(DateTime d1, DateTime d2) {
  return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
}

// --- DATA MODELS ---
class HabitData {
  String id;
  String name;
  HabitCategory category;
  int currentStreak;
  int bestStreak;
  Color color;
  IconData icon;
  List<DateTime> completedDates;

  HabitData({
    required this.id,
    required this.name,
    required this.category,
    required this.currentStreak,
    required this.bestStreak,
    required this.color,
    required this.icon,
    required this.completedDates,
  });

  bool get isCompletedToday {
    final today = DateTime.now();
    return completedDates.any((d) => isSameDay(d, today));
  }
}

class HabitDummyData {
  static List<HabitData> habits =[
    HabitData(
      id: '1',
      name: 'Drink 2L Water',
      category: HabitCategory.water,
      currentStreak: 12,
      bestStreak: 15,
      color: const Color(0xFF0EA5E9),
      icon: Icons.water_drop_rounded,
      completedDates: [DateTime.now()],
    ),
    HabitData(
      id: '2',
      name: 'Morning Workout',
      category: HabitCategory.exercise,
      currentStreak: 5,
      bestStreak: 21,
      color: const Color(0xFFF59E0B),
      icon: Icons.fitness_center_rounded,
      completedDates:[],
    ),
    HabitData(
      id: '3',
      name: '10 mins Meditation',
      category: HabitCategory.mindfulness,
      currentStreak: 30,
      bestStreak: 30,
      color: const Color(0xFF8B5CF6),
      icon: Icons.self_improvement_rounded,
      completedDates:[DateTime.now()],
    ),
    HabitData(
      id: '4',
      name: '8 Hours Sleep',
      category: HabitCategory.sleep,
      currentStreak: 3,
      bestStreak: 10,
      color: const Color(0xFF10B981),
      icon: Icons.bedtime_rounded,
      completedDates:[],
    ),
    HabitData(
      id: '5',
      name: 'Read 20 Pages',
      category: HabitCategory.productivity,
      currentStreak: 7,
      bestStreak: 18,
      color: const Color(0xFF6366F1),
      icon: Icons.menu_book_rounded,
      completedDates: [DateTime.now()],
    ),
    HabitData(
      id: '6',
      name: 'Eat Fruits',
      category: HabitCategory.nutrition,
      currentStreak: 9,
      bestStreak: 14,
      color: const Color(0xFFEF4444),
      icon: Icons.apple_rounded,
      completedDates:[],
    ),
    HabitData(
      id: '7',
      name: 'Walk 8000 Steps',
      category: HabitCategory.exercise,
      currentStreak: 4,
      bestStreak: 16,
      color: const Color(0xFF22C55E),
      icon: Icons.directions_walk_rounded,
      completedDates: [DateTime.now()],
    ),
    HabitData(
      id: '8',
      name: 'No Sugar Day',
      category: HabitCategory.nutrition,
      currentStreak: 2,
      bestStreak: 6,
      color: const Color(0xFFF43F5E),
      icon: Icons.no_food_rounded,
      completedDates:[],
    ),
  ];

  // Dummy data for the past 7 days completion count
  static List<int> pastWeekCompletionCounts =[
    3,
    4,
    2,
    4,
    3,
    4,
    2,
  ]; // Oldest to newest (excluding today)

  static double get todayProgress {
    if (habits.isEmpty) return 0.0;
    int completed = habits.where((h) => h.isCompletedToday).length;
    return completed / habits.length;
  }
}

// --- SCREEN 1: HABIT DASHBOARD ---
class HabitDashboardScreen extends StatefulWidget {
  const HabitDashboardScreen({super.key});

  @override
  State<HabitDashboardScreen> createState() => HabitDashboardScreenState();
}

class HabitDashboardScreenState extends State<HabitDashboardScreen> {
  final Color primaryColor = const Color(0xFF10B981); // Emerald Green
  final Color bgColor = const Color(0xFFF5F7FA);

  void toggleHabit(HabitData habit) {
    setState(() {
      final today = DateTime.now();
      if (habit.isCompletedToday) {
        habit.completedDates.removeWhere((d) => isSameDay(d, today));
        habit.currentStreak = (habit.currentStreak - 1).clamp(0, 999);
      } else {
        habit.completedDates.add(today);
        habit.currentStreak++;
        if (habit.currentStreak > habit.bestStreak) {
          habit.bestStreak = habit.currentStreak;
        }
      }
    });
  }

  void refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    int completedCount =
        HabitDummyData.habits.where((h) => h.isCompletedToday).length;
    int totalCount = HabitDummyData.habits.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Habits').animate().fade(duration: 400.ms).slideX(),
        actions:[
          IconButton(
            icon: Icon(Icons.bar_chart_rounded, color: primaryColor, size: 28),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HabitProgressScreen()),
              );
            },
          ).animate().scale(delay: 200.ms),
          Padding(
            padding: const EdgeInsets.only(right: 16.0, left: 8.0),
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
          children:[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children:[
                  SizedBox(
                    height: 80,
                    width: 80,
                    child: Stack(
                      alignment: Alignment.center,
                      children:[
                        CircularProgressIndicator(
                          value: HabitDummyData.todayProgress,
                          backgroundColor: bgColor,
                          color: primaryColor,
                          strokeWidth: 8,
                        ),
                        Text(
                          '${(HabitDummyData.todayProgress * 100).toInt()}%',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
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
                          'Daily Progress',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '$completedCount of $totalCount habits completed today.',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fade(duration: 500.ms).slideY(begin: -0.2, end: 0),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:[
                const Text(
                  'Today\'s Habits',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ).animate().fade(delay: 200.ms),
                Text(
                  '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                  ),
                ).animate().fade(delay: 200.ms),
              ],
            ),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: HabitDummyData.habits.length,
              itemBuilder: (context, index) {
                final habit = HabitDummyData.habits[index];
                final isDone = habit.isCompletedToday;

                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow:[
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    border: Border.all(
                      color: isDone
                          ? habit.color.withValues(alpha: 0.3)
                          : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Row(
                    children:[
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: habit.color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(
                          habit.icon,
                          color: habit.color,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:[
                            Text(
                              habit.name,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color:
                                isDone ? Colors.grey : Colors.black87,
                                decoration: isDone
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children:[
                                const Icon(
                                  Icons.local_fire_department_rounded,
                                  color: Colors.orange,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${habit.currentStreak} day streak',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () => toggleHabit(habit),
                        borderRadius: BorderRadius.circular(16),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            color: isDone ? habit.color : bgColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isDone
                                  ? habit.color
                                  : Colors.grey.withValues(alpha: 0.3),
                              width: 2,
                            ),
                          ),
                          child: isDone
                              ? const Icon(
                            Icons.check_rounded,
                            color: Colors.white,
                            size: 24,
                          )
                              : null,
                        ),
                      ),
                    ],
                  ),
                )
                    .animate()
                    .fade(delay: Duration(milliseconds: 300 + (100 * index)))
                    .slideX(begin: 0.1, end: 0);
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primaryColor,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddHabitScreen()),
          ).then((_) => refresh());
        },
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text(
          "New Habit",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ).animate().scale(delay: 600.ms),
    );
  }
}

// --- SCREEN 2: ADD HABIT SCREEN ---
class AddHabitScreen extends StatefulWidget {
  const AddHabitScreen({super.key});

  @override
  State<AddHabitScreen> createState() => AddHabitScreenState();
}

class AddHabitScreenState extends State<AddHabitScreen> {
  final Color primaryColor = const Color(0xFF10B981);
  final Color bgColor = const Color(0xFFF5F7FA);

  final TextEditingController nameController = TextEditingController();
  HabitCategory selectedCategory = HabitCategory.other;

  final Map<HabitCategory, Map<String, dynamic>> categoryStyles = {
    HabitCategory.water: {
      'icon': Icons.water_drop_rounded,
      'color': const Color(0xFF0EA5E9),
      'name': 'Water',
    },
    HabitCategory.exercise: {
      'icon': Icons.fitness_center_rounded,
      'color': const Color(0xFFF59E0B),
      'name': 'Exercise',
    },
    HabitCategory.diet: {
      'icon': Icons.restaurant_rounded,
      'color': const Color(0xFFEF4444),
      'name': 'Diet',
    },
    HabitCategory.mindfulness: {
      'icon': Icons.self_improvement_rounded,
      'color': const Color(0xFF8B5CF6),
      'name': 'Mind',
    },
    HabitCategory.sleep: {
      'icon': Icons.bedtime_rounded,
      'color': const Color(0xFF10B981),
      'name': 'Sleep',
    },
    HabitCategory.other: {
      'icon': Icons.star_rounded,
      'color': const Color(0xFF6366F1),
      'name': 'Other',
    },
  };

  void saveHabit() {
    if (nameController.text.isEmpty) return;

    final newHabit = HabitData(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: nameController.text,
      category: selectedCategory,
      currentStreak: 0,
      bestStreak: 0,
      color: categoryStyles[selectedCategory]!['color'],
      icon: categoryStyles[selectedCategory]!['icon'],
      completedDates:[],
    );

    HabitDummyData.habits.add(newHabit);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Habit'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            Container(
              padding: const EdgeInsets.all(24),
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
                    'Habit Name',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: nameController,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: const InputDecoration(
                      hintText: 'e.g. Read 10 Pages',
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ],
              ),
            ).animate().fade().slideY(begin: 0.1, end: 0),
            const SizedBox(height: 30),
            const Text(
              'Choose Category',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 100.ms),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1,
              ),
              itemCount: HabitCategory.values.length,
              itemBuilder: (context, index) {
                final cat = HabitCategory.values[index];
                if (!categoryStyles.containsKey(cat)) return const SizedBox();

                final isSelected = selectedCategory == cat;
                final style = categoryStyles[cat]!;

                return InkWell(
                  onTap: () {
                    setState(() {
                      selectedCategory = cat;
                    });
                  },
                  borderRadius: BorderRadius.circular(20),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    decoration: BoxDecoration(
                      color: isSelected ? style['color'] : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow:[
                        if (!isSelected)
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.03),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          style['icon'],
                          color: isSelected ? Colors.white : style['color'],
                          size: 32,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          style['name'],
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black87,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                    .animate()
                    .fade(delay: Duration(milliseconds: 200 + (index * 50)))
                    .scale();
              },
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: saveHabit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 5,
                  shadowColor: primaryColor.withValues(alpha: 0.4),
                ),
                child: const Text(
                  'Save Habit',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ).animate().fade(delay: 500.ms).slideY(begin: 0.1, end: 0),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 3: HABIT PROGRESS / ANALYTICS ---
class HabitProgressScreen extends StatefulWidget {
  const HabitProgressScreen({super.key});

  @override
  State<HabitProgressScreen> createState() => HabitProgressScreenState();
}

class HabitProgressScreenState extends State<HabitProgressScreen> {
  final Color primaryColor = const Color(0xFF10B981);
  final Color bgColor = const Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) {
    final todayCount =
        HabitDummyData.habits.where((h) => h.isCompletedToday).length;
    final totalHabits =
    HabitDummyData.habits.isNotEmpty ? HabitDummyData.habits.length : 1;

    final fullWeekData =[
      ...HabitDummyData.pastWeekCompletionCounts,
      todayCount,
    ];

    HabitData? bestHabit;
    if (HabitDummyData.habits.isNotEmpty) {
      bestHabit = HabitDummyData.habits.reduce(
            (a, b) => a.bestStreak > b.bestStreak ? a : b,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Progress'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            Row(
              children:[
                Expanded(
                  child: buildStatBox(
                    'Active Habits',
                    '${HabitDummyData.habits.length}',
                    Icons.list_alt_rounded,
                    const Color(0xFF3B82F6),
                  ).animate().fade().slideY(begin: 0.1, end: 0),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildStatBox(
                    'Best Streak',
                    bestHabit != null ? '${bestHabit.bestStreak}' : '0',
                    Icons.emoji_events_rounded,
                    const Color(0xFFF59E0B),
                  ).animate().fade(delay: 100.ms).slideY(begin: 0.1, end: 0),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Completion Trend (Last 8 Days)',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms),
            const SizedBox(height: 16),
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
                  maxY: totalHabits.toDouble(),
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
                        reservedSize: 30,
                        getTitlesWidget: (value, meta) {
                          if (value.toInt() == fullWeekData.length - 1) {
                            return SideTitleWidget(
                              axisSide: meta.axisSide,
                              space: 8,
                              child: Text(
                                'Today',
                                style: TextStyle(
                                  color: primaryColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 10,
                                ),
                              ),
                            );
                          }

                          return SideTitleWidget(
                            axisSide: meta.axisSide,
                            space: 8,
                            child: Text(
                              'D-${fullWeekData.length - 1 - value.toInt()}',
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
                        reservedSize: 30,
                        getTitlesWidget: (value, meta) {
                          if (value == 0) return const SizedBox();

                          return SideTitleWidget(
                            axisSide: meta.axisSide,
                            space: 4,
                            child: Text(
                              value.toInt().toString(),
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  barGroups: fullWeekData.asMap().entries.map((entry) {
                    final isToday = entry.key == fullWeekData.length - 1;

                    return BarChartGroupData(
                      x: entry.key,
                      barRods: [
                        BarChartRodData(
                          toY: entry.value.toDouble(),
                          color: isToday
                              ? primaryColor
                              : primaryColor.withValues(alpha: 0.5),
                          width: 16,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(6),
                            topRight: Radius.circular(6),
                          ),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            toY: totalHabits.toDouble(),
                            color: primaryColor.withValues(alpha: 0.1),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ).animate().fade(delay: 300.ms).scale(),
            const SizedBox(height: 24),
            const Text(
              'Habit Streaks',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 400.ms),
            const SizedBox(height: 12),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: HabitDummyData.habits.length,
              itemBuilder: (context, index) {
                final habit = HabitDummyData.habits[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow:[
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children:[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: habit.color.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          habit.icon,
                          color: habit.color,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:[
                            Text(
                              habit.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Best: ${habit.bestStreak} days',
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children:[
                          Row(
                            children:[
                              const Icon(
                                Icons.local_fire_department_rounded,
                                color: Colors.orange,
                                size: 18,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${habit.currentStreak}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                          const Text(
                            'Current',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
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

  Widget buildStatBox(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow:[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}