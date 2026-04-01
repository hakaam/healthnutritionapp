import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS ---
enum StreakTier { bronze, silver, gold, fire }

enum AchievementType { milestone, consistency, perfectweek }

// --- DUMMY DATA MODELS ---
class HabitStreakData {
  String id;
  String name;
  int currentStreak;
  int longestStreak;
  IconData icon;
  Color color;
  List<int> last7Days; // 1 for done, 0 for missed

  HabitStreakData({
    required this.id,
    required this.name,
    required this.currentStreak,
    required this.longestStreak,
    required this.icon,
    required this.color,
    required this.last7Days,
  });

  StreakTier get tier {
    if (currentStreak >= 30) return StreakTier.fire;
    if (currentStreak >= 14) return StreakTier.gold;
    if (currentStreak >= 7) return StreakTier.silver;
    return StreakTier.bronze;
  }
}

class AchievementBadge {
  String title;
  String description;
  IconData icon;
  Color color;
  AchievementType type;

  AchievementBadge({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.type,
  });
}

class StreakDummyData {
  static int dailyAppStreak = 14;
  static bool hasCheckedInToday = false;

  static List<HabitStreakData> habits = [
    HabitStreakData(
      id: '1',
      name: 'Morning Run',
      currentStreak: 5,
      longestStreak: 12,
      icon: Icons.directions_run_rounded,
      color: const Color(0xFF3B82F6), // Blue
      last7Days: [1, 1, 0, 1, 1, 1, 1],
    ),
    HabitStreakData(
      id: '2',
      name: 'No Sugar',
      currentStreak: 21,
      longestStreak: 21,
      icon: Icons.cake_rounded,
      color: const Color(0xFFEF4444), // Red
      last7Days: [1, 1, 1, 1, 1, 1, 1],
    ),
    HabitStreakData(
      id: '3',
      name: 'Read 10 Pages',
      currentStreak: 8,
      longestStreak: 45,
      icon: Icons.menu_book_rounded,
      color: const Color(0xFF8B5CF6), // Purple
      last7Days: [0, 1, 1, 1, 1, 1, 1],
    ),
    HabitStreakData(
      id: '4',
      name: 'Meditation',
      currentStreak: 2,
      longestStreak: 15,
      icon: Icons.self_improvement_rounded,
      color: const Color(0xFF10B981), // Emerald
      last7Days: [0, 0, 0, 0, 1, 1, 1], // Just restarted
    ),
  ];

  static List<AchievementBadge> badges = [
    AchievementBadge(
      title: '7-Day Warrior',
      description: 'Active for 7 straight days',
      icon: Icons.local_fire_department_rounded,
      color: const Color(0xFFF59E0B),
      type: AchievementType.milestone,
    ),
    AchievementBadge(
      title: 'Perfect Week',
      description: 'Hit all habit targets in a week',
      icon: Icons.star_rounded,
      color: const Color(0xFF8B5CF6),
      type: AchievementType.perfectweek,
    ),
    AchievementBadge(
      title: 'Consistency King',
      description: 'Overall score above 90%',
      icon: Icons.diamond_rounded,
      color: const Color(0xFF0EA5E9),
      type: AchievementType.consistency,
    ),
    AchievementBadge(
      title: 'Early Bird',
      description: 'Logged morning habits 5x',
      icon: Icons.wb_sunny_rounded,
      color: const Color(0xFFF59E0B),
      type: AchievementType.milestone,
    ),
  ];

  static List<FlSpot> monthlyConsistency = [
    const FlSpot(0, 65), // Jan
    const FlSpot(1, 72), // Feb
    const FlSpot(2, 68), // Mar
    const FlSpot(3, 85), // Apr
    const FlSpot(4, 82), // May
    const FlSpot(5, 91), // Jun
  ];
}

// --- SCREEN 1: STREAK DASHBOARD ---
class StreakDashboardScreen extends StatefulWidget {
  const StreakDashboardScreen({super.key});

  @override
  State<StreakDashboardScreen> createState() => StreakDashboardScreenState();
}

class StreakDashboardScreenState extends State<StreakDashboardScreen> {
  final Color primaryColor = const Color(
    0xFFFF7A00,
  ); // Deep Orange for Fire/Streaks
  final Color bgColor = const Color(0xFFF5F7FA);

  void handleCheckIn() {
    if (!StreakDummyData.hasCheckedInToday) {
      setState(() {
        StreakDummyData.hasCheckedInToday = true;
        StreakDummyData.dailyAppStreak += 1;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: const Text(
          'Streaks',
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
            // Daily Streak Hero Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryColor, const Color(0xFFFF9D42)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withValues(alpha: 0.4),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'Daily App Streak',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 9),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Icon(
                            Icons.local_fire_department_rounded,
                            color: Colors.white,
                            size: 60,
                          )
                          .animate(
                            onPlay: (controller) =>
                                controller.repeat(reverse: true),
                          )
                          .scaleXY(begin: 1.0, end: 1.1, duration: 800.ms),
                      const SizedBox(width: 8),
                      Text(
                        '${StreakDummyData.dailyAppStreak}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 64,
                          fontWeight: FontWeight.bold,
                          height: 1.0,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.only(bottom: 12.0, left: 8.0),
                        child: Text(
                          'Days',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: StreakDummyData.hasCheckedInToday
                        ? null
                        : handleCheckIn,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: primaryColor,
                      disabledBackgroundColor: Colors.white.withValues(
                        alpha: 0.3,
                      ),
                      disabledForegroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: Text(
                      StreakDummyData.hasCheckedInToday
                          ? 'Checked In Today! 🎉'
                          : 'Tap to Check-In',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fade(duration: 500.ms).slideY(begin: -0.1, end: 0),
            const SizedBox(height: 11),

            // Motivation Link
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MotivationStatsScreen(),
                  ),
                );
              },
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
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF8B5CF6).withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.auto_graph_rounded,
                        color: Color(0xFF8B5CF6),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Motivation Stats',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'View your consistency and badges',
                            style: TextStyle(fontSize: 14, color: Colors.grey),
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
            ).animate().fade(delay: 200.ms).slideX(begin: -0.1, end: 0),

            const SizedBox(height: 8),
            const Text(
              'Habit Streaks',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 300.ms),
            const SizedBox(height: 9),

            // Habit Streaks List
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: StreakDummyData.habits.length,
              itemBuilder: (context, index) {
                final habit = StreakDummyData.habits[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 9.0),
                  child:
                      InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      HabitStreakDetailScreen(habitData: habit),
                                ),
                              );
                            },
                            borderRadius: BorderRadius.circular(20),
                            child: Container(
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
                              child: Row(
                                children: [
                                  Container(
                                    height: 60,
                                    width: 60,
                                    decoration: BoxDecoration(
                                      color: habit.color.withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Icon(
                                      habit.icon,
                                      color: habit.color,
                                      size: 30,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          habit.name,
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          'Best: ${habit.longestStreak} days',
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: Colors.grey,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            Icons.local_fire_department_rounded,
                                            color: primaryColor,
                                            size: 20,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            '${habit.currentStreak}',
                                            style: TextStyle(
                                              fontSize: 22,
                                              fontWeight: FontWeight.bold,
                                              color: primaryColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Text(
                                        'Days',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          )
                          .animate()
                          .fade(
                            delay: Duration(milliseconds: 400 + (100 * index)),
                          )
                          .slideY(begin: 0.1, end: 0),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 2: HABIT STREAK DETAIL ---
class HabitStreakDetailScreen extends StatefulWidget {
  final HabitStreakData habitData;
  const HabitStreakDetailScreen({super.key, required this.habitData});

  @override
  State<HabitStreakDetailScreen> createState() =>
      HabitStreakDetailScreenState();
}

class HabitStreakDetailScreenState extends State<HabitStreakDetailScreen> {
  final Color bgColor = const Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) {
    final habit = widget.habitData;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: Text(
          habit.name,
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(45),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: habit.color.withValues(alpha: 0.2),
                    blurRadius: 30,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(
                        Icons.local_fire_department_rounded,
                        color: habit.color,
                        size: 60,
                      )
                      .animate(onPlay: (c) => c.repeat(reverse: true))
                      .scaleXY(begin: 1.0, end: 1.2, duration: 600.ms),
                  const SizedBox(height: 8),
                  Text(
                    '${habit.currentStreak}',
                    style: TextStyle(
                      fontSize: 56,
                      fontWeight: FontWeight.bold,
                      color: habit.color,
                      height: 1.0,
                    ),
                  ),
                  const Text(
                    'Day Streak',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ).animate().scale(duration: 500.ms),
            const SizedBox(height: 1),

            Row(
              children: [
                Expanded(
                  child: buildInfoCard(
                    'Current',
                    '${habit.currentStreak}',
                    Icons.bolt_rounded,
                    habit.color,
                  ).animate().fade(delay: 200.ms).slideX(begin: -0.1, end: 0),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildInfoCard(
                    'Longest',
                    '${habit.longestStreak}',
                    Icons.emoji_events_rounded,
                    const Color(0xFFF59E0B),
                  ).animate().fade(delay: 300.ms).slideX(begin: 0.1, end: 0),
                ),
              ],
            ),
            const SizedBox(height: 10),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Last 7 Days Activity',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ).animate().fade(delay: 400.ms),
            const SizedBox(height: 9),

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
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 1.2, // Room for top label
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    leftTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const days = [
                            'D1',
                            'D2',
                            'D3',
                            'D4',
                            'D5',
                            'D6',
                            'D7',
                          ];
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
                  ),
                  barGroups: habit.last7Days.asMap().entries.map((entry) {
                    final val = entry.value.toDouble();
                    return BarChartGroupData(
                      x: entry.key,
                      barRods: [
                        BarChartRodData(
                          toY: val == 0
                              ? 0.1
                              : 1.0, // Give empty bars a tiny height for visibility
                          color: val == 0
                              ? Colors.grey.withValues(alpha: 0.2)
                              : habit.color,
                          width: 20,
                          borderRadius: BorderRadius.circular(6),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            toY: 1.0,
                            color: bgColor,
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ).animate().fade(delay: 500.ms).scale(),
          ],
        ),
      ),
    );
  }

  Widget buildInfoCard(String title, String value, IconData icon, Color color) {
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
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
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

// --- SCREEN 3: MOTIVATION STATS ---
class MotivationStatsScreen extends StatefulWidget {
  const MotivationStatsScreen({super.key});

  @override
  State<MotivationStatsScreen> createState() => MotivationStatsScreenState();
}

class MotivationStatsScreenState extends State<MotivationStatsScreen> {
  final Color primaryColor = const Color(0xFF8B5CF6); // Motivation Purple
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
          'Motivation Stats',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Motivational Quote Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.format_quote_rounded,
                    color: Colors.white.withValues(alpha: 0.5),
                    size: 40,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Success is the sum of small efforts, repeated day in and day out.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ).animate().fade().slideY(begin: -0.1, end: 0),

            const SizedBox(height: 30),
            const Text(
              'Consistency Score (Last 6 Months)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms),
            const SizedBox(height: 16),

            // Line Chart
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
                          const months = [
                            'Jan',
                            'Feb',
                            'Mar',
                            'Apr',
                            'May',
                            'Jun',
                          ];
                          if (value.toInt() >= 0 &&
                              value.toInt() < months.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                months[value.toInt()],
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
                  maxX: 5,
                  minY: 40,
                  maxY: 100,
                  lineBarsData: [
                    LineChartBarData(
                      spots: StreakDummyData.monthlyConsistency,
                      isCurved: true,
                      color: primaryColor,
                      barWidth: 4,
                      isStrokeCapRound: true,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) =>
                            FlDotCirclePainter(
                              radius: 5,
                              color: Colors.white,
                              strokeWidth: 3,
                              strokeColor: primaryColor,
                            ),
                      ),
                      belowBarData: BarAreaData(
                        show: true,
                        color: primaryColor.withValues(alpha: 0.1),
                      ),
                    ),
                  ],
                ),
              ),
            ).animate().fade(delay: 300.ms).scale(),

            const SizedBox(height: 30),
            const Text(
              'Achievements',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 400.ms),
            const SizedBox(height: 16),

            // Badges Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.85,
              ),
              itemCount: StreakDummyData.badges.length,
              itemBuilder: (context, index) {
                final badge = StreakDummyData.badges[index];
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
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: badge.color.withValues(alpha: 0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                badge.icon,
                                color: badge.color,
                                size: 40,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              badge.title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              badge.description,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                    .animate()
                    .fade(delay: Duration(milliseconds: 500 + (index * 100)))
                    .scale();
              },
            ),
          ],
        ),
      ),
    );
  }
}
