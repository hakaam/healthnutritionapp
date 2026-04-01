import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS & DATA MODELS ---

enum BurnCategory { activity, exercise }

class CalorieLogItem {
  final int id;
  final String title;
  final double calories;
  final int durationMinutes;
  final BurnCategory category;
  final String time;
  final IconData icon;
  final Color color;

  CalorieLogItem({
    required this.id,
    required this.title,
    required this.calories,
    required this.durationMinutes,
    required this.category,
    required this.time,
    required this.icon,
    required this.color,
  });
}

class WeeklyBurnTrend {
  final int id;
  final String dayName;
  final double activityCals;
  final double exerciseCals;
  final double goalCals;

  WeeklyBurnTrend({
    required this.id,
    required this.dayName,
    required this.activityCals,
    required this.exerciseCals,
    required this.goalCals,
  });

  double get totalCals => activityCals + exerciseCals;
}

// --- MAIN CALORIES BURNED DASHBOARD ---

class CaloriesBurnedDashboard extends StatefulWidget {
  const CaloriesBurnedDashboard({super.key});

  @override
  State<CaloriesBurnedDashboard> createState() => CaloriesBurnedDashboardState();
}

class CaloriesBurnedDashboardState extends State<CaloriesBurnedDashboard> {
  double dailyBurnGoal = 2800.0;

  // Base non-exercise calories (BMR + light walking/standing)
  double baseActivityCalories = 1850.0;

  List<CalorieLogItem> todaysWorkouts =[
    CalorieLogItem(
      id: 1,
      title: 'Morning Jog',
      calories: 320,
      durationMinutes: 30,
      category: BurnCategory.exercise,
      time: '07:00 AM',
      icon: Icons.directions_run_rounded,
      color: Colors.orangeAccent,
    ),
    CalorieLogItem(
      id: 2,
      title: 'Active Commute & Walking',
      calories: 150,
      durationMinutes: 45,
      category: BurnCategory.activity,
      time: '09:00 AM',
      icon: Icons.directions_walk_rounded,
      color: Colors.blueAccent,
    ),
  ];

  double calculateExerciseCalories() {
    return todaysWorkouts
        .where((log) => log.category == BurnCategory.exercise)
        .fold(0.0, (sum, log) => sum + log.calories);
  }

  double calculateActivityCalories() {
    double loggedActivity = todaysWorkouts
        .where((log) => log.category == BurnCategory.activity)
        .fold(0.0, (sum, log) => sum + log.calories);
    return baseActivityCalories + loggedActivity;
  }

  Future<void> navigateToLogExercise() async {
    final newWorkout = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LogExerciseScreen()),
    );

    if (newWorkout != null && newWorkout is CalorieLogItem) {
      setState(() {
        todaysWorkouts.insert(0, newWorkout);
      });

    }
  }

  @override
  Widget build(BuildContext context) {
    double exerciseCals = calculateExerciseCalories();
    double activityCals = calculateActivityCalories();
    double totalBurned = exerciseCals + activityCals;

    double progress = totalBurned / dailyBurnGoal;
    if (progress > 1.0) progress = 1.0;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Calories Burned',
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
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            // Daily Burn Summary Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors:[Colors.deepOrangeAccent, Colors.orangeAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow:[
                  BoxShadow(
                    color: Colors.deepOrangeAccent.withValues(alpha: 0.3),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children:[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const[
                      Text(
                        'Total Burn Today',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      Icon(Icons.local_fire_department_rounded, color: Colors.white, size: 28),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children:[
                      SizedBox(
                        width: 120,
                        height: 120,
                        child: Stack(
                          alignment: Alignment.center,
                          children:[
                            SizedBox(
                              width: 120,
                              height: 120,
                              child: TweenAnimationBuilder<double>(
                                tween: Tween<double>(begin: 0, end: progress),
                                duration: const Duration(milliseconds: 1200),
                                curve: Curves.easeOutCubic,
                                builder: (context, value, child) {
                                  return CircularProgressIndicator(
                                    value: value,
                                    strokeWidth: 10,
                                    backgroundColor: Colors.white.withValues(alpha: 0.2),
                                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                                    strokeCap: StrokeCap.round,
                                  );
                                },
                              ),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children:[
                                Text(
                                  '${totalBurned.toInt()}',
                                  style: const TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                const Text(
                                  'kcal',
                                  style: TextStyle(fontSize: 14, color: Colors.white70, fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:[
                            Text(
                              'Goal: ${dailyBurnGoal.toInt()} kcal',
                              style: const TextStyle(
                                fontSize: 15,
                                color: Colors.white70,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children:[
                                  const Icon(Icons.check_circle_outline, color: Colors.white, size: 16),
                                  const SizedBox(width: 6),
                                  Text(
                                    '${(progress * 100).toInt()}% Achieved',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fade().scale(curve: Curves.easeOutBack, duration: 600.ms),
            const SizedBox(height: 30),

            // Breakdown Grid (Activity vs Exercise)
            const Text(
              'Burn Breakdown',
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
                  child: BreakdownCard(
                    title: 'Activity Cals',
                    calories: activityCals,
                    icon: Icons.directions_walk_rounded,
                    color: Colors.blueAccent,
                  ).animate().fade(delay: 300.ms).slideY(begin: 0.1),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: BreakdownCard(
                    title: 'Exercise Cals',
                    calories: exerciseCals,
                    icon: Icons.fitness_center_rounded,
                    color: Colors.deepPurpleAccent,
                  ).animate().fade(delay: 400.ms).slideY(begin: 0.1),
                ),
              ],
            ),
            const SizedBox(height: 30),

            // Log Exercise Button
            Center(
              child: ElevatedButton.icon(
                onPressed: navigateToLogExercise,
                icon: const Icon(Icons.add_circle_outline, color: Colors.white),
                label: const Text('Log New Workout', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrangeAccent,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                  elevation: 5,
                  shadowColor: Colors.deepOrangeAccent.withValues(alpha: 0.4),
                ),
              ).animate().fade(delay: 500.ms).slideY(begin: 0.2),
            ),
            const SizedBox(height: 30),

            // Navigation Cards
            const Text(
              'Insights & Logs',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 600.ms).slideX(begin: -0.1),
            const SizedBox(height: 16),

            BurnNavigationCard(
              title: 'Weekly Burn Trends',
              subtitle: 'Analyze your activity and exercise history',
              icon: Icons.bar_chart_rounded,
              iconColor: Colors.teal,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const WeeklyBurnTrendsScreen()),
                );
              },
            ).animate().fade(delay: 700.ms).slideY(begin: 0.1),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class BreakdownCard extends StatelessWidget {
  final String title;
  final double calories;
  final IconData icon;
  final Color color;

  const BreakdownCard({
    super.key,
    required this.title,
    required this.calories,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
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
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 16),
          Text(
            '${calories.toInt()}',
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class BurnNavigationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const BurnNavigationCard({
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
        padding: const EdgeInsets.all(20),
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

// --- SCREEN 2: EXERCISE LOG ---

class LogExerciseScreen extends StatefulWidget {
  const LogExerciseScreen({super.key});

  @override
  State<LogExerciseScreen> createState() => LogExerciseScreenState();
}

class LogExerciseScreenState extends State<LogExerciseScreen> {
  // Pre-defined exercise types for quick logging
  final List<CalorieLogItem> predefinedWorkouts =[
    CalorieLogItem(id: 1, title: 'Cycling', calories: 400, durationMinutes: 45, category: BurnCategory.exercise, time: 'Now', icon: Icons.directions_bike_rounded, color: Colors.teal),
    CalorieLogItem(id: 2, title: 'HIIT Training', calories: 500, durationMinutes: 30, category: BurnCategory.exercise, time: 'Now', icon: Icons.timer_rounded, color: Colors.redAccent),
    CalorieLogItem(id: 3, title: 'Weightlifting', calories: 250, durationMinutes: 60, category: BurnCategory.exercise, time: 'Now', icon: Icons.fitness_center_rounded, color: Colors.deepPurpleAccent),
    CalorieLogItem(id: 4, title: 'Swimming', calories: 350, durationMinutes: 40, category: BurnCategory.exercise, time: 'Now', icon: Icons.pool_rounded, color: Colors.lightBlue),
    CalorieLogItem(id: 5, title: 'Yoga', calories: 150, durationMinutes: 45, category: BurnCategory.exercise, time: 'Now', icon: Icons.self_improvement_rounded, color: Colors.green),
  ];

  void addWorkout(CalorieLogItem workout) {
    // Modify ID and time for the returning item
    CalorieLogItem loggedItem = CalorieLogItem(
      id: DateTime.now().millisecondsSinceEpoch,
      title: workout.title,
      calories: workout.calories,
      durationMinutes: workout.durationMinutes,
      category: workout.category,
      time: 'Just Now',
      icon: workout.icon,
      color: workout.color,
    );
    Navigator.pop(context, loggedItem);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Log Workout',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            const Text(
              'Quick Add Common Exercises',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade().slideX(begin: -0.1),
            const SizedBox(height: 16),

            ...List.generate(predefinedWorkouts.length, (index) {
              final workout = predefinedWorkouts[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(16),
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
                child: Row(
                  children:[
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: workout.color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(workout.icon, color: workout.color, size: 28),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children:[
                          Text(
                            workout.title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${workout.durationMinutes} mins • Approx. ${workout.calories.toInt()} kcal',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade600,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => addWorkout(workout),
                      icon: const Icon(Icons.add_circle_rounded),
                      color: workout.color,
                      iconSize: 32,
                    ),
                  ],
                ),
              ).animate().fade(delay: (100 * index).ms).slideY(begin: 0.1);
            }),

            const SizedBox(height: 20),

            // Custom Log Option
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors:[Colors.deepOrangeAccent.withValues(alpha: 0.1), Colors.orangeAccent.withValues(alpha: 0.05)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.deepOrangeAccent.withValues(alpha: 0.2)),
              ),
              child: Row(
                children:[
                  const Icon(Icons.tune_rounded, color: Colors.deepOrangeAccent, size: 32),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const[
                        Text(
                          'Custom Workout',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Input your own duration and calories burned.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded, color: Colors.deepOrangeAccent, size: 16),
                ],
              ),
            ).animate().fade(delay: 600.ms).slideY(begin: 0.1),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 3: WEEKLY BURN TRENDS ---

class WeeklyBurnTrendsScreen extends StatefulWidget {
  const WeeklyBurnTrendsScreen({super.key});

  @override
  State<WeeklyBurnTrendsScreen> createState() => WeeklyBurnTrendsScreenState();
}

class WeeklyBurnTrendsScreenState extends State<WeeklyBurnTrendsScreen> {
  final List<WeeklyBurnTrend> weeklyLogs =[
    WeeklyBurnTrend(id: 0, dayName: 'Mon', activityCals: 1900, exerciseCals: 400, goalCals: 2800),
    WeeklyBurnTrend(id: 1, dayName: 'Tue', activityCals: 1850, exerciseCals: 600, goalCals: 2800),
    WeeklyBurnTrend(id: 2, dayName: 'Wed', activityCals: 2100, exerciseCals: 0, goalCals: 2800),
    WeeklyBurnTrend(id: 3, dayName: 'Thu', activityCals: 1800, exerciseCals: 800, goalCals: 2800),
    WeeklyBurnTrend(id: 4, dayName: 'Fri', activityCals: 2200, exerciseCals: 300, goalCals: 2800),
    WeeklyBurnTrend(id: 5, dayName: 'Sat', activityCals: 2500, exerciseCals: 500, goalCals: 2800),
    WeeklyBurnTrend(id: 6, dayName: 'Sun', activityCals: 1700, exerciseCals: 200, goalCals: 2800),
  ];

  @override
  Widget build(BuildContext context) {
    double totalWeekBurn = weeklyLogs.fold(0, (sum, item) => sum + item.totalCals);
    double avgDailyBurn = totalWeekBurn / weeklyLogs.length;
    int goalMetDays = weeklyLogs.where((item) => item.totalCals >= item.goalCals).length;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Burn Trends',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            // Stacked Bar Chart Card
            Container(
              height: 400,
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
                  const Text(
                    'Daily Calorie Burn',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children:[
                      buildChartLegend('Activity', Colors.blueAccent),
                      buildChartLegend('Exercise', Colors.deepPurpleAccent),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 4000,
                        barTouchData: BarTouchData(
                          enabled: true,
                          touchTooltipData: BarTouchTooltipData(
                            getTooltipItem: (group, groupIndex, rod, rodIndex) {
                              return BarTooltipItem(
                                'Total: ${rod.toY.toInt()} kcal',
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
                                    weeklyLogs[value.toInt()].dayName,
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
                          horizontalInterval: 1000,
                          getDrawingHorizontalLine: (value) => FlLine(
                            color: Colors.grey.withValues(alpha: 0.1),
                            strokeWidth: 1,
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        extraLinesData: ExtraLinesData(
                          horizontalLines:[
                            HorizontalLine(
                              y: 2800, // Goal Line
                              color: Colors.deepOrangeAccent.withValues(alpha: 0.8),
                              strokeWidth: 2,
                              dashArray:[5, 5],
                              label: HorizontalLineLabel(
                                show: true,
                                labelResolver: (_) => 'Goal',
                                style: const TextStyle(color: Colors.deepOrangeAccent, fontWeight: FontWeight.bold, fontSize: 10),
                                alignment: Alignment.topRight,
                              ),
                            ),
                          ],
                        ),
                        barGroups: weeklyLogs.map((data) {
                          return BarChartGroupData(
                            x: data.id,
                            barRods:[
                              BarChartRodData(
                                toY: data.totalCals,
                                width: 20,
                                borderRadius: BorderRadius.circular(6),
                                rodStackItems:[
                                  BarChartRodStackItem(0, data.activityCals, Colors.blueAccent),
                                  BarChartRodStackItem(data.activityCals, data.activityCals + data.exerciseCals, Colors.deepPurpleAccent),
                                ],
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

            const Text(
              'Averages & Insights',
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
                  child: buildInsightCard(
                    'Avg. Daily Burn',
                    '${avgDailyBurn.toInt()} kcal',
                    Icons.analytics_rounded,
                    Colors.orangeAccent,
                  ).animate().fade(delay: 300.ms).slideY(begin: 0.1),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildInsightCard(
                    'Goals Reached',
                    '$goalMetDays / 7 Days',
                    Icons.emoji_events_rounded,
                    Colors.teal,
                  ).animate().fade(delay: 400.ms).slideY(begin: 0.1),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Highlight Card
            Container(
              padding: const EdgeInsets.all(24),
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
              child: Row(
                children:[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.deepOrangeAccent.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.whatshot_rounded, color: Colors.deepOrangeAccent, size: 32),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const[
                        Text(
                          'Most Active Day',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Saturday was your best day! You burned 3,000 kcal through heavy activity and exercise.',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fade(delay: 500.ms).slideY(begin: 0.1),
          ],
        ),
      ),
    );
  }

  Widget buildInsightCard(String title, String value, IconData icon, Color color) {
    return Container(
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
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildChartLegend(String label, Color color) {
    return Row(
      children:[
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
}