import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Constants & Colors ---

const Color textDark = Color(0xFF1E1E1E);
const Color textGrey = Color(0xFF8A8A8E);
const Color cardWhite = Colors.white;

const Color greenAccent = Color(0xFF86D95A);
const Color purpleAccent = Color(0xFF6E5DE7);
const Color orangeAccent = Color(0xFFFEB241);
const Color blueAccent = Color(0xFF264ED8);
const Color bgGrey = Color(0xFFF7F8FB);

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums ---

enum TaskStatus { pending, completed }

enum ChartType { weekly, monthly }

// ============================================================================
// SCREEN 1: SCHEDULE / CALORIES SCREEN
// ============================================================================

class CaloriesScreen extends StatefulWidget {
  const CaloriesScreen({super.key});

  @override
  State<CaloriesScreen> createState() => _CaloriesScreenState();
}

class _CaloriesScreenState extends State<CaloriesScreen> {
  int _selectedDateIndex = 3;

  final List<Map<String, dynamic>> _weekDays = [
    {'day': 'M', 'date': '12'},
    {'day': 'T', 'date': '13'},
    {'day': 'W', 'date': '14'},
    {'day': 'T', 'date': '15'},
    {'day': 'F', 'date': '16'},
    {'day': 'S', 'date': '17'},
    {'day': 'S', 'date': '18'},
  ];

  final List<Map<String, dynamic>> _tasks = [
    {
      'time': '07.00 - 07.30',
      'title': 'Sunrise Jogging',
      'status': TaskStatus.completed,
      'icon': FontAwesomeIcons.personRunning,
      'color': greenAccent,
    },
    {
      'time': '07.30 - 07.45',
      'title': 'Healthy Breakfast',
      'status': TaskStatus.completed,
      'icon': FontAwesomeIcons.utensils,
      'color': purpleAccent,
    },
    {
      'time': '07.45 - 08.00',
      'title': 'Strength Training',
      'status': TaskStatus.pending,
      'icon': FontAwesomeIcons.dumbbell,
      'color': orangeAccent,
    },
    {
      'time': '08.00 - 08.10',
      'title': 'Quick Snack',
      'status': TaskStatus.pending,
      'icon': FontAwesomeIcons.appleWhole,
      'color': blueAccent,
    },
    {
      'time': '09.00 - 09.50',
      'title': 'Core Workout',
      'status': TaskStatus.pending,
      'icon': FontAwesomeIcons.bolt,
      'color': orangeAccent,
    },
    {
      'time': '07.00 - 07.30',
      'title': 'Sunrise Jogging',
      'status': TaskStatus.completed,
      'icon': FontAwesomeIcons.personRunning,
      'color': greenAccent,
    },
    {
      'time': '07.30 - 07.45',
      'title': 'Healthy Breakfast',
      'status': TaskStatus.completed,
      'icon': FontAwesomeIcons.utensils,
      'color': purpleAccent,
    },
    {
      'time': '07.45 - 08.00',
      'title': 'Strength Training',
      'status': TaskStatus.pending,
      'icon': FontAwesomeIcons.dumbbell,
      'color': orangeAccent,
    },
    {
      'time': '08.00 - 08.10',
      'title': 'Quick Snack',
      'status': TaskStatus.pending,
      'icon': FontAwesomeIcons.appleWhole,
      'color': blueAccent,
    },
  ];

  void _toggleTaskStatus(int index) {
    setState(() {
      _tasks[index]['status'] = _tasks[index]['status'] == TaskStatus.completed
          ? TaskStatus.pending
          : TaskStatus.completed;
    });
  }

  void _navigateToDetail(Map<String, dynamic> task) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => TaskDetailScreen(task: task)),
    ).then((updatedTask) {
      if (updatedTask != null && updatedTask is Map<String, dynamic>) {
        setState(() {
          final int idx = _tasks.indexWhere((t) => t['title'] == task['title']);
          if (idx != -1) {
            _tasks[idx] = updatedTask;
          }
        });
      }
    });
  }

  void _navigateToAnalytics() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AnalyticsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ).animate().fadeIn(duration: 400.ms),
        title: const Text(
          'Schedule',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.1),
        actions: [
          IconButton(
            icon: const Icon(
              FontAwesomeIcons.chartSimple,
              color: textDark,
              size: 20,
            ),
            onPressed: _navigateToAnalytics,
          ).animate().fadeIn(duration: 400.ms),
          const Padding(
            padding: EdgeInsets.only(right: 14.0, left: 8.0),
            child: CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(profileImageUrl),
            ),
          ).animate().fadeIn(duration: 400.ms),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Week Days Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Week Days',
                    style: TextStyle(
                      fontSize: 16,
                      color: textGrey,
                      fontWeight: FontWeight.w600,
                    ),
                  ).animate().fadeIn(delay: 200.ms),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: bgGrey,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      FontAwesomeIcons.calendarDay,
                      size: 16,
                      color: textDark,
                    ),
                  ).animate().scale(delay: 300.ms),
                ],
              ),
              const SizedBox(height: 10),

              // Horizontal Days List
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _weekDays.length,
                  itemBuilder: (context, index) {
                    final dayData = _weekDays[index];
                    final isSelected = index == _selectedDateIndex;

                    return GestureDetector(
                      onTap: () => setState(() => _selectedDateIndex = index),
                      child:
                          Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 7.0,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 12.0,
                                ),
                                width: 54,
                                decoration: BoxDecoration(
                                  color: isSelected ? purpleAccent : cardWhite,
                                  borderRadius: BorderRadius.circular(25),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.05,
                                      ),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      dayData['day'],
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: isSelected
                                            ? cardWhite
                                            : textGrey,
                                      ),
                                    ),
                                    Container(
                                      width: 6,
                                      height: 6,
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? greenAccent
                                            : Colors.transparent,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    Text(
                                      dayData['date'],
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: isSelected
                                            ? cardWhite
                                            : textDark,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                              .animate()
                              .slideY(
                                delay: (200 + (index * 50)).ms,
                                begin: 0.2,
                              )
                              .fadeIn(),
                    );
                  },
                ),
              ),
              const SizedBox(height: 5),

              // Main Schedule Container
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 0.0),
                  padding: const EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                    color: bgGrey,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: ListView.separated(
                    itemCount: _tasks.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, index) {
                      final task = _tasks[index];
                      final isCompleted =
                          task['status'] == TaskStatus.completed;

                      return GestureDetector(
                        onTap: () => _navigateToDetail(task),
                        child:
                            Container(
                                  padding: const EdgeInsets.all(10.0),
                                  decoration: BoxDecoration(
                                    color: cardWhite,
                                    borderRadius: BorderRadius.circular(20),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: 0.02,
                                        ),
                                        blurRadius: 8,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 46,
                                        height: 46,
                                        decoration: BoxDecoration(
                                          color: task['color'] as Color,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          task['icon'] as IconData,
                                          color: cardWhite,
                                          size: 20,
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              task['title'] as String,
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: textDark,
                                                decoration: isCompleted
                                                    ? TextDecoration.lineThrough
                                                    : null,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              task['time'] as String,
                                              style: const TextStyle(
                                                fontSize: 13,
                                                color: textGrey,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      GestureDetector(
                                            onTap: () =>
                                                _toggleTaskStatus(index),
                                            child: Container(
                                              padding: const EdgeInsets.all(4),
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(
                                                  color: isCompleted
                                                      ? purpleAccent
                                                      : textGrey.withValues(
                                                          alpha: 0.3,
                                                        ),
                                                  width: 2,
                                                ),
                                              ),
                                              child: Icon(
                                                Icons.check,
                                                size: 16,
                                                color: isCompleted
                                                    ? purpleAccent
                                                    : Colors.transparent,
                                              ),
                                            ),
                                          )
                                          .animate(target: isCompleted ? 1 : 0)
                                          .scale(
                                            begin: const Offset(0.8, 0.8),
                                            curve: Curves.bounceOut,
                                          ),
                                    ],
                                  ),
                                )
                                .animate()
                                .slideX(
                                  delay: (400 + (index * 100)).ms,
                                  begin: 0.1,
                                )
                                .fadeIn(),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 2: TASK DETAIL SCREEN
// ============================================================================

class TaskDetailScreen extends StatefulWidget {
  final Map<String, dynamic> task;
  const TaskDetailScreen({super.key, required this.task});

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  late TaskStatus _currentStatus;
  int _caloriesBurned = 350;

  @override
  void initState() {
    super.initState();
    _currentStatus = widget.task['status'] as TaskStatus;
  }

  void _saveAndReturn() {
    final updatedTask = Map<String, dynamic>.from(widget.task);
    updatedTask['status'] = _currentStatus;
    Navigator.pop(context, updatedTask);
  }

  @override
  Widget build(BuildContext context) {
    final bool isCompleted = _currentStatus == TaskStatus.completed;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Activity Detail',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Hero Icon
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(32.0),
                        decoration: BoxDecoration(
                          color: (widget.task['color'] as Color).withValues(
                            alpha: 0.1,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          widget.task['icon'] as IconData,
                          size: 80,
                          color: widget.task['color'] as Color,
                        ),
                      ).animate().scale(
                        duration: 500.ms,
                        curve: Curves.easeOutBack,
                      ),
                      const SizedBox(height: 24),

                      Text(
                        widget.task['title'] as String,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: textDark,
                        ),
                      ).animate().fadeIn(delay: 200.ms),
                      const SizedBox(height: 8),
                      Text(
                        widget.task['time'] as String,
                        style: const TextStyle(fontSize: 16, color: textGrey),
                      ).animate().fadeIn(delay: 300.ms),
                      const SizedBox(height: 32),

                      // Calories Slider
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(24.0),
                        decoration: BoxDecoration(
                          color: cardWhite,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 15,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Est. Calories',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: textDark,
                                  ),
                                ),
                                Text(
                                  '$_caloriesBurned kcal',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: widget.task['color'] as Color,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                activeTrackColor: widget.task['color'] as Color,
                                inactiveTrackColor: bgGrey,
                                thumbColor: widget.task['color'] as Color,
                                trackHeight: 8.0,
                              ),
                              child: Slider(
                                value: _caloriesBurned.toDouble(),
                                min: 50,
                                max: 1000,
                                divisions: 95,
                                onChanged: (val) => setState(
                                  () => _caloriesBurned = val.toInt(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ).animate().slideY(delay: 400.ms, begin: 0.1).fadeIn(),
                      const SizedBox(height: 24),

                      // Status Toggle
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: cardWhite,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Mark as Completed',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: textDark,
                              ),
                            ),
                            Switch(
                              value: isCompleted,
                              activeThumbColor: purpleAccent,
                              onChanged: (val) {
                                setState(() {
                                  _currentStatus = val
                                      ? TaskStatus.completed
                                      : TaskStatus.pending;
                                });
                              },
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 500.ms),
                    ],
                  ),
                ),
              ),

              // Save Button
              GestureDetector(
                onTap: _saveAndReturn,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.symmetric(vertical: 18.0),
                  decoration: BoxDecoration(
                    color: purpleAccent,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: purpleAccent.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      'Save Activity',
                      style: TextStyle(
                        color: cardWhite,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ).animate().scale(delay: 600.ms),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 3: ANALYTICS SCREEN
// ============================================================================

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  ChartType _selectedChart = ChartType.weekly;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(duration: 400.ms),
        title: const Text(
          'Activity Stats',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              // Toggle
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.all(6.0),
                decoration: BoxDecoration(
                  color: cardWhite,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: ChartType.values.map((type) {
                    final isSelected = _selectedChart == type;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedChart = type),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? purpleAccent
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            type.name.toUpperCase(),
                            style: TextStyle(
                              color: isSelected ? cardWhite : textGrey,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),
              const SizedBox(height: 32),

              // Summary Cards
              Row(
                children: [
                  _buildStatCard(
                    'Total Burned',
                    '4,250 kcal',
                    FontAwesomeIcons.fire,
                    orangeAccent,
                    200,
                  ),
                  _buildStatCard(
                    'Active Time',
                    '12h 30m',
                    FontAwesomeIcons.stopwatch,
                    blueAccent,
                    300,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Chart Area
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: cardWhite,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Calories Burned',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(height: 32),
                      Expanded(
                        child:
                            LineChart(
                                  key: ValueKey(_selectedChart),
                                  LineChartData(
                                    gridData: FlGridData(show: false),
                                    borderData: FlBorderData(show: false),
                                    titlesData: FlTitlesData(
                                      topTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: false,
                                        ),
                                      ),
                                      rightTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: false,
                                        ),
                                      ),
                                      bottomTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          getTitlesWidget: (value, meta) {
                                            const style = TextStyle(
                                              color: textGrey,
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                            );
                                            String text =
                                                _selectedChart ==
                                                    ChartType.weekly
                                                ? [
                                                    'M',
                                                    'T',
                                                    'W',
                                                    'T',
                                                    'F',
                                                    'S',
                                                    'S',
                                                  ][value.toInt() % 7]
                                                : 'W${value.toInt() + 1}';
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                top: 8.0,
                                              ),
                                              child: Text(text, style: style),
                                            );
                                          },
                                        ),
                                      ),
                                      leftTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          reservedSize: 35,
                                          interval: 200,
                                          getTitlesWidget: (value, meta) {
                                            if (value == 0) {
                                              return const SizedBox();
                                            }
                                            return Text(
                                              '${value.toInt()}',
                                              style: const TextStyle(
                                                color: textGrey,
                                                fontSize: 11,
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ),
                                    lineBarsData: [
                                      LineChartBarData(
                                        spots:
                                            _selectedChart == ChartType.weekly
                                            ? _getWeeklySpots()
                                            : _getMonthlySpots(),
                                        isCurved: true,
                                        color: greenAccent,
                                        barWidth: 4,
                                        isStrokeCapRound: true,
                                        dotData: FlDotData(show: true),
                                        belowBarData: BarAreaData(
                                          show: true,
                                          color: greenAccent.withValues(
                                            alpha: 0.2,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                                .animate(key: ValueKey(_selectedChart))
                                .scaleY(
                                  alignment: Alignment.bottomCenter,
                                  duration: 600.ms,
                                  curve: Curves.easeOutBack,
                                ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
    int delay,
  ) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: cardWhite,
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
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 16),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),
            const SizedBox(height: 4),
            Text(title, style: const TextStyle(fontSize: 13, color: textGrey)),
          ],
        ),
      ).animate().slideY(delay: delay.ms, begin: 0.2).fadeIn(),
    );
  }

  List<FlSpot> _getWeeklySpots() {
    return const [
      FlSpot(0, 300),
      FlSpot(1, 450),
      FlSpot(2, 200),
      FlSpot(3, 500),
      FlSpot(4, 350),
      FlSpot(5, 600),
      FlSpot(6, 400),
    ];
  }

  List<FlSpot> _getMonthlySpots() {
    return const [
      FlSpot(0, 400),
      FlSpot(1, 300),
      FlSpot(2, 550),
      FlSpot(3, 450),
    ];
  }
}
