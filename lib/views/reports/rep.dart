import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// --- Modern Light Theme Constants ---
const Color bgLight = Color(0xFFF8FAFC); // Very light slate background
const Color cardWhite = Colors.white;
const Color textDark = Color(0xFF0F172A); // Slate 900
const Color textGrey = Color(0xFF64748B); // Slate 500
const Color borderLight = Color(0xFFE2E8F0); // Slate 200

// Vibrant, modern metric colors
const Color colorSteps = Color(0xFFFF8A00);
const Color colorSleep = Color(0xFF6366F1); // Indigo
const Color colorHeart = Color(0xFFFF4757);
const Color colorExercise = Color(0xFF10B981); // Emerald
const Color colorCalories = Color(0xFFFF7A45);
const Color colorWater = Color(0xFF0EA5E9); // Sky blue
const Color colorCycling = Color(0xFF8B5CF6); // Violet

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums ---
enum ReportMetric { steps, sleep, heart, exercise, calories, water, cycling }
enum TimeFilter { daily, weekly, monthly }
enum SleepQuality { poor, fair, good, excellent }

// ============================================================================
// SCREEN 1: REPORT DASHBOARD (MAIN SCREEN)
// ============================================================================

class ReportScreenqaaa extends StatefulWidget {
  const ReportScreenqaaa({super.key});

  @override
  State<ReportScreenqaaa> createState() => ReportScreenqaaaState();
}

class ReportScreenqaaaState extends State<ReportScreenqaaa> {
  int _dailySteps = 7500;
  int _waterIntake = 1250;
  double _sleepHours = 7.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: bgLight,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ),
        title: const Text(
          'Health Summary',
          style: TextStyle(color: textDark, fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: -0.5),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
        actions:[
          _buildAppBarAction(Icons.calendar_month_rounded, 200),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: cardWhite, width: 2),
              boxShadow:[
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                )
              ],
            ),
            child: const CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(profileImageUrl),
            ),
          ).animate().fadeIn(delay: 300.ms).scale(),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left Column
            Expanded(
              child: Column(
                children:[
                  _buildStepsCard(),
                  _buildExerciseCard(),
                  _buildWaterCard(),
                ],
              ),
            ),
            const SizedBox(width: 14),
            // Right Column
            Expanded(
              child: Column(
                children:[
                  _buildSleepCard(),
                  _buildHeartCard(),
                  _buildCaloriesCard(),
                  _buildCyclingCard(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBarAction(IconData icon, int delay) {
    return Container(
      margin: const EdgeInsets.all(8.0),
      padding: const EdgeInsets.all(10.0),
      decoration: BoxDecoration(
        color: cardWhite,
        shape: BoxShape.circle,
        boxShadow:[
          BoxShadow(
            color: const Color(0xFF94A3B8).withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Icon(icon, color: textDark, size: 20),
    ).animate().fadeIn(delay: delay.ms).scale();
  }

  Widget _buildCardContainer({required Widget child, required int delay, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18.0),
        width: double.infinity,
        decoration: BoxDecoration(
          color: cardWhite,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white, width: 2),
          boxShadow:[
            BoxShadow(
              color: const Color(0xFF94A3B8).withValues(alpha: 0.12),
              blurRadius: 24,
              offset: const Offset(0, 8),
            )
          ],
        ),
        child: child,
      ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.1),
    );
  }

  Widget _buildCardHeader(IconData icon, String title, Color color, int delay) {
    return Row(
      children:[
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: FaIcon(icon, color: color, size: 16),
        ).animate().scale(delay: delay.ms),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(color: textDark, fontSize: 15, fontWeight: FontWeight.w700, letterSpacing: -0.3),
        ).animate().fadeIn(delay: (delay + 50).ms).slideX(),
      ],
    );
  }

  Widget _buildStepsCard() {
    return _buildCardContainer(
      delay: 100,
      onTap: () async {
        final updated = await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => StepsDetailScreen(currentSteps: _dailySteps)),
        );
        if (updated != null && updated is int) setState(() => _dailySteps = updated);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          _buildCardHeader(FontAwesomeIcons.shoePrints, 'Steps', colorSteps, 150),
          const SizedBox(height: 24),
          Center(
            child: SizedBox(
              width: 130,
              height: 130,
              child: Stack(
                alignment: Alignment.center,
                children:[
                  CustomPaint(
                    size: const Size(130, 130),
                    painter: DashedCirclePainter(color: colorSteps.withValues(alpha: 0.2)),
                  ).animate().fadeIn(delay: 200.ms).rotate(duration: 1000.ms, curve: Curves.easeOut),
                  SizedBox(
                    width: 104,
                    height: 104,
                    child: CircularProgressIndicator(
                      value: 1.0,
                      strokeWidth: 10,
                      color: colorSteps.withValues(alpha: 0.1),
                    ),
                  ),
                  SizedBox(
                    width: 104,
                    height: 104,
                    child: CircularProgressIndicator(
                      value: (_dailySteps / 10000).clamp(0.0, 1.0),
                      strokeWidth: 10,
                      backgroundColor: Colors.transparent,
                      color: colorSteps,
                      strokeCap: StrokeCap.round,
                    ).animate().scaleXY(delay: 300.ms, duration: 800.ms, curve: Curves.easeOutBack),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:[
                      Text(
                        '$_dailySteps',
                        style: const TextStyle(color: textDark, fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: -0.5),
                      ).animate().fadeIn(delay: 400.ms),
                      const Text(
                        'Steps',
                        style: TextStyle(color: textGrey, fontSize: 12, fontWeight: FontWeight.w500),
                      ).animate().fadeIn(delay: 450.ms),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSleepCard() {
    return _buildCardContainer(
      delay: 200,
      onTap: () async {
        final updated = await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SleepDetailScreen(currentHours: _sleepHours)),
        );
        if (updated != null && updated is double) setState(() => _sleepHours = updated);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          _buildCardHeader(FontAwesomeIcons.moon, 'Sleep', colorSleep, 250),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children:[
              Text('${_sleepHours.floor()}', style: const TextStyle(color: textDark, fontSize: 32, fontWeight: FontWeight.w900)).animate().fadeIn(delay: 300.ms).slideX(),
              const Text('h ', style: TextStyle(color: textGrey, fontSize: 16, fontWeight: FontWeight.w600)).animate().fadeIn(delay: 350.ms),
              Text('${((_sleepHours % 1) * 60).round()}', style: const TextStyle(color: textDark, fontSize: 32, fontWeight: FontWeight.w900)).animate().fadeIn(delay: 400.ms).slideX(),
              const Text('m', style: TextStyle(color: textGrey, fontSize: 16, fontWeight: FontWeight.w600)).animate().fadeIn(delay: 450.ms),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeartCard() {
    return _buildCardContainer(
      delay: 300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          _buildCardHeader(FontAwesomeIcons.heartPulse, 'Heart Rate', colorHeart, 350),
          const SizedBox(height: 20),
          SizedBox(
            height: 60,
            child: LineChart(
              LineChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData:[
                  LineChartBarData(
                    spots: const[
                      FlSpot(0, 3), FlSpot(1, 4), FlSpot(2, 3.5), FlSpot(3, 4.5),
                      FlSpot(4, 5.5), FlSpot(5, 4.5), FlSpot(6, 5), FlSpot(7, 4.5),
                      FlSpot(8, 7), FlSpot(9, 5.5), FlSpot(10, 5.5),
                    ],
                    isCurved: true,
                    color: colorHeart,
                    barWidth: 3,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show: true,
                      checkToShowDot: (spot, barData) => spot.x == 8,
                      getDotPainter: (spot, percent, barData, index) => FlDotCirclePainter(
                        radius: 5,
                        color: cardWhite,
                        strokeWidth: 3,
                        strokeColor: colorHeart,
                      ),
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        colors:[
                          colorHeart.withValues(alpha: 0.2),
                          colorHeart.withValues(alpha: 0.0),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 400.ms).scaleY(alignment: Alignment.bottomCenter, duration: 800.ms),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children:[
              const Text('109', style: TextStyle(color: textDark, fontSize: 28, fontWeight: FontWeight.w900)).animate().fadeIn(delay: 500.ms).slideY(),
              const SizedBox(width: 4),
              const Text('bpm', style: TextStyle(color: textGrey, fontSize: 14, fontWeight: FontWeight.w600)).animate().fadeIn(delay: 550.ms),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseCard() {
    return _buildCardContainer(
      delay: 400,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          _buildCardHeader(FontAwesomeIcons.personRunning, 'Exercise', colorExercise, 450),
          const SizedBox(height: 24),
          SizedBox(
            height: 70,
            child: BarChart(
              BarChartData(
                alignment: BarChartAlignment.spaceBetween,
                maxY: 10,
                barTouchData: BarTouchData(enabled: false),
                titlesData: const FlTitlesData(show: false),
                gridData: const FlGridData(show: false),
                borderData: FlBorderData(show: false),
                barGroups:[
                  _makeBar(0, 6, true), _makeBar(1, 3, true), _makeBar(2, 0, false),
                  _makeBar(3, 0, false), _makeBar(4, 0, false), _makeBar(5, 4, true),
                  _makeBar(6, 6, true), _makeBar(7, 4, true), _makeBar(8, 0, false),
                  _makeBar(9, 0, false), _makeBar(10, 2, true), _makeBar(11, 0, false),
                ],
              ),
            ).animate().fadeIn(delay: 500.ms).scaleY(alignment: Alignment.bottomCenter),
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children:[
              const Text('2', style: TextStyle(color: textDark, fontSize: 28, fontWeight: FontWeight.w900)).animate().fadeIn(delay: 600.ms).slideX(),
              const Text('h ', style: TextStyle(color: textGrey, fontSize: 14, fontWeight: FontWeight.w600)).animate().fadeIn(delay: 650.ms),
              const Text('12', style: TextStyle(color: textDark, fontSize: 28, fontWeight: FontWeight.w900)).animate().fadeIn(delay: 700.ms).slideX(),
              const Text('m', style: TextStyle(color: textGrey, fontSize: 14, fontWeight: FontWeight.w600)).animate().fadeIn(delay: 750.ms),
            ],
          ),
        ],
      ),
    );
  }

  BarChartGroupData _makeBar(int x, double y, bool isActive) {
    return BarChartGroupData(
      x: x,
      barRods:[
        BarChartRodData(
          toY: y == 0 ? 8 : y,
          color: isActive ? colorExercise : bgLight,
          width: 8,
          borderRadius: BorderRadius.circular(6),
        ),
      ],
    );
  }

  Widget _buildCaloriesCard() {
    return _buildCardContainer(
      delay: 500,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          _buildCardHeader(FontAwesomeIcons.fire, 'Calories', colorCalories, 550),
          const SizedBox(height: 16),
          Center(
            child: SizedBox(
              width: 120,
              height: 70,
              child: CustomPaint(
                painter: GaugePainter(progress: 0.6, color: colorCalories),
              ).animate().fadeIn(delay: 600.ms).scaleXY(alignment: Alignment.bottomCenter, duration: 800.ms, curve: Curves.easeOutBack),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Column(
              children:[
                const Text('1,459', style: TextStyle(color: textDark, fontSize: 26, fontWeight: FontWeight.w900)).animate().fadeIn(delay: 700.ms).slideY(),
                const SizedBox(height: 2),
                const Text('From 2,560 kcal', style: TextStyle(color: textGrey, fontSize: 12, fontWeight: FontWeight.w500)).animate().fadeIn(delay: 750.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWaterCard() {
    return _buildCardContainer(
      delay: 600,
      onTap: () async {
        final updated = await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => WaterDetailScreen(currentIntake: _waterIntake)),
        );
        if (updated != null && updated is int) setState(() => _waterIntake = updated);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          _buildCardHeader(FontAwesomeIcons.droplet, 'Hydration', colorWater, 650),
          const SizedBox(height: 20),
          Center(
            child: SizedBox(
              width: 120,
              height: 120,
              child: Stack(
                alignment: Alignment.center,
                children:[
                  CustomPaint(
                    size: const Size(120, 120),
                    painter: WaterWavePainter(color: colorWater, fillLevel: (_waterIntake / 3000).clamp(0.0, 1.0)),
                  ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.2, duration: 1000.ms),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children:[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children:[
                          Text('${_waterIntake / 1000}', style: const TextStyle(color: textDark, fontSize: 26, fontWeight: FontWeight.w900)).animate().fadeIn(delay: 800.ms),
                          const SizedBox(width: 4),
                          const Text('L', style: TextStyle(color: textGrey, fontSize: 14, fontWeight: FontWeight.w600)).animate().fadeIn(delay: 850.ms),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCyclingCard() {
    return _buildCardContainer(
      delay: 700,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          _buildCardHeader(FontAwesomeIcons.personBiking, 'Cycling', colorCycling, 750),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children:[
              const Text('1', style: TextStyle(color: textDark, fontSize: 28, fontWeight: FontWeight.w900)).animate().fadeIn(delay: 800.ms).slideX(),
              const Text('h ', style: TextStyle(color: textGrey, fontSize: 14, fontWeight: FontWeight.w600)).animate().fadeIn(delay: 850.ms),
              const Text('25', style: TextStyle(color: textDark, fontSize: 28, fontWeight: FontWeight.w900)).animate().fadeIn(delay: 900.ms).slideX(),
              const Text('m', style: TextStyle(color: textGrey, fontSize: 14, fontWeight: FontWeight.w600)).animate().fadeIn(delay: 950.ms),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// SCREEN 2: STEPS DETAIL SCREEN
// ============================================================================

class StepsDetailScreen extends StatefulWidget {
  final int currentSteps;
  const StepsDetailScreen({super.key, required this.currentSteps});

  @override
  State<StepsDetailScreen> createState() => StepsDetailScreenState();
}

class StepsDetailScreenState extends State<StepsDetailScreen> {
  TimeFilter _selectedFilter = TimeFilter.weekly;
  late int _steps;
  final Set<int> _expandedLogs = {};

  final List<Map<String, dynamic>> _logs =[
    {'id': 1, 'title': 'Morning Jog', 'steps': 3200, 'duration': '30m', 'cals': 128, 'dist': '2.4 km'},
    {'id': 2, 'title': 'Office Commute', 'steps': 1500, 'duration': '15m', 'cals': 60, 'dist': '1.1 km'},
    {'id': 3, 'title': 'Evening Walk', 'steps': 2800, 'duration': '25m', 'cals': 112, 'dist': '2.1 km'},
  ];

  @override
  void initState() {
    super.initState();
    _steps = widget.currentSteps;
  }

  void _addSimulatedSteps() {
    setState(() {
      _steps += 500;
      _logs.insert(0, {'id': DateTime.now().millisecondsSinceEpoch, 'title': 'Quick Walk', 'steps': 500, 'duration': '5m', 'cals': 20, 'dist': '0.4 km'});
    });
  }

  @override
  Widget build(BuildContext context) {
    double distanceKm = _steps * 0.000762;
    int caloriesBurned = (_steps * 0.04).round();
    int activeMinutes = (_steps * 0.01).round();

    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: bgLight,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () => Navigator.pop(context, _steps),
        ),
        title: const Text('Steps Analysis', style: TextStyle(color: textDark, fontWeight: FontWeight.w800)),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:[
            // Current Progress Card
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(32),
                boxShadow:[BoxShadow(color: const Color(0xFF94A3B8).withValues(alpha: 0.1), blurRadius: 24, offset: const Offset(0, 8))],
              ),
              child: Column(
                children:[
                  const Icon(FontAwesomeIcons.shoePrints, color: colorSteps, size: 40).animate().scale(),
                  const SizedBox(height: 16),
                  Text('$_steps', style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: textDark, letterSpacing: -1)),
                  const Text('Total Steps Today', style: TextStyle(color: textGrey, fontSize: 16, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 24),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: (_steps / 10000).clamp(0.0, 1.0),
                      backgroundColor: colorSteps.withValues(alpha: 0.15),
                      color: colorSteps,
                      minHeight: 12,
                    ),
                  ).animate().scaleX(alignment: Alignment.centerLeft),
                  const SizedBox(height: 12),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:[
                      Text('0', style: TextStyle(color: textGrey, fontSize: 12, fontWeight: FontWeight.w600)),
                      Text('Goal: 10,000 steps', style: TextStyle(color: textGrey, fontSize: 12, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const Divider(height: 32, color: borderLight),
                  // Additional Detailed Data
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children:[
                      _buildSummaryStat(FontAwesomeIcons.route, '${distanceKm.toStringAsFixed(2)} km', 'Distance'),
                      _buildSummaryStat(FontAwesomeIcons.fire, '$caloriesBurned kcal', 'Burned'),
                      _buildSummaryStat(FontAwesomeIcons.stopwatch, '${activeMinutes}m', 'Active'),
                    ],
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1),

            // Filter Toggle
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: borderLight.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children:[
                  _buildFilterTab(TimeFilter.daily, 'Daily'),
                  _buildFilterTab(TimeFilter.weekly, 'Weekly'),
                  _buildFilterTab(TimeFilter.monthly, 'Monthly'),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms),

            // Chart
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(24),
              height: 260,
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(32),
                boxShadow:[BoxShadow(color: const Color(0xFF94A3B8).withValues(alpha: 0.1), blurRadius: 24, offset: const Offset(0, 8))],
              ),
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 12000,
                  barTouchData: BarTouchData(enabled: false),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 4000,
                    getDrawingHorizontalLine: (value) => FlLine(color: borderLight, strokeWidth: 1, dashArray:[4, 4]),
                  ),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (val, meta) {
                          final titles = _selectedFilter == TimeFilter.weekly ?['M', 'T', 'W', 'T', 'F', 'S', 'S'] :['W1', 'W2', 'W3', 'W4'];
                          if (val.toInt() >= titles.length) return const SizedBox.shrink();
                          return Padding(padding: const EdgeInsets.only(top: 12), child: Text(titles[val.toInt()], style: const TextStyle(fontSize: 12, color: textGrey, fontWeight: FontWeight.w600)));
                        },
                      ),
                    ),
                  ),
                  barGroups: List.generate(
                    _selectedFilter == TimeFilter.weekly ? 7 : 4,
                        (index) => BarChartGroupData(
                      x: index,
                      barRods:[
                        BarChartRodData(
                          toY: (_selectedFilter == TimeFilter.weekly ? 4000.0 + (index * 1200) : 8000.0 + (index * 800)).clamp(0.0, 12000.0),
                          color: index == 2 ? colorSteps : colorSteps.withValues(alpha: 0.3),
                          width: 20,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ).animate().scale(delay: 300.ms),

            // Action Button
            Container(
              margin: const EdgeInsets.only(bottom: 24),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorSteps,
                  foregroundColor: cardWhite,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                ),
                icon: const Icon(Icons.add_circle_rounded),
                label: const Text('Log 500 Steps', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                onPressed: _addSimulatedSteps,
              ),
            ).animate().fadeIn(delay: 400.ms),

            // Full Logs Data
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Text('Today\'s Detailed Logs', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: textDark)),
            ),
            ..._logs.map((log) {
              final id = log['id'] as int;
              final isExpanded = _expandedLogs.contains(id);
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: cardWhite,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow:[BoxShadow(color: const Color(0xFF94A3B8).withValues(alpha: 0.08), blurRadius: 16, offset: const Offset(0, 4))],
                ),
                child: Column(
                  children:[
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      leading: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: colorSteps.withValues(alpha: 0.15), shape: BoxShape.circle),
                        child: const Icon(FontAwesomeIcons.personWalking, color: colorSteps, size: 18),
                      ),
                      title: Text(log['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold, color: textDark)),
                      subtitle: Text('${log['steps']} steps', style: const TextStyle(color: textGrey)),
                      trailing: IconButton(
                        icon: Icon(isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down, color: textGrey),
                        onPressed: () {
                          setState(() { if (isExpanded) {
                            _expandedLogs.remove(id);
                          } else {
                            _expandedLogs.add(id);
                          } });
                        },
                      ),
                    ),
                    if (isExpanded)
                      Padding(
                        padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children:[
                            _buildLogDetail(Icons.timer_outlined, log['duration']),
                            _buildLogDetail(Icons.local_fire_department_outlined, '${log['cals']} kcal'),
                            _buildLogDetail(Icons.map_outlined, log['dist']),
                          ],
                        ),
                      ).animate().fadeIn(duration: 200.ms),
                  ],
                ),
              );
            }),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryStat(IconData icon, String value, String label) {
    return Column(
      children:[
        Icon(icon, color: colorSteps, size: 20),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textDark)),
        Text(label, style: const TextStyle(color: textGrey, fontSize: 12)),
      ],
    );
  }

  Widget _buildLogDetail(IconData icon, String value) {
    return Row(
      children:[
        Icon(icon, size: 16, color: textGrey),
        const SizedBox(width: 6),
        Text(value, style: const TextStyle(color: textDark, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildFilterTab(TimeFilter filter, String label) {
    final isSelected = _selectedFilter == filter;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedFilter = filter),
        child: AnimatedContainer(
          duration: 200.ms,
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? cardWhite : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            boxShadow: isSelected ?[BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, 2))] :[],
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? textDark : textGrey,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 3: WATER DETAIL SCREEN
// ============================================================================

class WaterDetailScreen extends StatefulWidget {
  final int currentIntake;
  const WaterDetailScreen({super.key, required this.currentIntake});

  @override
  State<WaterDetailScreen> createState() => WaterDetailScreenState();
}

class WaterDetailScreenState extends State<WaterDetailScreen> {
  late int _water;
  final int _goal = 3000;

  final List<Map<String, dynamic>> _waterLogs =[
    {'time': '08:30 AM', 'amount': 250},
    {'time': '11:00 AM', 'amount': 500},
    {'time': '01:15 PM', 'amount': 250},
    {'time': '03:45 PM', 'amount': 250},
  ];

  @override
  void initState() {
    super.initState();
    _water = widget.currentIntake;
  }

  void _addWater(int amount) {
    setState(() {
      _water += amount;
      final now = DateTime.now();
      String formattedTime = "${now.hour > 12 ? now.hour - 12 : (now.hour == 0 ? 12 : now.hour)}:${now.minute.toString().padLeft(2, '0')} ${now.hour >= 12 ? 'PM' : 'AM'}";
      _waterLogs.insert(0, {'time': formattedTime, 'amount': amount});
    });
  }

  @override
  Widget build(BuildContext context) {
    final fillLevel = (_water / _goal).clamp(0.0, 1.0);

    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: bgLight,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () => Navigator.pop(context, _water),
        ),
        title: const Text('Hydration Hub', style: TextStyle(color: textDark, fontWeight: FontWeight.w800)),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:[
            // Big Wave Container
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(32),
                boxShadow:[BoxShadow(color: const Color(0xFF94A3B8).withValues(alpha: 0.1), blurRadius: 24, offset: const Offset(0, 8))],
              ),
              child: Column(
                children:[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:[
                      const Text('Daily Goal', style: TextStyle(fontSize: 16, color: textGrey, fontWeight: FontWeight.w600)),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(color: colorWater.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                        child: const Text('3.0 L', style: TextStyle(color: colorWater, fontWeight: FontWeight.bold)),
                      )
                    ],
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: 220,
                    height: 220,
                    child: Stack(
                      alignment: Alignment.center,
                      children:[
                        CustomPaint(
                          size: const Size(220, 220),
                          painter: WaterWavePainter(color: colorWater, fillLevel: fillLevel),
                        ).animate(key: ValueKey(_water)).slideY(begin: 0.1, duration: 800.ms, curve: Curves.easeOutBack),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children:[
                            Text(
                              (_water / 1000).toStringAsFixed(2),
                              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: textDark, letterSpacing: -1),
                            ),
                            const Text('Liters', style: TextStyle(color: textGrey, fontSize: 16, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(),

            // Add Buttons
            Row(
              children:[
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(right: 8, bottom: 20),
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: cardWhite,
                        foregroundColor: colorWater,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24), side: BorderSide(color: colorWater.withValues(alpha: 0.3), width: 2)),
                      ),
                      icon: const Icon(Icons.local_drink_outlined),
                      label: const Text('+ 250 ml', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      onPressed: () => _addWater(250),
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(left: 8, bottom: 20),
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorWater,
                        foregroundColor: cardWhite,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                      ),
                      icon: const Icon(Icons.water_drop),
                      label: const Text('+ 500 ml', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      onPressed: () => _addWater(500),
                    ),
                  ),
                ),
              ],
            ).animate().slideY(begin: 0.2, delay: 200.ms),

            // Insight
            Container(
              margin: const EdgeInsets.only(bottom: 24),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: colorWater.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(24)),
              child: Row(
                children:[
                  const Icon(Icons.info_outline, color: colorWater, size: 28),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      fillLevel >= 1.0 ? 'Fantastic! You have reached your daily hydration goal.' : 'Keep hydrating! You need ${((_goal - _water) / 1000).toStringAsFixed(2)}L more to reach today\'s goal.',
                      style: const TextStyle(color: textDark, fontSize: 14, height: 1.5, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 300.ms),

            // Today's Intake Timeline
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Text('Today\'s Intake Timeline', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: textDark)),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 24),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(32),
                boxShadow:[BoxShadow(color: const Color(0xFF94A3B8).withValues(alpha: 0.08), blurRadius: 16, offset: const Offset(0, 4))],
              ),
              child: Column(
                children: _waterLogs.map((log) {
                  return ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: colorWater.withValues(alpha: 0.1), shape: BoxShape.circle),
                      child: const Icon(Icons.water_drop, color: colorWater, size: 20),
                    ),
                    title: Text(log['time'], style: const TextStyle(fontWeight: FontWeight.bold, color: textDark)),
                    trailing: Text('${log['amount']} ml', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: colorWater)),
                  );
                }).toList(),
              ),
            ).animate().slideY(begin: 0.1, delay: 400.ms),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 4: SLEEP DETAIL SCREEN
// ============================================================================

class SleepDetailScreen extends StatefulWidget {
  final double currentHours;
  const SleepDetailScreen({super.key, required this.currentHours});

  @override
  State<SleepDetailScreen> createState() => SleepDetailScreenState();
}

class SleepDetailScreenState extends State<SleepDetailScreen> {
  SleepQuality _quality = SleepQuality.good;

  @override
  Widget build(BuildContext context) {
    int totalMinutes = (widget.currentHours * 60).round();
    int deepMinutes = (totalMinutes * 0.22).round();
    int lightMinutes = (totalMinutes * 0.55).round();
    int remMinutes = (totalMinutes * 0.18).round();
    int awakeMinutes = totalMinutes - deepMinutes - lightMinutes - remMinutes;

    return Scaffold(
      backgroundColor: bgLight,
      appBar: AppBar(
        backgroundColor: bgLight,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () => Navigator.pop(context, widget.currentHours),
        ),
        title: const Text('Sleep Analysis', style: TextStyle(color: textDark, fontWeight: FontWeight.w800)),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:[
            // Top Stats Card
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors:[colorSleep, colorSleep.withValues(alpha: 0.8)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(32),
                boxShadow:[BoxShadow(color: colorSleep.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 10))],
              ),
              child: Column(
                children:[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children:[
                          Text('Total Sleep', style: TextStyle(color: cardWhite.withValues(alpha: 0.8), fontSize: 16, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 4),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children:[
                              Text('${widget.currentHours.floor()}', style: const TextStyle(color: cardWhite, fontSize: 42, fontWeight: FontWeight.w900)),
                              const Text('h ', style: TextStyle(color: cardWhite, fontSize: 20)),
                              Text('${((widget.currentHours % 1) * 60).round()}', style: const TextStyle(color: cardWhite, fontSize: 42, fontWeight: FontWeight.w900)),
                              const Text('m', style: TextStyle(color: cardWhite, fontSize: 20)),
                            ],
                          ),
                        ],
                      ),
                      const Icon(FontAwesomeIcons.moon, color: cardWhite, size: 50).animate().rotate(duration: 2.seconds, curve: Curves.easeInOut),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:[
                      _buildTimeInfo('Bedtime', '11:30 PM'),
                      Container(height: 40, width: 1, color: cardWhite.withValues(alpha: 0.3)),
                      _buildTimeInfo('Wake Up', '07:00 AM'),
                      Container(height: 40, width: 1, color: cardWhite.withValues(alpha: 0.3)),
                      _buildTimeInfo('Efficiency', '92%'),
                    ],
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1),

            // Detailed Sleep Stages
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Text('Sleep Stages Breakdown', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: textDark)),
            ),
            Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(32),
                boxShadow:[BoxShadow(color: const Color(0xFF94A3B8).withValues(alpha: 0.08), blurRadius: 20, offset: const Offset(0, 8))],
              ),
              child: Column(
                children:[
                  // Visual Stacked Bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: SizedBox(
                      height: 20,
                      child: Row(
                        children:[
                          Expanded(flex: deepMinutes, child: Container(color: const Color(0xFF312E81))), // Deep
                          Expanded(flex: lightMinutes, child: Container(color: const Color(0xFF6366F1))), // Light
                          Expanded(flex: remMinutes, child: Container(color: const Color(0xFF38BDF8))), // REM
                          Expanded(flex: awakeMinutes, child: Container(color: const Color(0xFFFACC15))), // Awake
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildStageRow('Deep Sleep', deepMinutes, totalMinutes, const Color(0xFF312E81)),
                  const Divider(color: borderLight, height: 24),
                  _buildStageRow('Light Sleep', lightMinutes, totalMinutes, const Color(0xFF6366F1)),
                  const Divider(color: borderLight, height: 24),
                  _buildStageRow('REM Sleep', remMinutes, totalMinutes, const Color(0xFF38BDF8)),
                  const Divider(color: borderLight, height: 24),
                  _buildStageRow('Awake', awakeMinutes, totalMinutes, const Color(0xFFFACC15)),
                ],
              ),
            ).animate().scale(delay: 200.ms),

            // Rating Selector
            Container(
              margin: const EdgeInsets.only(bottom: 24),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(32),
                boxShadow:[BoxShadow(color: const Color(0xFF94A3B8).withValues(alpha: 0.08), blurRadius: 20, offset: const Offset(0, 8))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                  const Text('How do you feel today?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: textDark)),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: SleepQuality.values.map((q) {
                      final isSelected = _quality == q;
                      return GestureDetector(
                        onTap: () => setState(() => _quality = q),
                        child: AnimatedContainer(
                          duration: 300.ms,
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: isSelected ? colorSleep : borderLight.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: isSelected ?[BoxShadow(color: colorSleep.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 4))] :[],
                          ),
                          child: Text(
                            q.name.toUpperCase(),
                            style: TextStyle(color: isSelected ? cardWhite : textGrey, fontSize: 12, fontWeight: FontWeight.w800),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 300.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeInfo(String label, String value) {
    return Column(
      children:[
        Text(label, style: TextStyle(color: cardWhite.withValues(alpha: 0.8), fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: cardWhite, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildStageRow(String name, int minutes, int total, Color color) {
    int h = minutes ~/ 60;
    int m = minutes % 60;
    int pct = ((minutes / total) * 100).round();

    return Row(
      children:[
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 12),
        Expanded(child: Text(name, style: const TextStyle(fontWeight: FontWeight.w700, color: textDark, fontSize: 16))),
        Text('$h h $m m', style: const TextStyle(fontWeight: FontWeight.bold, color: textDark, fontSize: 16)),
        const SizedBox(width: 16),
        SizedBox(width: 45, child: Text('$pct%', textAlign: TextAlign.right, style: const TextStyle(color: textGrey, fontWeight: FontWeight.w600))),
      ],
    );
  }
}

// ============================================================================
// CUSTOM PAINTERS
// ============================================================================

class DashedCirclePainter extends CustomPainter {
  final Color color;
  DashedCirclePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    const dashWidth = 6.0;
    const dashSpace = 6.0;

    double circumference = 2 * math.pi * radius;
    int dashCount = (circumference / (dashWidth + dashSpace)).floor();
    double sweepAngle = (dashWidth / circumference) * 2 * math.pi;
    double gapAngle = (dashSpace / circumference) * 2 * math.pi;

    double startAngle = 0.0;
    for (int i = 0; i < dashCount; i++) {
      canvas.drawArc(Rect.fromCircle(center: center, radius: radius), startAngle, sweepAngle, false, paint);
      startAngle += sweepAngle + gapAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class GaugePainter extends CustomPainter {
  final double progress;
  final Color color;

  GaugePainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    final radius = size.width / 2;

    final bgPaint = Paint()
      ..color = color.withValues(alpha: 0.1)
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), math.pi, math.pi, false, bgPaint);

    final progPaint = Paint()
      ..color = color
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), math.pi, math.pi * progress, false, progPaint);

    final needleAngle = math.pi + (math.pi * progress);
    final needleLength = radius - 12;
    final endX = center.dx + needleLength * math.cos(needleAngle);
    final endY = center.dy + needleLength * math.sin(needleAngle);

    final needlePaint = Paint()
      ..color = textDark
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(center, Offset(endX, endY), needlePaint);
    canvas.drawCircle(center, 8, Paint()..color = cardWhite);
    canvas.drawCircle(center, 5, Paint()..color = textDark);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class WaterWavePainter extends CustomPainter {
  final Color color;
  final double fillLevel;

  WaterWavePainter({required this.color, required this.fillLevel});

  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.width / 2;
    final center = Offset(radius, radius);

    final ringPaint = Paint()
      ..color = color.withValues(alpha: 0.15)
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(center, radius, ringPaint);

    final clipPath = Path()..addOval(Rect.fromCircle(center: center, radius: radius - 3));
    canvas.clipPath(clipPath);

    canvas.drawCircle(center, radius, Paint()..color = color.withValues(alpha: 0.03));

    final wavePaint = Paint()
      ..color = color.withValues(alpha: 0.8)
      ..style = PaintingStyle.fill;

    final waveHeight = size.height * (1 - fillLevel);
    final path = Path();

    path.moveTo(0, waveHeight);
    path.quadraticBezierTo(size.width * 0.25, waveHeight - 15, size.width * 0.5, waveHeight);
    path.quadraticBezierTo(size.width * 0.75, waveHeight + 15, size.width, waveHeight);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, wavePaint);

    // Decorative bubbles
    final bubblePaint = Paint()..color = cardWhite.withValues(alpha: 0.5);
    canvas.drawCircle(Offset(size.width * 0.3, waveHeight + 25), 4, bubblePaint);
    canvas.drawCircle(Offset(size.width * 0.7, waveHeight + 15), 3, bubblePaint);
    canvas.drawCircle(Offset(size.width * 0.5, waveHeight + 40), 5, bubblePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}