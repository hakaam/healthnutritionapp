import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:async';

// --- ENUMS ---
enum MealCategory { breakfast, snack, lunch, dinner }

// --- DUMMY DATA MODELS ---
class MealLog {
  String id;
  MealCategory category;
  DateTime timeLogged;
  String name;
  IconData icon;

  MealLog({
    required this.id,
    required this.category,
    required this.timeLogged,
    required this.name,
    required this.icon,
  });
}

class MealReminder {
  String id;
  String title;
  TimeOfDay time;
  bool isActive;
  IconData icon;

  MealReminder({
    required this.id,
    required this.title,
    required this.time,
    required this.isActive,
    required this.icon,
  });
}

class IntervalHistory {
  String day;
  double averageHours;

  IntervalHistory({
    required this.day,
    required this.averageHours,
  });
}

class MealTimerDummyData {
  static double targetIntervalHours = 4.0; // Global interval control
  static DateTime lastMealTime = DateTime.now().subtract(const Duration(hours: 2, minutes: 15));

  static DateTime get nextMealTime => lastMealTime.add(Duration(minutes: (targetIntervalHours * 60).toInt()));

  static List<MealLog> todayMeals = [
    MealLog(
      id: '1',
      category: MealCategory.breakfast,
      timeLogged: DateTime.now().subtract(const Duration(hours: 6, minutes: 30)),
      name: 'Oatmeal & Coffee',
      icon: Icons.free_breakfast_rounded,
    ),
    MealLog(
      id: '2',
      category: MealCategory.snack,
      timeLogged: lastMealTime,
      name: 'Protein Shake',
      icon: Icons.local_drink_rounded,
    ),
  ];

  static List<MealReminder> reminders = [
    MealReminder(id: 'r1', title: 'Breakfast Time', time: const TimeOfDay(hour: 8, minute: 0), isActive: true, icon: Icons.wb_twilight_rounded),
    MealReminder(id: 'r2', title: 'Mid-Day Snack', time: const TimeOfDay(hour: 11, minute: 30), isActive: true, icon: Icons.apple_rounded),
    MealReminder(id: 'r3', title: 'Lunch Hour', time: const TimeOfDay(hour: 13, minute: 30), isActive: true, icon: Icons.lunch_dining_rounded),
    MealReminder(id: 'r4', title: 'Dinner', time: const TimeOfDay(hour: 19, minute: 0), isActive: false, icon: Icons.dinner_dining_rounded),
  ];

  static List<IntervalHistory> weeklyIntervals = [
    IntervalHistory(day: 'Mon', averageHours: 4.2),
    IntervalHistory(day: 'Tue', averageHours: 3.8),
    IntervalHistory(day: 'Wed', averageHours: 4.5),
    IntervalHistory(day: 'Thu', averageHours: 4.0),
    IntervalHistory(day: 'Fri', averageHours: 3.5),
    IntervalHistory(day: 'Sat', averageHours: 5.0),
    IntervalHistory(day: 'Sun', averageHours: 4.1),
  ];
}

// --- SCREEN 1: MEAL TIMER DASHBOARD ---
class MealTimerDashboardScreen extends StatefulWidget {
  const MealTimerDashboardScreen({super.key});

  @override
  State<MealTimerDashboardScreen> createState() => MealTimerDashboardScreenState();
}

class MealTimerDashboardScreenState extends State<MealTimerDashboardScreen> {
  final Color primaryColor = const Color(0xFF0D9488); // Teal
  final Color bgColor = const Color(0xFFF5F7FA);

  Timer? countdownTimer;
  Duration timeLeft = Duration.zero;
  double progressPercent = 0.0;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    countdownTimer?.cancel();
    super.dispose();
  }

  void startTimer() {
    updateTimer(); // Initial call
    countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      updateTimer();
    });
  }

  void updateTimer() {
    final now = DateTime.now();
    final next = MealTimerDummyData.nextMealTime;
    final totalDuration = next.difference(MealTimerDummyData.lastMealTime).inSeconds;

    setState(() {
      if (now.isBefore(next)) {
        timeLeft = next.difference(now);
        final elapsed = now.difference(MealTimerDummyData.lastMealTime).inSeconds;
        progressPercent = (elapsed / totalDuration).clamp(0.0, 1.0);
      } else {
        timeLeft = Duration.zero;
        progressPercent = 1.0;
      }
    });
  }

  void logMeal() {
    setState(() {
      MealTimerDummyData.todayMeals.insert(
        0,
        MealLog(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          category: MealCategory.lunch,
          timeLogged: DateTime.now(),
          name: 'Logged Meal',
          icon: Icons.restaurant_rounded,
        ),
      );
      MealTimerDummyData.lastMealTime = DateTime.now();
      updateTimer();
    });
  }

  String formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(d.inHours);
    final minutes = twoDigits(d.inMinutes.remainder(60));
    final seconds = twoDigits(d.inSeconds.remainder(60));
    return "$hours:$minutes:$seconds";
  }

  String formatTime(DateTime time) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final period = time.hour >= 12 ? 'PM' : 'AM';
    final hour = time.hour > 12 ? time.hour - 12 : (time.hour == 0 ? 12 : time.hour);
    return "${twoDigits(hour)}:${twoDigits(time.minute)} $period";
  }

  void refresh() {
    setState(() {
      updateTimer();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: const Text(
          'Meal Timer',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 24),
        ).animate().fade(duration: 400.ms).slideX(),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundImage: const NetworkImage('https://randomuser.me/api/portraits/men/11.jpg'),
              backgroundColor: primaryColor.withValues(alpha: 0.1),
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
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 20, offset: const Offset(0, 10))
                ],
              ),
              child: Column(
                children: [
                  const Text('Time Until Next Meal', style: TextStyle(fontSize: 18, color: Colors.grey, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 30),
                  SizedBox(
                    height: 220,
                    width: 220,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          height: 220,
                          width: 220,
                          child: CircularProgressIndicator(
                            value: progressPercent,
                            strokeWidth: 16,
                            backgroundColor: bgColor,
                            color: progressPercent >= 1.0 ? const Color(0xFFF59E0B) : primaryColor,
                            strokeCap: StrokeCap.round,
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              timeLeft.inSeconds > 0 ? formatDuration(timeLeft) : "Eat Now!",
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: progressPercent >= 1.0 ? const Color(0xFFF59E0B) : Colors.black87,
                              ),
                            ),
                            if (timeLeft.inSeconds > 0)
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(
                                  'Scheduled: ${formatTime(MealTimerDummyData.nextMealTime)}',
                                  style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w600),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ).animate().scale(duration: 500.ms, curve: Curves.easeOutBack),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: 200,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: logMeal,
                      icon: const Icon(Icons.restaurant_rounded, color: Colors.white),
                      label: const Text('I Just Ate', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 5,
                        shadowColor: primaryColor.withValues(alpha: 0.4),
                      ),
                    ),
                  ).animate().fade(delay: 400.ms).slideY(begin: 0.2, end: 0),
                ],
              ),
            ).animate().fade().slideY(begin: -0.1, end: 0),

            const SizedBox(height: 11),
            Row(
              children: [
                Expanded(
                  child: buildActionCard(
                    context: context,
                    title: 'Reminders',
                    icon: Icons.notifications_active_rounded,
                    color: const Color(0xFF3B82F6),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const MealRemindersScreen()));
                    },
                  ).animate().fade(delay: 200.ms).slideX(begin: -0.1, end: 0),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildActionCard(
                    context: context,
                    title: 'Intervals',
                    icon: Icons.tune_rounded,
                    color: const Color(0xFF8B5CF6),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const IntervalControlScreen())).then((_) => refresh());
                    },
                  ).animate().fade(delay: 300.ms).slideX(begin: 0.1, end: 0),
                ),
              ],
            ),

            const SizedBox(height: 11),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Today\'s Meals', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
            ).animate().fade(delay: 400.ms),
            const SizedBox(height: 9),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: MealTimerDummyData.todayMeals.length,
              itemBuilder: (context, index) {
                final meal = MealTimerDummyData.todayMeals[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: primaryColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(meal.icon, color: primaryColor, size: 28),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(meal.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                            const SizedBox(height: 4),
                            Text(formatTime(meal.timeLogged), style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(12)),
                        child: Text(
                          meal.category.toString().split('.').last.toUpperCase(),
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey.shade700),
                        ),
                      )
                    ],
                  ),
                ).animate().fade(delay: Duration(milliseconds: 500 + (100 * index))).slideX();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildActionCard({required BuildContext context, required String title, required IconData icon, required Color color, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 2: EATING REMINDERS ---
class MealRemindersScreen extends StatefulWidget {
  const MealRemindersScreen({super.key});

  @override
  State<MealRemindersScreen> createState() => MealRemindersScreenState();
}

class MealRemindersScreenState extends State<MealRemindersScreen> {
  final Color primaryColor = const Color(0xFF3B82F6); // Blue for reminders
  final Color bgColor = const Color(0xFFF5F7FA);

  void toggleReminder(int index, bool value) {
    setState(() {
      MealTimerDummyData.reminders[index].isActive = value;
    });
  }

  String formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text('Eating Reminders', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: MealTimerDummyData.reminders.length,
        itemBuilder: (context, index) {
          final reminder = MealTimerDummyData.reminders[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: reminder.isActive ? primaryColor.withValues(alpha: 0.1) : bgColor,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(reminder.icon, color: reminder.isActive ? primaryColor : Colors.grey, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(reminder.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
                      const SizedBox(height: 4),
                      Text(formatTime(reminder.time), style: TextStyle(fontSize: 16, color: reminder.isActive ? primaryColor : Colors.grey, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                Switch(
                  value: reminder.isActive,
                  onChanged: (val) => toggleReminder(index, val),
                  activeThumbColor: Colors.white,
                  activeTrackColor: primaryColor,
                  inactiveTrackColor: Colors.grey.withValues(alpha: 0.3),
                  inactiveThumbColor: Colors.white,
                ),
              ],
            ),
          ).animate().fade(delay: Duration(milliseconds: 100 * index)).slideX();
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: primaryColor,
        onPressed: () {
          // Dummy add action
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Add custom reminder pressed')),
          );
        },
        child: const Icon(Icons.add_rounded, color: Colors.white),
      ).animate().scale(delay: 500.ms),
    );
  }
}

// --- SCREEN 3: INTERVAL CONTROL ---
class IntervalControlScreen extends StatefulWidget {
  const IntervalControlScreen({super.key});

  @override
  State<IntervalControlScreen> createState() => IntervalControlScreenState();
}

class IntervalControlScreenState extends State<IntervalControlScreen> {
  final Color primaryColor = const Color(0xFF8B5CF6); // Purple for intervals
  final Color bgColor = const Color(0xFFF5F7FA);

  void increaseInterval() {
    setState(() {
      if (MealTimerDummyData.targetIntervalHours < 8.0) {
        MealTimerDummyData.targetIntervalHours += 0.5;
      }
    });
  }

  void decreaseInterval() {
    setState(() {
      if (MealTimerDummyData.targetIntervalHours > 2.0) {
        MealTimerDummyData.targetIntervalHours -= 0.5;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text('Interval Control', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryColor, primaryColor.withValues(alpha: 0.8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(color: primaryColor.withValues(alpha: 0.3), blurRadius: 15, offset: const Offset(0, 8))
                ],
              ),
              child: Column(
                children: [
                  const Text('Target Meal Interval', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                        child: IconButton(
                          icon: const Icon(Icons.remove_rounded, color: Colors.white),
                          onPressed: decreaseInterval,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Column(
                          children: [
                            Text(
                              MealTimerDummyData.targetIntervalHours.toStringAsFixed(1),
                              style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold, height: 1.0),
                            ),
                            const Text('Hours', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                        child: IconButton(
                          icon: const Icon(Icons.add_rounded, color: Colors.white),
                          onPressed: increaseInterval,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fade().slideY(begin: -0.1, end: 0),

            const SizedBox(height: 40),
            const Text('Average Intervals (Last 7 Days)', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87))
                .animate().fade(delay: 200.ms),
            const SizedBox(height: 16),

            Container(
              height: 300,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 15, offset: const Offset(0, 5))
                ],
              ),
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 8.0,
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (value) {
                      if (value == MealTimerDummyData.targetIntervalHours) {
                        return FlLine(color: primaryColor, strokeWidth: 2, dashArray: [5, 5]);
                      }
                      return FlLine(color: Colors.grey.withValues(alpha: 0.1), strokeWidth: 1);
                    },
                  ),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              MealTimerDummyData.weeklyIntervals[value.toInt()].day,
                              style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12),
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
                          return Text('${value.toInt()}h', style: const TextStyle(color: Colors.grey, fontSize: 12));
                        },
                      ),
                    ),
                  ),
                  barGroups: MealTimerDummyData.weeklyIntervals.asMap().entries.map((entry) {
                    return BarChartGroupData(
                      x: entry.key,
                      barRods: [
                        BarChartRodData(
                          toY: entry.value.averageHours,
                          color: entry.value.averageHours > MealTimerDummyData.targetIntervalHours + 1.0
                              ? const Color(0xFFEF4444) // Too long (Red)
                              : entry.value.averageHours < MealTimerDummyData.targetIntervalHours - 1.0
                              ? const Color(0xFFF59E0B) // Too short (Amber)
                              : const Color(0xFF10B981), // Perfect (Green)
                          width: 16,
                          borderRadius: const BorderRadius.only(topLeft: Radius.circular(6), topRight: Radius.circular(6)),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            toY: 8.0,
                            color: bgColor,
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ).animate().fade(delay: 300.ms).scale(),

            const SizedBox(height: 30),
            Row(
              children: [
                Container(width: 12, height: 12, decoration: const BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle)),
                const SizedBox(width: 8),
                const Text('Optimal', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                const SizedBox(width: 16),
                Container(width: 12, height: 12, decoration: const BoxDecoration(color: Color(0xFFF59E0B), shape: BoxShape.circle)),
                const SizedBox(width: 8),
                const Text('Too Short', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                const SizedBox(width: 16),
                Container(width: 12, height: 12, decoration: const BoxDecoration(color: Color(0xFFEF4444), shape: BoxShape.circle)),
                const SizedBox(width: 8),
                const Text('Too Long', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
              ],
            ).animate().fade(delay: 400.ms),
          ],
        ),
      ),
    );
  }
}