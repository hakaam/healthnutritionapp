import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS & DATA MODELS ---

enum HydrationStatus { excellent, good, needsimprovement, poor }

enum ReminderFrequency { daily, custom, weekends }

class ReminderData {
  String time;
  String title;
  String subtitle;
  bool isEnabled;

  ReminderData({
    required this.time,
    required this.title,
    required this.subtitle,
    required this.isEnabled,
  });
}

class DailyHydrationData {
  final int id;
  final String dayName;
  final double amountDrank;
  final double goal;

  DailyHydrationData({
    required this.id,
    required this.dayName,
    required this.amountDrank,
    required this.goal,
  });
}

// --- MAIN WATER TRACKER DASHBOARD ---

class WaterTrackerDashboard extends StatefulWidget {
  const WaterTrackerDashboard({super.key});

  @override
  State<WaterTrackerDashboard> createState() => WaterTrackerDashboardState();
}

class WaterTrackerDashboardState extends State<WaterTrackerDashboard> {
  double dailyGoal = 3000.0; // 3000 ml goal
  double currentIntake = 1250.0; // Dummy initial data
  int standardGlassSize = 250;

  void addWater(double amount) {
    setState(() {
      currentIntake += amount;
      if (currentIntake > dailyGoal * 1.5) {
        currentIntake = dailyGoal * 1.5; // Cap at 150% of goal
      }
    });
  }

  void removeWater(double amount) {
    setState(() {
      currentIntake -= amount;
      if (currentIntake < 0) {
        currentIntake = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double progress = currentIntake / dailyGoal;
    if (progress > 1.0) progress = 1.0;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC), // Light attractive background
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Water Tracker',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              radius: 20,
              backgroundImage: const NetworkImage(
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
          children: [
            // Greeting Header
            Text(
              'Stay Hydrated!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ).animate().fade().slideY(begin: -0.2),
            const SizedBox(height: 12),

            // Progress Circular Card
            Center(
              child: Container(
                width: 280,
                height: 280,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueAccent.withValues(alpha: 0.1),
                      blurRadius: 20,
                      spreadRadius: 5,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 240,
                      height: 240,
                      child: TweenAnimationBuilder<double>(
                        tween: Tween<double>(begin: 0, end: progress),
                        duration: const Duration(milliseconds: 800),
                        curve: Curves.easeInOut,
                        builder: (context, value, child) {
                          return CircularProgressIndicator(
                            value: value,
                            strokeWidth: 16,
                            backgroundColor: Colors.grey.withValues(
                              alpha: 0.15,
                            ),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Colors.blueAccent,
                            ),
                            strokeCap: StrokeCap.round,
                          );
                        },
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                              Icons.water_drop_rounded,
                              color: Colors.blueAccent,
                              size: 40,
                            )
                            .animate(
                              onPlay: (controller) => controller.repeat(),
                            )
                            .shimmer(
                              duration: 2000.ms,
                              color: Colors.lightBlueAccent,
                            ),
                        const SizedBox(height: 8),
                        Text(
                          '${currentIntake.toInt()} ml',
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        Text(
                          'of ${dailyGoal.toInt()} ml',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey.shade500,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().scale(duration: 600.ms, curve: Curves.easeOutBack),
            ),
            const SizedBox(height: 12),

            // Add Water Controls (Glass Counter)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                WaterActionButton(
                  icon: Icons.remove,
                  label: '-$standardGlassSize ml',
                  onTap: () => removeWater(standardGlassSize.toDouble()),
                  color: Colors.redAccent,
                ),
                WaterActionButton(
                  icon: Icons.add,
                  label: '+$standardGlassSize ml',
                  onTap: () => addWater(standardGlassSize.toDouble()),
                  color: Colors.blueAccent,
                  isPrimary: true,
                ),
                WaterActionButton(
                  icon: Icons.local_drink,
                  label: '+500 ml',
                  onTap: () => addWater(500.0),
                  color: Colors.teal,
                ),
              ],
            ).animate().fade(delay: 200.ms).slideY(begin: 0.2),
            const SizedBox(height: 8),

            // Navigation Cards
            Text(
              'Activity & Settings',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 300.ms).slideX(begin: -0.1),
            const SizedBox(height: 8),

            NavigationCard(
              title: 'Reminder Notifications',
              subtitle: 'Manage your daily hydration alerts',
              icon: Icons.notifications_active_rounded,
              iconColor: Colors.orangeAccent,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const WaterRemindersScreen(),
                  ),
                );
              },
            ).animate().fade(delay: 400.ms).slideY(begin: 0.1),
            const SizedBox(height: 8),

            NavigationCard(
              title: 'Weekly Hydration Report',
              subtitle: 'Check your progress and statistics',
              icon: Icons.bar_chart_rounded,
              iconColor: Colors.deepPurpleAccent,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const WeeklyHydrationReportScreen(),
                  ),
                );
              },
            ).animate().fade(delay: 500.ms).slideY(begin: 0.1),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class WaterActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;
  final bool isPrimary;

  const WaterActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    required this.color,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(isPrimary ? 20 : 16),
            decoration: BoxDecoration(
              color: isPrimary ? color : Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.2),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: isPrimary ? Colors.white : color,
              size: isPrimary ? 32 : 24,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}

class NavigationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const NavigationCard({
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
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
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
                    subtitle,
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.grey,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 2: REMINDERS NOTIFICATIONS ---

class WaterRemindersScreen extends StatefulWidget {
  const WaterRemindersScreen({super.key});

  @override
  State<WaterRemindersScreen> createState() => WaterRemindersScreenState();
}

class WaterRemindersScreenState extends State<WaterRemindersScreen> {
  List<ReminderData> reminders = [
    ReminderData(
      time: "08:00 AM",
      title: "Wake up & Hydrate",
      subtitle: "Start your day fresh with a glass of water",
      isEnabled: true,
    ),
    ReminderData(
      time: "10:30 AM",
      title: "Morning Boost",
      subtitle: "Keep your energy levels up",
      isEnabled: true,
    ),
    ReminderData(
      time: "01:00 PM",
      title: "Lunch Time Hydration",
      subtitle: "Drink water 30 mins before lunch",
      isEnabled: false,
    ),
    ReminderData(
      time: "04:30 PM",
      title: "Afternoon Refresh",
      subtitle: "Beat the afternoon slump",
      isEnabled: true,
    ),
    ReminderData(
      time: "08:00 PM",
      title: "Evening Wind Down",
      subtitle: "Stay hydrated after dinner",
      isEnabled: true,
    ),
    ReminderData(
      time: "10:00 PM",
      title: "Bedtime Sips",
      subtitle: "A small amount before sleeping",
      isEnabled: false,
    ),
  ];

  void toggleReminder(int index, bool value) {
    setState(() {
      reminders[index].isEnabled = value;
    });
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
          'Reminders',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        itemCount: reminders.length,
        itemBuilder: (context, index) {
          final reminder = reminders[index];
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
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
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: reminder.isEnabled
                        ? Colors.blueAccent.withValues(alpha: 0.1)
                        : Colors.grey.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.alarm,
                    color: reminder.isEnabled ? Colors.blueAccent : Colors.grey,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reminder.time,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: reminder.isEnabled
                              ? Colors.black87
                              : Colors.grey,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        reminder.title,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        reminder.subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch.adaptive(
                  value: reminder.isEnabled,
                  activeTrackColor: Colors.blueAccent,
                  onChanged: (val) => toggleReminder(index, val),
                ),
              ],
            ),
          ).animate().fade(delay: (index * 100).ms).slideX(begin: 0.1);
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Dummy action for new reminder
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Add Custom Reminder clicked!')),
          );
        },
        backgroundColor: Colors.blueAccent,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Add Reminder',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ).animate().scale(delay: 500.ms),
    );
  }
}

// --- SCREEN 3: WEEKLY HYDRATION REPORT ---

class WeeklyHydrationReportScreen extends StatefulWidget {
  const WeeklyHydrationReportScreen({super.key});

  @override
  State<WeeklyHydrationReportScreen> createState() =>
      WeeklyHydrationReportScreenState();
}

class WeeklyHydrationReportScreenState
    extends State<WeeklyHydrationReportScreen> {
  final List<DailyHydrationData> weeklyData = [
    DailyHydrationData(id: 0, dayName: 'Mon', amountDrank: 2500, goal: 3000),
    DailyHydrationData(id: 1, dayName: 'Tue', amountDrank: 3100, goal: 3000),
    DailyHydrationData(id: 2, dayName: 'Wed', amountDrank: 2800, goal: 3000),
    DailyHydrationData(id: 3, dayName: 'Thu', amountDrank: 3500, goal: 3000),
    DailyHydrationData(id: 4, dayName: 'Fri', amountDrank: 1500, goal: 3000),
    DailyHydrationData(id: 5, dayName: 'Sat', amountDrank: 3000, goal: 3000),
    DailyHydrationData(id: 6, dayName: 'Sun', amountDrank: 2100, goal: 3000),
  ];

  @override
  Widget build(BuildContext context) {
    double totalIntake = weeklyData.fold(
      0,
      (sum, item) => sum + item.amountDrank,
    );
    double avgIntake = totalIntake / weeklyData.length;
    int goalMetDays = weeklyData
        .where((item) => item.amountDrank >= item.goal)
        .length;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Weekly Report',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bar Chart Card
            Container(
              height: 340,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hydration Overview',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 3),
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
                                '${rod.toY.toInt()} ml',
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
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          rightTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                        ),
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: false,
                          getDrawingHorizontalLine: (value) => FlLine(
                            color: Colors.grey.withValues(alpha: 0.1),
                            strokeWidth: 1,
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        barGroups: weeklyData.map((data) {
                          return BarChartGroupData(
                            x: data.id,
                            barRods: [
                              BarChartRodData(
                                toY: data.amountDrank,
                                color: data.amountDrank >= data.goal
                                    ? Colors.blueAccent
                                    : Colors.lightBlue.withValues(alpha: 0.5),
                                width: 16,
                                borderRadius: BorderRadius.circular(6),
                                backDrawRodData: BackgroundBarChartRodData(
                                  show: true,
                                  toY: 4000,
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
            const SizedBox(height: 8),

            // Statistics Grid
            const Text(
              'Weekly Insights',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms).slideX(begin: -0.1),
            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: StatCard(
                    title: 'Avg. Intake',
                    value: '${avgIntake.toInt()} ml',
                    icon: Icons.stacked_bar_chart_rounded,
                    color: Colors.orangeAccent,
                  ).animate().fade(delay: 300.ms).slideY(begin: 0.1),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: StatCard(
                    title: 'Goals Met',
                    value: '$goalMetDays Days',
                    icon: Icons.emoji_events_rounded,
                    color: Colors.teal,
                  ).animate().fade(delay: 400.ms).slideY(begin: 0.1),
                ),
              ],
            ),
            const SizedBox(height: 10),
            StatCard(
              title: 'Total Weekly Hydration',
              value: '${totalIntake.toInt()} ml',
              icon: Icons.water_drop,
              color: Colors.blueAccent,
              isFullWidth: true,
            ).animate().fade(delay: 500.ms).slideY(begin: 0.1),
            const SizedBox(height: 10),

            // Tips Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blueAccent.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.blueAccent.withValues(alpha: 0.1),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.lightbulb_outline,
                    color: Colors.blueAccent,
                    size: 30,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Hydration Tip',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'You missed your goal on Friday. Try setting an extra reminder in the afternoon to stay on track!',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade700,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fade(delay: 600.ms).slideY(begin: 0.1),
          ],
        ),
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final bool isFullWidth;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.isFullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade500,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
