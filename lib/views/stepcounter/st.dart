import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS & DATA MODELS ---

enum ActivityLevel { low, moderate, high }

class DailyStepData {
  final int id;
  final String dayName;
  final double steps;
  final double goal;

  DailyStepData({
    required this.id,
    required this.dayName,
    required this.steps,
    required this.goal,
  });
}

class ActivityHistoryLog {
  final String date;
  final int steps;
  final int activeMinutes;
  final double distanceKm;
  final int calories;
  final ActivityLevel level;

  ActivityHistoryLog({
    required this.date,
    required this.steps,
    required this.activeMinutes,
    required this.distanceKm,
    required this.calories,
    required this.level,
  });
}

// --- MAIN STEP COUNTER DASHBOARD ---

class StepCounterDashboard extends StatefulWidget {
  const StepCounterDashboard({super.key});

  @override
  State<StepCounterDashboard> createState() => StepCounterDashboardState();
}

class StepCounterDashboardState extends State<StepCounterDashboard> {
  int dailyGoal = 10000;
  int currentSteps = 6430;

  // Formula constants (approximate)
  double caloriesPerStep = 0.04;
  double kmPerStep = 0.000762;

  void simulateWalking() {
    setState(() {
      currentSteps += 350; // Add 350 steps per click
      if (currentSteps > dailyGoal * 2) {
        currentSteps = dailyGoal * 2; // Cap for demo purposes
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double progress = currentSteps / dailyGoal;
    if (progress > 1.0) progress = 1.0;

    int caloriesBurned = (currentSteps * caloriesPerStep).toInt();
    double distanceWalked = currentSteps * kmPerStep;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Step Counter',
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
            // Greeting Header
            Text(
              'Keep Moving!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ).animate().fade().slideY(begin: -0.2),
            const SizedBox(height: 12),

            // Main Progress Circular Card
            Center(
              child: Container(
                width: 280,
                height: 280,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow:[
                    BoxShadow(
                      color: Colors.orangeAccent.withValues(alpha: 0.15),
                      blurRadius: 20,
                      spreadRadius: 5,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children:[
                    SizedBox(
                      width: 240,
                      height: 240,
                      child: TweenAnimationBuilder<double>(
                        tween: Tween<double>(begin: 0, end: progress),
                        duration: const Duration(milliseconds: 1200),
                        curve: Curves.easeOutCubic,
                        builder: (context, value, child) {
                          return CircularProgressIndicator(
                            value: value,
                            strokeWidth: 16,
                            backgroundColor: Colors.grey.withValues(alpha: 0.15),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Colors.orangeAccent,
                            ),
                            strokeCap: StrokeCap.round,
                          );
                        },
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children:[
                        const Icon(
                          Icons.directions_walk_rounded,
                          color: Colors.orangeAccent,
                          size: 45,
                        ).animate(onPlay: (controller) => controller.repeat(reverse: true))
                            .slideY(begin: 0, end: -0.1, duration: 600.ms),
                        const SizedBox(height: 8),
                        Text(
                          '$currentSteps',
                          style: const TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        Text(
                          '/ $dailyGoal steps',
                          style: TextStyle(
                            fontSize: 15,
                            color: Colors.grey.shade500,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
            ),
            const SizedBox(height: 12),

            // Simulate Steps Button
            Center(
              child: ElevatedButton.icon(
                onPressed: simulateWalking,
                icon: const Icon(Icons.add_circle_outline, color: Colors.white),
                label: const Text('Simulate Walk (+350 Steps)', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orangeAccent,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  elevation: 5,
                  shadowColor: Colors.orangeAccent.withValues(alpha: 0.4),
                ),
              ).animate().fade(delay: 200.ms).slideY(begin: 0.2),
            ),
            const SizedBox(height: 12),

            // Stats Row (Calories & Distance)
            Row(
              children:[
                Expanded(
                  child: StepStatCard(
                    title: 'Calories',
                    value: '$caloriesBurned',
                    unit: 'kcal',
                    icon: Icons.local_fire_department_rounded,
                    color: Colors.redAccent,
                  ).animate().fade(delay: 300.ms).slideX(begin: -0.1),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: StepStatCard(
                    title: 'Distance',
                    value: distanceWalked.toStringAsFixed(2),
                    unit: 'km',
                    icon: Icons.map_rounded,
                    color: Colors.blueAccent,
                  ).animate().fade(delay: 400.ms).slideX(begin: 0.1),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Navigation Options
            const Text(
              'Activity Activity',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 500.ms).slideX(begin: -0.1),
            const SizedBox(height: 8),

            StepNavigationCard(
              title: 'Activity History',
              subtitle: 'View your daily walk logs',
              icon: Icons.history_rounded,
              iconColor: Colors.teal,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ActivityHistoryScreen()),
                );
              },
            ).animate().fade(delay: 600.ms).slideY(begin: 0.1),
            const SizedBox(height: 8),

            StepNavigationCard(
              title: 'Weekly Step Trends',
              subtitle: 'Analyze your step performance',
              icon: Icons.bar_chart_rounded,
              iconColor: Colors.deepPurpleAccent,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const WeeklyStepTrendsScreen(),
                  ),
                );
              },
            ).animate().fade(delay: 700.ms).slideY(begin: 0.1),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class StepStatCard extends StatelessWidget {
  final String title;
  final String value;
  final String unit;
  final IconData icon;
  final Color color;

  const StepStatCard({
    super.key,
    required this.title,
    required this.value,
    required this.unit,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow:[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children:[
              Text(
                value,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(width: 4),
              Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Text(
                  unit,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade500,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class StepNavigationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const StepNavigationCard({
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
        padding: const EdgeInsets.all(12),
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

// --- SCREEN 2: ACTIVITY HISTORY ---

class ActivityHistoryScreen extends StatefulWidget {
  const ActivityHistoryScreen({super.key});

  @override
  State<ActivityHistoryScreen> createState() => ActivityHistoryScreenState();
}

class ActivityHistoryScreenState extends State<ActivityHistoryScreen> {
  // Dummy historical data for March 2026
  final List<ActivityHistoryLog> historyLogs =[
    ActivityHistoryLog(date: '10 Mar 2026', steps: 10450, activeMinutes: 95, distanceKm: 7.9, calories: 418, level: ActivityLevel.high),
    ActivityHistoryLog(date: '09 Mar 2026', steps: 8320, activeMinutes: 65, distanceKm: 6.3, calories: 332, level: ActivityLevel.moderate),
    ActivityHistoryLog(date: '08 Mar 2026', steps: 4100, activeMinutes: 30, distanceKm: 3.1, calories: 164, level: ActivityLevel.low),
    ActivityHistoryLog(date: '07 Mar 2026', steps: 12500, activeMinutes: 110, distanceKm: 9.5, calories: 500, level: ActivityLevel.high),
    ActivityHistoryLog(date: '06 Mar 2026', steps: 9800, activeMinutes: 80, distanceKm: 7.4, calories: 392, level: ActivityLevel.moderate),
    ActivityHistoryLog(date: '05 Mar 2026', steps: 6500, activeMinutes: 45, distanceKm: 4.9, calories: 260, level: ActivityLevel.low),
  ];

  Color getLevelColor(ActivityLevel level) {
    switch (level) {
      case ActivityLevel.high: return Colors.green;
      case ActivityLevel.moderate: return Colors.orangeAccent;
      case ActivityLevel.low: return Colors.redAccent;
    }
  }

  String getLevelName(ActivityLevel level) {
    switch (level) {
      case ActivityLevel.high: return "High";
      case ActivityLevel.moderate: return "Moderate";
      case ActivityLevel.low: return "Low";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Activity History',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(13),
        itemCount: historyLogs.length,
        itemBuilder: (context, index) {
          final log = historyLogs[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 9),
            padding: const EdgeInsets.all(12),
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
            ),
            child: Column(
              children:[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:[
                    Row(
                      children:[
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: getLevelColor(log.level).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(Icons.directions_walk_rounded, color: getLevelColor(log.level), size: 24),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:[
                            Text(
                              log.date,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${getLevelName(log.level)} Activity',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: getLevelColor(log.level),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children:[
                        Text(
                          '${log.steps}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        Text(
                          'Steps',
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: Divider(color: Color(0xFFEEEEEE), thickness: 1),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children:[
                    _buildHistoryStat(Icons.timer_rounded, '${log.activeMinutes}m', Colors.indigoAccent),
                    _buildHistoryStat(Icons.local_fire_department_rounded, '${log.calories} kcal', Colors.redAccent),
                    _buildHistoryStat(Icons.map_rounded, '${log.distanceKm} km', Colors.blueAccent),
                  ],
                ),
              ],
            ),
          ).animate().fade(delay: (index * 100).ms).slideY(begin: 0.1);
        },
      ),
    );
  }

  Widget _buildHistoryStat(IconData icon, String value, Color color) {
    return Row(
      children:[
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 6),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade700,
          ),
        ),
      ],
    );
  }
}

// --- SCREEN 3: WEEKLY STEP TRENDS ---

class WeeklyStepTrendsScreen extends StatefulWidget {
  const WeeklyStepTrendsScreen({super.key});

  @override
  State<WeeklyStepTrendsScreen> createState() => WeeklyStepTrendsScreenState();
}

class WeeklyStepTrendsScreenState extends State<WeeklyStepTrendsScreen> {
  final List<DailyStepData> weeklyData =[
    DailyStepData(id: 0, dayName: 'Mon', steps: 8500, goal: 10000),
    DailyStepData(id: 1, dayName: 'Tue', steps: 11200, goal: 10000),
    DailyStepData(id: 2, dayName: 'Wed', steps: 9100, goal: 10000),
    DailyStepData(id: 3, dayName: 'Thu', steps: 6400, goal: 10000),
    DailyStepData(id: 4, dayName: 'Fri', steps: 12500, goal: 10000),
    DailyStepData(id: 5, dayName: 'Sat', steps: 14000, goal: 10000),
    DailyStepData(id: 6, dayName: 'Sun', steps: 5200, goal: 10000),
  ];

  @override
  Widget build(BuildContext context) {
    double totalSteps = weeklyData.fold(0, (sum, item) => sum + item.steps);
    double avgSteps = totalSteps / weeklyData.length;
    int goalMetDays = weeklyData.where((item) => item.steps >= item.goal).length;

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
            // Trends Bar Chart Card
            Container(
              height: 350,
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:[
                      const Text(
                        'Steps Overview',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.orangeAccent.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Goal: 10k',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 15000,
                        barTouchData: BarTouchData(
                          enabled: true,
                          touchTooltipData: BarTouchTooltipData(
                            getTooltipItem: (group, groupIndex, rod, rodIndex) {
                              return BarTooltipItem(
                                '${rod.toY.toInt()} steps',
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
                              reservedSize: 40,
                              interval: 5000,
                              getTitlesWidget: (value, meta) {
                                if(value == 0) return const Text('');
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
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        ),
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: false,
                          horizontalInterval: 5000,
                          getDrawingHorizontalLine: (value) => FlLine(
                            color: Colors.grey.withValues(alpha: 0.1),
                            strokeWidth: 1,
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        extraLinesData: ExtraLinesData(
                          horizontalLines:[
                            HorizontalLine(
                              y: 10000, // Goal Line
                              color: Colors.orangeAccent.withValues(alpha: 0.6),
                              strokeWidth: 2,
                              dashArray: [5, 5],
                            ),
                          ],
                        ),
                        barGroups: weeklyData.map((data) {
                          return BarChartGroupData(
                            x: data.id,
                            barRods:[
                              BarChartRodData(
                                toY: data.steps,
                                color: data.steps >= data.goal
                                    ? Colors.orangeAccent
                                    : Colors.orange.withValues(alpha: 0.4),
                                width: 16,
                                borderRadius: BorderRadius.circular(6),
                                backDrawRodData: BackgroundBarChartRodData(
                                  show: true,
                                  toY: 15000,
                                  color: Colors.grey.withValues(alpha: 0.05),
                                ),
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

            // Statistics Grid
            const Text(
              'Performance Summary',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms).slideX(begin: -0.1),
            const SizedBox(height: 16),

            Row(
              children:[
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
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
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:[
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.deepPurpleAccent.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.stacked_line_chart_rounded, color: Colors.deepPurpleAccent, size: 24),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          avgSteps.toInt().toString(),
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Avg. Daily Steps',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade500,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ).animate().fade(delay: 300.ms).slideY(begin: 0.1),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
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
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:[
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.teal.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.emoji_events_rounded, color: Colors.teal, size: 24),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '$goalMetDays / 7',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Goals Reached',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade500,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ).animate().fade(delay: 400.ms).slideY(begin: 0.1),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Total Weekly Steps Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.orangeAccent,
                borderRadius: BorderRadius.circular(20),
                boxShadow:[
                  BoxShadow(
                    color: Colors.orangeAccent.withValues(alpha: 0.3),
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
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.directions_run_rounded, color: Colors.white, size: 30),
                  ),
                  const SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:[
                      const Text(
                        'Total Weekly Steps',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        totalSteps.toInt().toString(),
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fade(delay: 500.ms).slideY(begin: 0.1),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}