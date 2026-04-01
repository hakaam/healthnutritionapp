import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS ---
enum WorkoutCategory { cardio, strength, yoga, hiit }

// --- DUMMY DATA MODELS ---
class ExerciseData {
  String id;
  String name;
  int sets;
  int reps;
  double weight;

  ExerciseData({
    required this.id,
    required this.name,
    required this.sets,
    required this.reps,
    required this.weight,
  });
}

class WorkoutLog {
  String id;
  String title;
  WorkoutCategory category;
  int durationMinutes;
  int caloriesBurned;
  DateTime date;
  List<ExerciseData> exercises;

  WorkoutLog({
    required this.id,
    required this.title,
    required this.category,
    required this.durationMinutes,
    required this.caloriesBurned,
    required this.date,
    required this.exercises,
  });
}

class WorkoutDummyData {
  static List<WorkoutLog> workouts = [
    WorkoutLog(
      id: '1',
      title: 'Upper Body Strength',
      category: WorkoutCategory.strength,
      durationMinutes: 45,
      caloriesBurned: 320,
      date: DateTime.now().subtract(const Duration(days: 0)),
      exercises: [
        ExerciseData(id: 'e1', name: 'Bench Press', sets: 4, reps: 10, weight: 60.0),
        ExerciseData(id: 'e2', name: 'Bicep Curls', sets: 3, reps: 12, weight: 15.0),
      ],
    ),
    WorkoutLog(
      id: '2',
      title: 'Morning HIIT',
      category: WorkoutCategory.hiit,
      durationMinutes: 30,
      caloriesBurned: 450,
      date: DateTime.now().subtract(const Duration(days: 1)),
      exercises: [
        ExerciseData(id: 'e3', name: 'Burpees', sets: 4, reps: 15, weight: 0.0),
        ExerciseData(id: 'e4', name: 'Jump Squats', sets: 4, reps: 20, weight: 0.0),
      ],
    ),
    WorkoutLog(
      id: '3',
      title: 'Evening Run',
      category: WorkoutCategory.cardio,
      durationMinutes: 60,
      caloriesBurned: 500,
      date: DateTime.now().subtract(const Duration(days: 2)),
      exercises: [
        ExerciseData(id: 'e5', name: 'Treadmill', sets: 1, reps: 1, weight: 0.0),
      ],
    ),
  ];
}

// --- SCREEN 1: WORKOUT TRACKER DASHBOARD ---
class WorkoutTrackerScreen extends StatefulWidget {
  const  WorkoutTrackerScreen({super.key});

  @override
  State<WorkoutTrackerScreen> createState() => WorkoutTrackerScreenState();
}

class WorkoutTrackerScreenState extends State<WorkoutTrackerScreen> {
  final Color primaryColor = const Color(0xFFFF7043); // Energetic Orange
  final Color bgColor = const Color(0xFFF5F7FA);

  int get totalWorkouts => WorkoutDummyData.workouts.length;
  int get totalCalories => WorkoutDummyData.workouts.fold(0, (sum, item) => sum + item.caloriesBurned);
  int get totalMinutes => WorkoutDummyData.workouts.fold(0, (sum, item) => sum + item.durationMinutes);

  IconData getCategoryIcon(WorkoutCategory category) {
    switch (category) {
      case WorkoutCategory.cardio:
        return Icons.directions_run_rounded;
      case WorkoutCategory.strength:
        return Icons.fitness_center_rounded;
      case WorkoutCategory.yoga:
        return Icons.self_improvement_rounded;
      case WorkoutCategory.hiit:
        return Icons.local_fire_department_rounded;
    }
  }

  String getCategoryName(WorkoutCategory category) {
    return category.toString().split('.').last.toUpperCase();
  }

  void refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'Workout Tracker',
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Keep Pushing!',
                        style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'View your weekly progress',
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 14),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const WorkoutProgressScreen()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: primaryColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.all(12),
                    ),
                    child: const Icon(Icons.insert_chart_rounded),
                  )
                ],
              ),
            ).animate().fade(duration: 500.ms).slideY(begin: -0.2, end: 0),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: buildSummaryCard('Workouts', totalWorkouts.toString(), Icons.bolt_rounded)
                      .animate().fade(delay: 100.ms).slideX(begin: -0.1, end: 0),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildSummaryCard('Calories', '$totalCalories kcal', Icons.local_fire_department_rounded)
                      .animate().fade(delay: 200.ms).slideX(begin: 0.1, end: 0),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Recent Logs',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87),
            ).animate().fade(delay: 300.ms),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: WorkoutDummyData.workouts.length,
              itemBuilder: (context, index) {
                final log = WorkoutDummyData.workouts[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10.0),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => WorkoutDetailScreen(workoutLog: log)),
                      ).then((_) => refresh());
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              color: primaryColor.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(getCategoryIcon(log.category), color: primaryColor, size: 30),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  log.title,
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${log.durationMinutes} mins • ${log.caloriesBurned} kcal',
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: primaryColor.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              getCategoryName(log.category),
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: primaryColor),
                            ),
                          )
                        ],
                      ),
                    ),
                  ).animate().fade(delay: Duration(milliseconds: 300 + (100 * index))).slideX(begin: 0.1, end: 0),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primaryColor,
        onPressed: () {
          final newWorkout = WorkoutLog(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            title: 'New Workout',
            category: WorkoutCategory.strength,
            durationMinutes: 0,
            caloriesBurned: 0,
            date: DateTime.now(),
            exercises: [],
          );
          WorkoutDummyData.workouts.insert(0, newWorkout);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => WorkoutDetailScreen(workoutLog: newWorkout)),
          ).then((_) => refresh());
        },
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text("Log Workout", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ).animate().scale(delay: 600.ms),
    );
  }

  Widget buildSummaryCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: primaryColor.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: primaryColor, size: 24),
          ),
          const SizedBox(height: 16),
          Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

// --- SCREEN 2: WORKOUT DETAIL & EXERCISE LIST ---
class WorkoutDetailScreen extends StatefulWidget {
  final WorkoutLog workoutLog;
  const WorkoutDetailScreen({super.key, required this.workoutLog});

  @override
  State<WorkoutDetailScreen> createState() => WorkoutDetailScreenState();
}

class WorkoutDetailScreenState extends State<WorkoutDetailScreen> {
  final Color primaryColor = const Color(0xFFFF7043);
  final Color bgColor = const Color(0xFFF5F7FA);

  late TextEditingController titleController;
  late TextEditingController durationController;
  late TextEditingController caloriesController;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.workoutLog.title);
    durationController = TextEditingController(text: widget.workoutLog.durationMinutes.toString());
    caloriesController = TextEditingController(text: widget.workoutLog.caloriesBurned.toString());
  }

  @override
  void dispose() {
    titleController.dispose();
    durationController.dispose();
    caloriesController.dispose();
    super.dispose();
  }

  void saveAndPop() {
    widget.workoutLog.title = titleController.text;
    widget.workoutLog.durationMinutes = int.tryParse(durationController.text) ?? 0;
    widget.workoutLog.caloriesBurned = int.tryParse(caloriesController.text) ?? 0;
    Navigator.pop(context);
  }

  void showAddExerciseDialog() {
    final nameCtrl = TextEditingController();
    final setsCtrl = TextEditingController();
    final repsCtrl = TextEditingController();
    final weightCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text("Add Exercise", style: TextStyle(fontWeight: FontWeight.bold)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: InputDecoration(
                    labelText: 'Exercise Name',
                    filled: true,
                    fillColor: bgColor,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: setsCtrl,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Sets',
                          filled: true,
                          fillColor: bgColor,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: repsCtrl,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          labelText: 'Reps',
                          filled: true,
                          fillColor: bgColor,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: weightCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Weight (kg/lbs)',
                    filled: true,
                    fillColor: bgColor,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  widget.workoutLog.exercises.add(
                    ExerciseData(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      name: nameCtrl.text.isNotEmpty ? nameCtrl.text : 'Unknown',
                      sets: int.tryParse(setsCtrl.text) ?? 0,
                      reps: int.tryParse(repsCtrl.text) ?? 0,
                      weight: double.tryParse(weightCtrl.text) ?? 0.0,
                    ),
                  );
                });
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Add', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text('Workout Details', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: Icon(Icons.check_rounded, color: primaryColor, size: 30),
            onPressed: saveAndPop,
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15, offset: const Offset(0, 5))
                ],
              ),
              child: Column(
                children: [
                  TextField(
                    controller: titleController,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                    decoration: const InputDecoration(
                      labelText: 'Workout Title',
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                  const Divider(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: buildInputField('Duration (min)', durationController, Icons.timer_rounded),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: buildInputField('Calories', caloriesController, Icons.local_fire_department_rounded),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fade().slideY(begin: 0.1, end: 0),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Exercise List', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
                TextButton.icon(
                  onPressed: showAddExerciseDialog,
                  icon: Icon(Icons.add_circle_outline_rounded, color: primaryColor),
                  label: Text('Add', style: TextStyle(color: primaryColor, fontWeight: FontWeight.bold)),
                )
              ],
            ).animate().fade(delay: 100.ms),
            const SizedBox(height: 10),
            widget.workoutLog.exercises.isEmpty
                ? Center(
              child: Padding(
                padding: const EdgeInsets.all(40.0),
                child: Text("No exercises logged yet.", style: TextStyle(color: Colors.grey.shade600, fontSize: 16)),
              ),
            )
                : ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: widget.workoutLog.exercises.length,
              itemBuilder: (context, index) {
                final exercise = widget.workoutLog.exercises[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(exercise.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                          const SizedBox(height: 4),
                          Text('${exercise.sets} Sets x ${exercise.reps} Reps', style: const TextStyle(fontSize: 14, color: Colors.grey)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: primaryColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text('${exercise.weight} kg', style: TextStyle(fontWeight: FontWeight.bold, color: primaryColor)),
                      )
                    ],
                  ),
                ).animate().fade(delay: Duration(milliseconds: 200 + (100 * index))).slideX();
              },
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: saveAndPop,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 5,
                  shadowColor: primaryColor.withValues(alpha: 0.4),
                ),
                child: const Text('Save Workout', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ).animate().fade(delay: 500.ms).slideY(begin: 0.1, end: 0),
          ],
        ),
      ),
    );
  }

  Widget buildInputField(String label, TextEditingController controller, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                labelText: label,
                labelStyle: const TextStyle(fontSize: 14, color: Colors.grey),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- SCREEN 3: WORKOUT PROGRESS & STATS ---
class WorkoutProgressScreen extends StatefulWidget {
  const WorkoutProgressScreen({super.key});

  @override
  State<WorkoutProgressScreen> createState() => WorkoutProgressScreenState();
}

class WorkoutProgressScreenState extends State<WorkoutProgressScreen> {
  final Color primaryColor = const Color(0xFFFF7043);
  final Color bgColor = const Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text('Progress Tracking', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Calories Burned (Last 7 Days)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87))
                .animate().fade().slideY(),
            const SizedBox(height: 16),
            Container(
              height: 250,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 15, offset: const Offset(0, 5))
                ],
              ),
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    getDrawingHorizontalLine: (value) => FlLine(color: Colors.grey.withValues(alpha: 0.2), strokeWidth: 1),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                          if (value.toInt() >= 0 && value.toInt() < days.length) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(days[value.toInt()], style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12)),
                            );
                          }
                          return const Text('');
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        getTitlesWidget: (value, meta) {
                          return Text('${value.toInt()}', style: const TextStyle(color: Colors.grey, fontSize: 12));
                        },
                      ),
                    ),
                  ),
                  borderData: FlBorderData(show: false),
                  minX: 0,
                  maxX: 6,
                  minY: 0,
                  maxY: 600,
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 200),
                        FlSpot(1, 450),
                        FlSpot(2, 300),
                        FlSpot(3, 500),
                        FlSpot(4, 250),
                        FlSpot(5, 400),
                        FlSpot(6, 320),
                      ],
                      isCurved: true,
                      color: primaryColor,
                      barWidth: 4,
                      isStrokeCapRound: true,
                      dotData: const FlDotData(show: true),
                      belowBarData: BarAreaData(
                        show: true,
                        color: primaryColor.withValues(alpha: 0.1),
                      ),
                    ),
                  ],
                ),
              ),
            ).animate().fade(delay: 200.ms).slideY(),
            const SizedBox(height: 30),
            const Text('Workout Duration (Minutes)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87))
                .animate().fade(delay: 300.ms).slideY(),
            const SizedBox(height: 16),
            Container(
              height: 250,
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
                  maxY: 90,
                  minY: 0,
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(days[value.toInt()], style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12)),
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
                          return Text('${value.toInt()}', style: const TextStyle(color: Colors.grey, fontSize: 12));
                        },
                      ),
                    ),
                  ),
                  barGroups: [
                    makeBarData(0, 30, primaryColor),
                    makeBarData(1, 45, primaryColor),
                    makeBarData(2, 60, primaryColor),
                    makeBarData(3, 30, primaryColor),
                    makeBarData(4, 45, primaryColor),
                    makeBarData(5, 75, primaryColor),
                    makeBarData(6, 60, primaryColor),
                  ],
                ),
              ),
            ).animate().fade(delay: 400.ms).slideY(),
          ],
        ),
      ),
    );
  }

  BarChartGroupData makeBarData(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: color,
          width: 16,
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(6), topRight: Radius.circular(6)),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 90,
            color: color.withValues(alpha: 0.1),
          ),
        ),
      ],
    );
  }
}