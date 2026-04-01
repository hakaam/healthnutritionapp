import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

// --- DATA MODELS & DUMMY DATA ---

enum FilterRange { week, month, year, all }

class WeightLog {
  final DateTime date;
  final double weight;
  final String note;

  WeightLog({required this.date, required this.weight, this.note = ''});
}

class AppColors {
  static const Color primary = Color(0xFF6366F1);
  static const Color secondary = Color(0xFF14B8A6);
  static const Color background = Color(0xFFF8FAFC);
  static const Color textDark = Color(0xFF0F172A);
  static const Color textLight = Color(0xFF64748B);
  static const Color cardColor = Colors.white;
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
}

class DummyData {
  static double goalWeight = 70.0;
  static double currentWeight = 76.2;

  static List<WeightLog> getHistory() {
    DateTime now = DateTime.now();
    return [
      WeightLog(date: now, weight: 76.2, note: "Morning weigh-in"),
      WeightLog(date: now.subtract(const Duration(days: 2)), weight: 76.5, note: "After gym"),
      WeightLog(date: now.subtract(const Duration(days: 5)), weight: 77.1, note: "Feeling heavy"),
      WeightLog(date: now.subtract(const Duration(days: 7)), weight: 77.8, note: "Start of week"),
      WeightLog(date: now.subtract(const Duration(days: 10)), weight: 78.0, note: ""),
      WeightLog(date: now.subtract(const Duration(days: 14)), weight: 78.5, note: "Cheat day weekend"),
      WeightLog(date: now.subtract(const Duration(days: 18)), weight: 79.2, note: ""),
      WeightLog(date: now.subtract(const Duration(days: 21)), weight: 80.1, note: "Started diet"),
      WeightLog(date: now.subtract(const Duration(days: 25)), weight: 80.5, note: ""),
      WeightLog(date: now.subtract(const Duration(days: 30)), weight: 81.0, note: "Initial weight"),
    ];
  }
}

// --- SCREEN 1: DASHBOARD ---

class WeightTrackerDashboard extends StatefulWidget {
  const WeightTrackerDashboard({super.key});

  @override
  WeightTrackerDashboardState createState() => WeightTrackerDashboardState();
}

class WeightTrackerDashboardState extends State<WeightTrackerDashboard> {
  final List<WeightLog> logs = DummyData.getHistory();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildHeader(),
              const SizedBox(height: 12),
              buildProgressSummaryCard(),
              const SizedBox(height: 7),
              buildSectionTitle("Progress Chart", onSeeAll: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const WeightHistoryScreen()));
              }),
              const SizedBox(height: 8),
              buildChartCard(),
              const SizedBox(height: 12),
              buildWeeklyComparison(),
              const SizedBox(height: 40),
              buildLogButton(context),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        BackButton(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Weight Tracker",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "Keep pushing towards your goal!",
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textLight,
              ),
            ),
          ],
        ),
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: const DecorationImage(
              image: NetworkImage("https://randomuser.me/api/portraits/men/11.jpg"),
              fit: BoxFit.cover,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
        ),
      ],
    ).animate().fade(duration: 500.ms).slideX(begin: -0.1);
  }

  Widget buildProgressSummaryCard() {
    double progress = (81.0 - DummyData.currentWeight) / (81.0 - DummyData.goalWeight);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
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
                  Text(
                    "Current Weight",
                    style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "${DummyData.currentWeight}",
                        style: const TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                      ),
                      const Padding(
                        padding: EdgeInsets.only(bottom: 6.0, left: 4.0),
                        child: Text("kg", style: TextStyle(color: Colors.white, fontSize: 16)),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Text(
                      "Goal",
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 12),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${DummyData.goalWeight} kg",
                      style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.secondary),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Start: 81.0 kg", style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 12)),
              Text("${(progress * 100).toStringAsFixed(1)}% Completed", style: const TextStyle(color: AppColors.secondary, fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          )
        ],
      ),
    ).animate().fade(duration: 500.ms, delay: 100.ms).slideY(begin: 0.1);
  }

  Widget buildSectionTitle(String title, {VoidCallback? onSeeAll}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textDark),
        ),
        if (onSeeAll != null)
          GestureDetector(
            onTap: onSeeAll,
            child: const Text(
              "See History",
              style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
            ),
          ),
      ],
    ).animate().fade(duration: 500.ms, delay: 200.ms);
  }

  Widget buildChartCard() {
    List<FlSpot> spots = logs.reversed.toList().asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value.weight);
    }).toList();

    return Container(
      height: 220,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.textDark.withValues(alpha: 0.03),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  if (value.toInt() >= 0 && value.toInt() < logs.length) {
                    DateTime date = logs.reversed.toList()[value.toInt()].date;
                    if (value.toInt() % 3 == 0) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Text(DateFormat('d MMM').format(date), style: TextStyle(color: AppColors.textLight, fontSize: 10)),
                      );
                    }
                  }
                  return const SizedBox();
                },
              ),
            ),
          ),
          borderData: FlBorderData(show: false),
          minY: 75,
          maxY: 82,
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: AppColors.primary,
              barWidth: 4,
              isStrokeCapRound: true,
              dotData: FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: AppColors.primary.withValues(alpha: 0.1),
              ),
            ),
          ],
        ),
      ),
    ).animate().fade(duration: 500.ms, delay: 300.ms).scale(begin: const Offset(0.9, 0.9));
  }

  Widget buildWeeklyComparison() {
    return Row(
      children: [
        Expanded(child: buildComparisonCard("Last Week", "77.8 kg", false)),
        const SizedBox(width: 16),
        Expanded(child: buildComparisonCard("This Week", "76.2 kg", true, difference: "-1.6 kg")),
      ],
    ).animate().fade(duration: 500.ms, delay: 400.ms).slideY(begin: 0.1);
  }

  Widget buildComparisonCard(String title, String weight, bool isHighlight, {String? difference}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isHighlight ? AppColors.secondary.withValues(alpha: 0.1) : AppColors.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: isHighlight ? Border.all(color: AppColors.secondary.withValues(alpha: 0.5), width: 1) : null,
        boxShadow: [
          if (!isHighlight)
            BoxShadow(
              color: AppColors.textDark.withValues(alpha: 0.03),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: AppColors.textLight, fontSize: 13)),
          const SizedBox(height: 8),
          Text(weight, style: const TextStyle(color: AppColors.textDark, fontSize: 22, fontWeight: FontWeight.bold)),
          if (difference != null) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.secondary.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.arrow_downward, color: AppColors.secondary, size: 12),
                  const SizedBox(width: 4),
                  Text(difference, style: const TextStyle(color: AppColors.secondary, fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              ),
            )
          ]
        ],
      ),
    );
  }

  Widget buildLogButton(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => const WeightLogEntryScreen()));
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: const Center(
          child: Text(
            "Log New Weight",
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 0.5),
          ),
        ),
      ),
    ).animate().fade(duration: 500.ms, delay: 500.ms).slideY(begin: 0.2);
  }
}

// --- SCREEN 2: LOG ENTRY ---

class WeightLogEntryScreen extends StatefulWidget {
  const WeightLogEntryScreen({super.key});

  @override
  WeightLogEntryScreenState createState() => WeightLogEntryScreenState();
}

class WeightLogEntryScreenState extends State<WeightLogEntryScreen> {
  double selectedWeight = DummyData.currentWeight;
  double targetGoal = DummyData.goalWeight;
  TextEditingController noteController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: BackButton(),
        title: const Text("Log Weight", style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            buildWeightDial(),
            const SizedBox(height: 12),
            buildDateSelector(),
            const SizedBox(height: 10),
            buildGoalSetter(),
            const SizedBox(height: 10),
            buildNoteInput(),
            const SizedBox(height: 12),
            buildSaveButton(context),
          ],
        ),
      ),
    );
  }

  Widget buildWeightDial() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: AppColors.textDark.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text("Current Weight", style: TextStyle(color: AppColors.textLight, fontSize: 16)),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                selectedWeight.toStringAsFixed(1),
                style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
              const SizedBox(width: 8),
              const Text("kg", style: TextStyle(fontSize: 24, color: AppColors.textLight, fontWeight: FontWeight.w500)),
            ],
          ),
          const SizedBox(height: 30),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColors.primary,
              inactiveTrackColor: AppColors.primary.withValues(alpha: 0.1),
              trackHeight: 12.0,
              thumbColor: Colors.white,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 16.0),
              overlayColor: AppColors.primary.withValues(alpha: 0.2),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 28.0),
            ),
            child: Slider(
              value: selectedWeight,
              min: 40.0,
              max: 150.0,
              divisions: 1100,
              onChanged: (value) {
                setState(() {
                  selectedWeight = value;
                });
              },
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              buildAdjustButton(Icons.remove, () => setState(() => selectedWeight -= 0.1)),
              buildAdjustButton(Icons.add, () => setState(() => selectedWeight += 0.1)),
            ],
          )
        ],
      ),
    ).animate().fade().slideY(begin: 0.1);
  }

  Widget buildAdjustButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.textLight.withValues(alpha: 0.2)),
        ),
        child: Icon(icon, color: AppColors.textDark),
      ),
    );
  }

  Widget buildDateSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.textLight.withValues(alpha: 0.1)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.calendar_month, color: AppColors.secondary),
              ),
              const SizedBox(width: 16),
              const Text("Today", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textDark)),
            ],
          ),
          Text(
            DateFormat('dd MMM yyyy').format(DateTime.now()),
            style: const TextStyle(color: AppColors.textLight, fontSize: 14),
          ),
        ],
      ),
    ).animate().fade(delay: 100.ms).slideY(begin: 0.1);
  }

  Widget buildGoalSetter() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.textLight.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Weight Goal", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textDark)),
              Text("${targetGoal.toStringAsFixed(1)} kg", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primary)),
            ],
          ),
          const SizedBox(height: 10),
          Slider(
            value: targetGoal,
            min: 40.0,
            max: 100.0,
            activeColor: AppColors.secondary,
            inactiveColor: AppColors.secondary.withValues(alpha: 0.2),
            onChanged: (val) {
              setState(() {
                targetGoal = val;
              });
            },
          )
        ],
      ),
    ).animate().fade(delay: 200.ms).slideY(begin: 0.1);
  }

  Widget buildNoteInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.textLight.withValues(alpha: 0.1)),
      ),
      child: TextField(
        controller: noteController,
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: "Add a note (e.g., After workout)",
          hintStyle: TextStyle(color: AppColors.textLight),
          icon: Icon(Icons.edit_note, color: AppColors.textLight),
        ),
      ),
    ).animate().fade(delay: 300.ms).slideY(begin: 0.1);
  }

  Widget buildSaveButton(BuildContext context) {
    return InkWell(
      onTap: () {
        // Dummy save action
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Weight logged successfully!", style: TextStyle(color: Colors.white)), backgroundColor: AppColors.success),
        );
        Navigator.pop(context);
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: const Center(
          child: Text(
            "Save Entry",
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    ).animate().fade(delay: 400.ms).slideY(begin: 0.2);
  }
}

// --- SCREEN 3: HISTORY ---

class WeightHistoryScreen extends StatefulWidget {
  const WeightHistoryScreen({super.key});

  @override
  WeightHistoryScreenState createState() => WeightHistoryScreenState();
}

class WeightHistoryScreenState extends State<WeightHistoryScreen> {
  final List<WeightLog> logs = DummyData.getHistory();
  FilterRange currentFilter = FilterRange.all;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: BackButton(),
        title: const Text("History", style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          buildFilters(),
          const SizedBox(height: 6),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              itemCount: logs.length,
              itemBuilder: (context, index) {
                return buildHistoryCard(index).animate().fade(delay: (index * 50).ms).slideX(begin: 0.1);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildFilters() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: FilterRange.values.map((filter) {
          bool isSelected = currentFilter == filter;
          return GestureDetector(
            onTap: () {
              setState(() {
                currentFilter = filter;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.cardColor,
                borderRadius: BorderRadius.circular(20),
                boxShadow: isSelected
                    ? [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 4))]
                    : [],
              ),
              child: Text(
                filter.name.toUpperCase(),
                style: TextStyle(
                  color: isSelected ? Colors.white : AppColors.textLight,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  fontSize: 12,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    ).animate().fade().slideY(begin: -0.1);
  }

  Widget buildHistoryCard(int index) {
    WeightLog currentLog = logs[index];
    double difference = 0.0;

    if (index < logs.length - 1) {
      difference = currentLog.weight - logs[index + 1].weight;
    }

    bool isLoss = difference <= 0;
    Color diffColor = isLoss ? AppColors.success : AppColors.error;
    IconData diffIcon = isLoss ? Icons.arrow_downward : Icons.arrow_upward;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.textDark.withValues(alpha: 0.03),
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
              color: AppColors.background,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Text(DateFormat('MMM').format(currentLog.date).toUpperCase(), style: const TextStyle(color: AppColors.textLight, fontSize: 10, fontWeight: FontWeight.bold)),
                Text(DateFormat('dd').format(currentLog.date), style: const TextStyle(color: AppColors.textDark, fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text("${currentLog.weight} kg", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                    const SizedBox(width: 8),
                    if (index < logs.length - 1)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: diffColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          children: [
                            Icon(diffIcon, color: diffColor, size: 12),
                            const SizedBox(width: 2),
                            Text(difference.abs().toStringAsFixed(1), style: TextStyle(color: diffColor, fontSize: 12, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      )
                  ],
                ),
                if (currentLog.note.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(currentLog.note, style: const TextStyle(color: AppColors.textLight, fontSize: 13)),
                ]
              ],
            ),
          ),
          const Icon(Icons.more_vert, color: AppColors.textLight),
        ],
      ),
    );
  }
}