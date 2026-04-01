import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

// Helper function replacing Opacity
int alphaFromOpacity(double opacity) => (opacity * 255).toInt();

// Enums (Capital start, lowercase properties)
enum WorkoutLevel { all, beginner, intermediate, professional }
enum TimeRange { weekly, monthly }
enum DietType { all, keto, vegan }

// Centralized mock data
final List<Map<String, dynamic>> _allWorkouts =[
  {
    'id': 1,
    'title': 'Chest Workouts',
    'subtitle': 'Professional Level',
    'imageUrl': 'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?q=80&w=800&auto=format&fit=crop',
    'level': WorkoutLevel.professional,
  },
  {
    'id': 2,
    'title': 'Back Workouts',
    'subtitle': 'Intermediate Level',
    'imageUrl': 'https://images.unsplash.com/photo-1603287681836-b174ce5074c2?q=80&w=800&auto=format&fit=crop',
    'level': WorkoutLevel.intermediate,
  },
  {
    'id': 3,
    'title': 'Shoulder Basics',
    'subtitle': 'Beginner Level',
    'imageUrl': 'https://images.unsplash.com/photo-1581009146145-b5ef050c2e1e?q=80&w=800&auto=format&fit=crop',
    'level': WorkoutLevel.beginner,
  },
  {
    'id': 4,
    'title': 'Biceps Crush',
    'subtitle': 'Professional Level',
    'imageUrl': 'https://images.unsplash.com/photo-1581009137042-c552e485697a?q=80&w=800&auto=format&fit=crop',
    'level': WorkoutLevel.professional,
  },
];

class WorkoutScreenw extends StatefulWidget {
  const WorkoutScreenw({super.key});

  @override
  State<WorkoutScreenw> createState() => WorkoutScreenwState();
}

class WorkoutScreenwState extends State<WorkoutScreenw> {
  WorkoutLevel _selectedLevel = WorkoutLevel.all;

  @override
  Widget build(BuildContext context) {
    final filteredWorkouts = _selectedLevel == WorkoutLevel.all
        ? _allWorkouts
        : _allWorkouts.where((w) => w['level'] == _selectedLevel).toList();

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Workout',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ).animate().fade(delay: 100.ms).slideX(begin: -0.2),
        actions:[
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: const CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/11.jpg'),
            ),
          ).animate().scale(delay: 200.ms, curve: Curves.easeOutBack),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:[
            // Profile & Chart Section
            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children:[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:[
                        const Text(
                          'Welcome back, Alex!',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Your activity is up by 12%',
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 60,
                    height: 40,
                    child: LineChart(
                      LineChartData(
                        gridData: const FlGridData(show: false),
                        titlesData: const FlTitlesData(show: false),
                        borderData: FlBorderData(show: false),
                        lineBarsData:[
                          LineChartBarData(
                            spots: const[
                              FlSpot(0, 1),
                              FlSpot(1, 1.5),
                              FlSpot(2, 1.2),
                              FlSpot(3, 2.5),
                              FlSpot(4, 2.2),
                              FlSpot(5, 3.5),
                            ],
                            isCurved: true,
                            color: Colors.blueAccent,
                            barWidth: 3,
                            dotData: const FlDotData(show: false),
                            belowBarData: BarAreaData(
                              show: true,
                              color: Colors.blueAccent.withValues(alpha: 0.2),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1).fade(),

            // Filters Section
            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                  const Text(
                    'Filter by Level',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: WorkoutLevel.values.map((level) {
                      final isSelected = _selectedLevel == level;
                      final label = level.name[0].toUpperCase() + level.name.substring(1);
                      return ChoiceChip(
                        label: Text(label),
                        selected: isSelected,
                        onSelected: (selected) {
                          if (selected) {
                            setState(() => _selectedLevel = level);
                          }
                        },
                        selectedColor: Colors.blueAccent.withValues(alpha: 0.2),
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.blueAccent.shade700 : Colors.black87,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1, delay: 100.ms).fade(),

            // Workout Cards
            ...filteredWorkouts.asMap().entries.map((entry) {
              final index = entry.key;
              final workout = entry.value;
              return Container(
                margin: const EdgeInsets.only(left: 7, right: 7, bottom: 8),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow:[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WorkoutDetailScreen(workoutData: workout),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(12),
                  child: Row(
                    children:[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          workout['imageUrl'] as String,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            width: 80,
                            height: 80,
                            color: Colors.grey.shade300,
                            child: const Icon(Icons.image_not_supported),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              workout['title'] as String,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              workout['subtitle'] as String,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(FontAwesomeIcons.chevronRight, size: 16, color: Colors.grey),
                      const SizedBox(width: 8),
                    ],
                  ),
                ),
              ).animate().slideY(begin: 0.1, delay: (200 + (index * 100)).ms).fade();
            }),
          ],
        ),
      ),
    );
  }
}

class WorkoutDetailScreen extends StatefulWidget {
  final Map<String, dynamic> workoutData;
  const WorkoutDetailScreen({super.key, required this.workoutData});

  @override
  State<WorkoutDetailScreen> createState() => WorkoutDetailScreenState();
}

class WorkoutDetailScreenState extends State<WorkoutDetailScreen> {
  final List<Map<String, dynamic>> _exercises =[
    {'name': 'Warm Up Stretching', 'duration': '5 mins', 'completed': false},
    {'name': 'Push Ups / Core', 'duration': '10 mins', 'completed': false},
    {'name': 'Main Heavy Set', 'duration': '20 mins', 'completed': false},
    {'name': 'Cool Down', 'duration': '5 mins', 'completed': false},
  ];

  @override
  Widget build(BuildContext context) {
    final title = widget.workoutData['title'] as String;
    final imageUrl = widget.workoutData['imageUrl'] as String;
    final completedCount = _exercises.where((e) => e['completed'] == true).length;
    final progress = completedCount / _exercises.length;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Workout Details',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        actions:[
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/11.jpg'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:[
            // Header Image & Chart
            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children:[
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      imageUrl,
                      height: 160,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:[
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(
                        height: 50,
                        width: 50,
                        child: PieChart(
                          PieChartData(
                            sectionsSpace: 2,
                            centerSpaceRadius: 15,
                            sections:[
                              PieChartSectionData(
                                value: 60,
                                color: Colors.blueAccent,
                                radius: 8,
                                showTitle: false,
                              ),
                              PieChartSectionData(
                                value: 40,
                                color: Colors.grey.shade300,
                                radius: 8,
                                showTitle: false,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().scale(delay: 100.ms),

            // Progress Section
            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children:[
                      const Text(
                        'Your Progress',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '${(progress * 100).toInt()}%',
                        style: const TextStyle(fontSize: 16, color: Colors.blueAccent, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey.shade200,
                    color: Colors.blueAccent,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1, delay: 200.ms).fade(),

            // Exercises List
            ..._exercises.asMap().entries.map((entry) {
              final index = entry.key;
              final exercise = entry.value;
              final isDone = exercise['completed'] as bool;
              return Container(
                margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow:[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: CheckboxListTile(
                  title: Text(
                    exercise['name'] as String,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      decoration: isDone ? TextDecoration.lineThrough : null,
                      color: isDone ? Colors.grey : Colors.black87,
                    ),
                  ),
                  subtitle: Text(exercise['duration'] as String),
                  value: isDone,
                  activeColor: Colors.blueAccent,
                  onChanged: (val) {
                    if (val != null) {
                      setState(() {
                        _exercises[index]['completed'] = val;
                      });
                    }
                  },
                ),
              ).animate().slideY(begin: 0.1, delay: (300 + (index * 100)).ms).fade();
            }),

            // Action Buttons
            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14, top: 10),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const StatsScreenqqq()),
                  );
                },
                child: const Text(
                  'Finish Workout & View Stats',
                  style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ).animate().scale(delay: 700.ms),

            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Go Back', style: TextStyle(color: Colors.grey)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StatsScreenqqq extends StatefulWidget {
  const StatsScreenqqq({super.key});

  @override
  State<StatsScreenqqq> createState() => StatsScreenqqqState();
}

class StatsScreenqqqState extends State<StatsScreenqqq> {
  TimeRange _selectedRange = TimeRange.weekly;

  @override
  Widget build(BuildContext context) {
    final isWeekly = _selectedRange == TimeRange.weekly;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Your Stats',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        actions:[
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/11.jpg'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:[
            // Toggle Section
            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children:[
                  ChoiceChip(
                    label: const Text('Weekly'),
                    selected: isWeekly,
                    onSelected: (val) {
                      if (val) setState(() => _selectedRange = TimeRange.weekly);
                    },
                    selectedColor: Colors.blueAccent.withValues(alpha: 0.2),
                  ),
                  const SizedBox(width: 16),
                  ChoiceChip(
                    label: const Text('Monthly'),
                    selected: !isWeekly,
                    onSelected: (val) {
                      if (val) setState(() => _selectedRange = TimeRange.monthly);
                    },
                    selectedColor: Colors.blueAccent.withValues(alpha: 0.2),
                  ),
                ],
              ),
            ).animate().fade(delay: 100.ms),

            // Main Chart Section
            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
              padding: const EdgeInsets.all(16),
              height: 250,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  maxY: 100,
                  barTouchData: BarTouchData(enabled: false),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          final titles = isWeekly
                              ? ['M', 'T', 'W', 'T', 'F', 'S', 'S']
                              : ['W1', 'W2', 'W3', 'W4', '', '', ''];
                          if (value.toInt() >= titles.length) return const Text('');
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(titles[value.toInt()], style: const TextStyle(fontSize: 12)),
                          );
                        },
                      ),
                    ),
                    leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  barGroups: List.generate(
                    isWeekly ? 7 : 4,
                        (index) => BarChartGroupData(
                      x: index,
                      barRods:[
                        BarChartRodData(
                          toY: isWeekly ? (20.0 + index * 10) % 100 : (40.0 + index * 15) % 100,
                          color: Colors.blueAccent,
                          width: 16,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ).animate().scale(delay: 200.ms),

            // Summary Cards
            Row(
              children:[
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow:[
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children:[
                        const Icon(FontAwesomeIcons.fire, color: Colors.orangeAccent),
                        const SizedBox(height: 8),
                        const Text('Calories', style: TextStyle(color: Colors.grey)),
                        Text(isWeekly ? '2,450' : '10,200', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow:[
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children:[
                        const Icon(FontAwesomeIcons.clock, color: Colors.blueAccent),
                        const SizedBox(height: 8),
                        const Text('Minutes', style: TextStyle(color: Colors.grey)),
                        Text(isWeekly ? '340' : '1,250', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
              ],
            ).animate().slideY(begin: 0.1, delay: 300.ms).fade(),

            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14, top: 10),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.greenAccent.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const NutritionPlanScreenqa()),
                  );
                },
                child: const Text(
                  'View Nutrition Plan',
                  style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ).animate().scale(delay: 500.ms),
          ],
        ),
      ),
    );
  }
}

class NutritionPlanScreenqa extends StatefulWidget {
  const NutritionPlanScreenqa({super.key});

  @override
  State<NutritionPlanScreenqa> createState() => NutritionPlanScreenqaState();
}

class NutritionPlanScreenqaState extends State<NutritionPlanScreenqa> {
  DietType _selectedDiet = DietType.all;
  final Set<int> _expandedMeals = {};
  final Set<int> _eatenMeals = {};

  final List<Map<String, dynamic>> _meals =[
    {
      'id': 1,
      'name': 'Avocado Toast & Eggs',
      'calories': '450 kcal',
      'diet': DietType.keto,
      'ingredients': ['2 slices keto bread', '1 avocado', '2 eggs', 'Olive oil'],
    },
    {
      'id': 2,
      'name': 'Vegan Protein Bowl',
      'calories': '520 kcal',
      'diet': DietType.vegan,
      'ingredients': ['Quinoa', 'Roasted chickpeas', 'Spinach', 'Tahini dressing'],
    },
    {
      'id': 3,
      'name': 'Grilled Chicken Salad',
      'calories': '380 kcal',
      'diet': DietType.all,
      'ingredients':['Chicken breast', 'Mixed greens', 'Cherry tomatoes', 'Balsamic'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredMeals = _selectedDiet == DietType.all
        ? _meals
        : _meals.where((m) => m['diet'] == _selectedDiet || m['diet'] == DietType.all).toList();

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Nutrition Plan',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        actions:[
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage('https://randomuser.me/api/portraits/men/11.jpg'),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:[
            // Diet Filter & Macro Chart
            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children:[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:[
                        const Text('Diet Preference', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          children: DietType.values.map((diet) {
                            final isSelected = _selectedDiet == diet;
                            final label = diet.name[0].toUpperCase() + diet.name.substring(1);
                            return ChoiceChip(
                              label: Text(label),
                              selected: isSelected,
                              onSelected: (val) {
                                if (val) setState(() => _selectedDiet = diet);
                              },
                              selectedColor: Colors.greenAccent.withValues(alpha: 0.2),
                              labelStyle: TextStyle(
                                color: isSelected ? Colors.green.shade800 : Colors.black87,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 60,
                    width: 60,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 2,
                        centerSpaceRadius: 15,
                        sections:[
                          PieChartSectionData(value: 40, color: Colors.orangeAccent, radius: 10, showTitle: false),
                          PieChartSectionData(value: 30, color: Colors.greenAccent, radius: 10, showTitle: false),
                          PieChartSectionData(value: 30, color: Colors.blueAccent, radius: 10, showTitle: false),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1).fade(),

            // Meals List
            ...filteredMeals.asMap().entries.map((entry) {
              final index = entry.key;
              final meal = entry.value;
              final mealId = meal['id'] as int;
              final isExpanded = _expandedMeals.contains(mealId);
              final isEaten = _eatenMeals.contains(mealId);
              final ingredients = meal['ingredients'] as List<String>;

              return Container(
                margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow:[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children:[
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor: isEaten ? Colors.green.shade100 : Colors.orange.shade100,
                        child: Icon(
                          isEaten ? FontAwesomeIcons.check : FontAwesomeIcons.utensils,
                          color: isEaten ? Colors.green : Colors.orange,
                          size: 16,
                        ),
                      ),
                      title: Text(
                        meal['name'] as String,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          decoration: isEaten ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      subtitle: Text(meal['calories'] as String),
                      trailing: IconButton(
                        icon: Icon(isExpanded ? FontAwesomeIcons.chevronUp : FontAwesomeIcons.chevronDown, size: 16),
                        onPressed: () {
                          setState(() {
                            if (isExpanded) {
                              _expandedMeals.remove(mealId);
                            } else {
                              _expandedMeals.add(mealId);
                            }
                          });
                        },
                      ),
                    ),
                    if (isExpanded)
                      Container(
                        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children:[
                            const Divider(),
                            const SizedBox(height: 8),
                            const Text('Ingredients:', style: TextStyle(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            ...ingredients.map((ing) => Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Row(
                                children:[
                                  const Icon(Icons.circle, size: 6, color: Colors.grey),
                                  const SizedBox(width: 8),
                                  Text(ing),
                                ],
                              ),
                            )),
                            const SizedBox(height: 16),
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isEaten ? Colors.grey.shade300 : Colors.greenAccent.shade700,
                                foregroundColor: isEaten ? Colors.black54 : Colors.white,
                              ),
                              onPressed: () {
                                setState(() {
                                  if (isEaten) {
                                    _eatenMeals.remove(mealId);
                                  } else {
                                    _eatenMeals.add(mealId);
                                  }
                                });
                              },
                              icon: Icon(isEaten ? FontAwesomeIcons.rotateLeft : FontAwesomeIcons.check, size: 16),
                              label: Text(isEaten ? 'Mark as Uneaten' : 'Mark as Eaten'),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ).animate().slideY(begin: 0.1, delay: (100 + (index * 100)).ms).fade();
            }),

            Container(
              margin: const EdgeInsets.only(left: 7, right: 7, bottom: 14, top: 10),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black87,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                child: const Text(
                  'Back to Start',
                  style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ).animate().scale(delay: 500.ms),
          ],
        ),
      ),
    );
  }
}