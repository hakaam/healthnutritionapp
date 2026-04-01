import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS & DATA MODELS ---

enum SleepQuality { excellent, good, fair, poor }

class SleepDailyRecord {
  final int id;
  final String dayName;
  final double hoursSlept;
  final double sleepGoal;
  SleepQuality quality;

  SleepDailyRecord({
    required this.id,
    required this.dayName,
    required this.hoursSlept,
    required this.sleepGoal,
    required this.quality,
  });
}

class SleepHistoryLog {
  final String date;
  final double duration;
  final SleepQuality quality;
  final String notes;

  SleepHistoryLog({
    required this.date,
    required this.duration,
    required this.quality,
    required this.notes,
  });
}

// --- MAIN SLEEP TRACKER DASHBOARD ---

class SleepTrackerDashboard extends StatefulWidget {
  const SleepTrackerDashboard({super.key});

  @override
  State<SleepTrackerDashboard> createState() => SleepTrackerDashboardState();
}

class SleepTrackerDashboardState extends State<SleepTrackerDashboard> {
  double dailySleepGoal = 8.0;
  double currentSleepToLog = 6.5;
  double loggedSleep = 0.0;
  bool isLogged = false;

  void saveSleepLog() {
    setState(() {
      loggedSleep = currentSleepToLog;
      isLogged = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Sleep logged successfully!'),
        backgroundColor: Colors.indigoAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void resetLog() {
    setState(() {
      loggedSleep = 0.0;
      isLogged = false;
      currentSleepToLog = 6.5;
    });
  }

  @override
  Widget build(BuildContext context) {
    double progress = loggedSleep > 0 ? (loggedSleep / dailySleepGoal) : 0.0;
    if (progress > 1.0) progress = 1.0;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Sleep Tracker',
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
              'Good Morning!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ).animate().fade().slideY(begin: -0.2),
            const SizedBox(height: 12),

            // Progress Circular Card (Main Display)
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
                      color: Colors.indigo.withValues(alpha: 0.1),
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
                        duration: const Duration(milliseconds: 1000),
                        curve: Curves.easeOutCubic,
                        builder: (context, value, child) {
                          return CircularProgressIndicator(
                            value: value,
                            strokeWidth: 16,
                            backgroundColor: Colors.grey.withValues(alpha: 0.15),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Colors.indigoAccent,
                            ),
                            strokeCap: StrokeCap.round,
                          );
                        },
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children:[
                        Icon(
                          isLogged ? Icons.nights_stay_rounded : Icons.bedtime_rounded,
                          color: Colors.indigoAccent,
                          size: 40,
                        ).animate(target: isLogged ? 1 : 0)
                            .tint(color: Colors.deepPurpleAccent).scale(),
                        const SizedBox(height: 8),
                        Text(
                          isLogged ? '${loggedSleep.toStringAsFixed(1)} hr' : 'Log Sleep',
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        Text(
                          'Goal: ${dailySleepGoal.toInt()} hr',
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

            // Sleep Input Slider Card
            if (!isLogged) ...[
              const Text(
                'How much did you sleep?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ).animate().fade(delay: 200.ms).slideX(begin: -0.1),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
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
                  children:[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children:[
                        Text(
                          '${currentSleepToLog.toStringAsFixed(1)} Hours',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.indigoAccent,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: saveSleepLog,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigoAccent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: const Text('Save', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Slider(
                      value: currentSleepToLog,
                      min: 0,
                      max: 12,
                      divisions: 24,
                      activeColor: Colors.indigoAccent,
                      inactiveColor: Colors.indigoAccent.withValues(alpha: 0.1),
                      onChanged: (value) {
                        setState(() {
                          currentSleepToLog = value;
                        });
                      },
                    ),
                  ],
                ),
              ).animate().fade(delay: 300.ms).slideY(begin: 0.1),
            ] else ...[
              Center(
                child: TextButton.icon(
                  onPressed: resetLog,
                  icon: const Icon(Icons.refresh, color: Colors.indigo),
                  label: const Text('Update Today\'s Sleep', style: TextStyle(color: Colors.indigo, fontWeight: FontWeight.bold)),
                ).animate().fade().scale(),
              ),
            ],

            const SizedBox(height: 12),

            // Navigation Options
            const Text(
              'Sleep Insights',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 400.ms).slideX(begin: -0.1),
            const SizedBox(height: 10),

            SleepNavigationCard(
              title: 'Sleep Quality & History',
              subtitle: 'Rate and view your past sleep',
              icon: Icons.history_edu_rounded,
              iconColor: Colors.deepPurpleAccent,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SleepHistoryScreen()),
                );
              },
            ).animate().fade(delay: 500.ms).slideY(begin: 0.1),
            const SizedBox(height: 12),

            SleepNavigationCard(
              title: 'Weekly Sleep Report',
              subtitle: 'Analyze your sleep patterns',
              icon: Icons.bar_chart_rounded,
              iconColor: Colors.teal,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const WeeklySleepReportScreen(),
                  ),
                );
              },
            ).animate().fade(delay: 600.ms).slideY(begin: 0.1),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class SleepNavigationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const SleepNavigationCard({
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
            const Icon(Icons.arrow_forward_ios_rounded,
                color: Colors.grey, size: 16),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 2: SLEEP QUALITY & HISTORY ---

class SleepHistoryScreen extends StatefulWidget {
  const SleepHistoryScreen({super.key});

  @override
  State<SleepHistoryScreen> createState() => SleepHistoryScreenState();
}

class SleepHistoryScreenState extends State<SleepHistoryScreen> {
  SleepQuality currentRating = SleepQuality.good;

  // Dummy historical data
  final List<SleepHistoryLog> historyData =[
    SleepHistoryLog(date: 'Yesterday', duration: 7.5, quality: SleepQuality.excellent, notes: 'Felt very rested'),
    SleepHistoryLog(date: '10 Mar 2026', duration: 6.0, quality: SleepQuality.fair, notes: 'Woke up twice'),
    SleepHistoryLog(date: '09 Mar 2026', duration: 5.5, quality: SleepQuality.poor, notes: 'Stayed up late working'),
    SleepHistoryLog(date: '08 Mar 2026', duration: 8.2, quality: SleepQuality.excellent, notes: 'Slept through the night'),
    SleepHistoryLog(date: '07 Mar 2026', duration: 7.0, quality: SleepQuality.good, notes: 'Normal sleep'),
    SleepHistoryLog(date: '06 Mar 2026', duration: 6.5, quality: SleepQuality.fair, notes: 'A bit restless'),
  ];

  Color getQualityColor(SleepQuality quality) {
    switch (quality) {
      case SleepQuality.excellent: return Colors.teal;
      case SleepQuality.good: return Colors.blueAccent;
      case SleepQuality.fair: return Colors.orangeAccent;
      case SleepQuality.poor: return Colors.redAccent;
    }
  }

  IconData getQualityIcon(SleepQuality quality) {
    switch (quality) {
      case SleepQuality.excellent: return Icons.sentiment_very_satisfied_rounded;
      case SleepQuality.good: return Icons.sentiment_satisfied_rounded;
      case SleepQuality.fair: return Icons.sentiment_neutral_rounded;
      case SleepQuality.poor: return Icons.sentiment_very_dissatisfied_rounded;
    }
  }

  String getQualityName(SleepQuality quality) {
    switch (quality) {
      case SleepQuality.excellent: return "Excellent";
      case SleepQuality.good: return "Good";
      case SleepQuality.fair: return "Fair";
      case SleepQuality.poor: return "Poor";
    }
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
          'Quality & History',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            // Rate Last Night's Sleep Card
            const Text(
              'Rate Last Night\'s Sleep',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade().slideX(begin: -0.1),
            const SizedBox(height: 12),
            Container(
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
                children:[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: SleepQuality.values.map((quality) {
                      bool isSelected = currentRating == quality;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            currentRating = quality;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: isSelected ? getQualityColor(quality).withValues(alpha: 0.15) : Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: isSelected ? getQualityColor(quality) : Colors.grey.withValues(alpha: 0.2),
                              width: 2,
                            ),
                          ),
                          child: Column(
                            children:[
                              Icon(
                                getQualityIcon(quality),
                                color: isSelected ? getQualityColor(quality) : Colors.grey,
                                size: 36,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                getQualityName(quality),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  color: isSelected ? getQualityColor(quality) : Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ).animate().fade(delay: 200.ms).slideY(begin: 0.1),
            const SizedBox(height: 30),

            const Text(
              'Past Sleep Logs',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 300.ms).slideX(begin: -0.1),
            const SizedBox(height: 16),

            // History List
            ...List.generate(historyData.length, (index) {
              final log = historyData[index];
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
                        color: getQualityColor(log.quality).withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        getQualityIcon(log.quality),
                        color: getQualityColor(log.quality),
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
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
                            log.notes,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children:[
                        Text(
                          '${log.duration}h',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.indigoAccent,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          getQualityName(log.quality),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: getQualityColor(log.quality),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ).animate().fade(delay: (400 + (index * 100)).ms).slideX(begin: 0.1);
            }),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 3: WEEKLY SLEEP REPORT ---

class WeeklySleepReportScreen extends StatefulWidget {
  const WeeklySleepReportScreen({super.key});

  @override
  State<WeeklySleepReportScreen> createState() => WeeklySleepReportScreenState();
}

class WeeklySleepReportScreenState extends State<WeeklySleepReportScreen> {
  final List<SleepDailyRecord> weeklyData =[
    SleepDailyRecord(id: 0, dayName: 'Mon', hoursSlept: 6.5, sleepGoal: 8.0, quality: SleepQuality.fair),
    SleepDailyRecord(id: 1, dayName: 'Tue', hoursSlept: 7.0, sleepGoal: 8.0, quality: SleepQuality.good),
    SleepDailyRecord(id: 2, dayName: 'Wed', hoursSlept: 5.5, sleepGoal: 8.0, quality: SleepQuality.poor),
    SleepDailyRecord(id: 3, dayName: 'Thu', hoursSlept: 8.2, sleepGoal: 8.0, quality: SleepQuality.excellent),
    SleepDailyRecord(id: 4, dayName: 'Fri', hoursSlept: 6.0, sleepGoal: 8.0, quality: SleepQuality.fair),
    SleepDailyRecord(id: 5, dayName: 'Sat', hoursSlept: 9.0, sleepGoal: 8.0, quality: SleepQuality.excellent),
    SleepDailyRecord(id: 6, dayName: 'Sun', hoursSlept: 7.5, sleepGoal: 8.0, quality: SleepQuality.good),
  ];

  @override
  Widget build(BuildContext context) {
    double totalSleep = weeklyData.fold(0, (sum, item) => sum + item.hoursSlept);
    double avgSleep = totalSleep / weeklyData.length;
    int daysGoalMet = weeklyData.where((item) => item.hoursSlept >= item.sleepGoal).length;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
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
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            // Bar Chart Card
            Container(
              height: 320,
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:[
                      const Text(
                        'Sleep Duration',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.deepPurpleAccent.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Goal: 8h',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurpleAccent,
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
                        maxY: 12,
                        barTouchData: BarTouchData(
                          enabled: true,
                          touchTooltipData: BarTouchTooltipData(
                            getTooltipItem: (group, groupIndex, rod, rodIndex) {
                              return BarTooltipItem(
                                '${rod.toY} hrs',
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
                              reservedSize: 30,
                              interval: 3,
                              getTitlesWidget: (value, meta) {
                                return Text(
                                  value.toInt().toString(),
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
                          horizontalInterval: 3,
                          getDrawingHorizontalLine: (value) => FlLine(
                            color: Colors.grey.withValues(alpha: 0.1),
                            strokeWidth: 1,
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        extraLinesData: ExtraLinesData(
                          horizontalLines:[
                            HorizontalLine(
                              y: 8.0,
                              color: Colors.deepPurpleAccent.withValues(alpha: 0.5),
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
                                toY: data.hoursSlept,
                                color: data.hoursSlept >= data.sleepGoal
                                    ? Colors.indigoAccent
                                    : Colors.lightBlue.withValues(alpha: 0.6),
                                width: 16,
                                borderRadius: BorderRadius.circular(6),
                                backDrawRodData: BackgroundBarChartRodData(
                                  show: true,
                                  toY: 12,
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
              'Weekly Overview',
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
                  child: SleepStatCard(
                    title: 'Avg. Sleep',
                    value: '${avgSleep.toStringAsFixed(1)}h',
                    icon: Icons.access_time_filled_rounded,
                    color: Colors.indigoAccent,
                  ).animate().fade(delay: 300.ms).slideY(begin: 0.1),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SleepStatCard(
                    title: 'Goals Met',
                    value: '$daysGoalMet Days',
                    icon: Icons.task_alt_rounded,
                    color: Colors.teal,
                  ).animate().fade(delay: 400.ms).slideY(begin: 0.1),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Insight Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.deepPurpleAccent.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.deepPurpleAccent.withValues(alpha: 0.1)),
              ),
              child: Row(
                children:[
                  const Icon(Icons.tips_and_updates_rounded, color: Colors.deepPurpleAccent, size: 30),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:[
                        const Text(
                          'Sleep Insight',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Your average sleep is slightly below the 8h goal. Try setting a strict bedtime on weekdays to catch up!',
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
            ).animate().fade(delay: 500.ms).slideY(begin: 0.1),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class SleepStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const SleepStatCard({
    super.key,
    required this.title,
    required this.value,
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
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade500,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}