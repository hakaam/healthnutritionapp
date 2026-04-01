import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

enum MealStatus { completed, pending }
enum TimelineFilter { all, meals, drinks, snacks }

const String _profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

class ActtiviittyScreen extends StatefulWidget {
  const ActtiviittyScreen({super.key});

  @override
  State<ActtiviittyScreen> createState() => _ActtiviittyScreenState();
}

class _ActtiviittyScreenState extends State<ActtiviittyScreen> {
  int _currentCalories = 2145;
  final int _targetCalories = 2665;
  bool _breakfastAdded = false;
  bool _lunchAdded = false;

  void _addMeal(String meal, int calories) {
    setState(() {
      if (meal == 'Breakfast') {
        _breakfastAdded = true;
      } else if (meal == 'Lunch') {
        _lunchAdded = true;
      }
      _currentCalories += calories;
      if (_currentCalories > _targetCalories) {
        _currentCalories = _targetCalories; // Cap for visual simplicity
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$meal logged successfully!'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final int leftCalories = _targetCalories - _currentCalories;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow:[
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: const Icon(FontAwesomeIcons.chevronLeft, size: 14, color: Colors.black87),
            onPressed: () {
              if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
          ),
        ).animate().scale(delay: 100.ms),
        title: Row(
          children:[
            const CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(_profileImageUrl),
            ).animate().scale(duration: 400.ms, curve: Curves.easeOutBack),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children:[
                const Text(
                  'Good morning👋',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ).animate().fade(duration: 500.ms).slideX(begin: -0.2),
                const Text(
                  'Alex Doe',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                ).animate().fade(duration: 600.ms).slideX(begin: -0.2),
              ],
            ),
          ],
        ),
        actions:[
          Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow:[
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(FontAwesomeIcons.bell, size: 16, color: Colors.black87),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('No new notifications')),
                );
              },
            ),
          ).animate().fade(delay: 200.ms).scale(),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:[
              _buildCalorieOverview(leftCalories),
              const SizedBox(height: 10),
              _buildMacroCards(),
              const SizedBox(height: 12),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                child: const Text(
                  'Meal Suggest',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                ).animate().fade(delay: 500.ms).slideX(begin: -0.1),
              ),
              const SizedBox(height: 10),
              _buildMealSuggestCard(
                mealType: 'Breakfast',
                mealIcon: FontAwesomeIcons.mugHot,
                mealKcal: 344,
                foodName: 'Sandwich',
                foodKcal: 142,
                foodIcon: FontAwesomeIcons.burger,
                progress: _breakfastAdded ? 1.0 : 0.7,
                isCompleted: _breakfastAdded,
                accentColor: const Color(0xFF60A5FA),
                onAdd: () => _addMeal('Breakfast', 344),
                delay: 600,
              ),
              const SizedBox(height: 8),
              _buildMealSuggestCard(
                mealType: 'Lunch',
                mealIcon: FontAwesomeIcons.bowlRice,
                mealKcal: 520,
                foodName: 'Chicken Salad',
                foodKcal: 310,
                foodIcon: FontAwesomeIcons.leaf,
                progress: _lunchAdded ? 1.0 : 0.0,
                isCompleted: _lunchAdded,
                accentColor: const Color(0xFF4ADE80),
                onAdd: () => _addMeal('Lunch', 520),
                delay: 700,
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalorieOverview(int leftCalories) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children:[
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:[
              const Text(
                'Today calorie',
                style: TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w500),
              ).animate().fade(delay: 100.ms).slideY(begin: 0.5),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children:[
                  Text(
                    '$_currentCalories',
                    style: const TextStyle(fontSize: 42, fontWeight: FontWeight.w900, color: Colors.black87),
                  ).animate().scale(delay: 200.ms),
                  const SizedBox(width: 4),
                  const Text(
                    'kcal',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ).animate().fade(delay: 200.ms),
                ],
              ),
            ],
          ),
          SizedBox(
            height: 100,
            width: 100,
            child: Stack(
              alignment: Alignment.center,
              children:[
                PieChart(
                  PieChartData(
                    sectionsSpace: 0,
                    centerSpaceRadius: 38,
                    startDegreeOffset: 270,
                    sections:[
                      PieChartSectionData(
                        value: _currentCalories.toDouble(),
                        color: const Color(0xFF3B82F6),
                        radius: 12,
                        showTitle: false,
                      ),
                      PieChartSectionData(
                        value: leftCalories > 0 ? leftCalories.toDouble() : 0,
                        color: Colors.grey.withValues(alpha: 0.1),
                        radius: 12,
                        showTitle: false,
                      ),
                    ],
                  ),
                ).animate().scale(delay: 300.ms, duration: 600.ms, curve: Curves.easeOutBack),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children:[
                    Text(
                      '$leftCalories',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Colors.black87),
                    ),
                    const Text(
                      'Left',
                      style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500),
                    ),
                  ],
                ).animate().fade(delay: 500.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMacroCards() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      child: Row(
        children:[
          Expanded(
            child: _buildMacroCard(
              icon: FontAwesomeIcons.breadSlice,
              title: 'Carbs',
              value: '231',
              total: '/412',
              accentColor: const Color(0xFFFACC15),
            ).animate().fade(delay: 200.ms).slideY(begin: 0.2),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: _buildMacroCard(
              icon: FontAwesomeIcons.glassWater,
              title: 'Protein',
              value: '51',
              total: '/132',
              accentColor: const Color(0xFF4ADE80),
            ).animate().fade(delay: 300.ms).slideY(begin: 0.2),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: _buildMacroCard(
              icon: FontAwesomeIcons.cheese,
              title: 'Fat',
              value: '131',
              total: '/210',
              accentColor: const Color(0xFFF87171),
            ).animate().fade(delay: 400.ms).slideY(begin: 0.2),
          ),
        ],
      ),
    );
  }

  Widget _buildMacroCard({
    required IconData icon,
    required String title,
    required String value,
    required String total,
    required Color accentColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow:[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: accentColor.withValues(alpha: 0.15), shape: BoxShape.circle),
            child: Icon(icon, size: 14, color: accentColor),
          ),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children:[
              Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.black87)),
              Text(total, style: const TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMealSuggestCard({
    required String mealType,
    required IconData mealIcon,
    required int mealKcal,
    required String foodName,
    required int foodKcal,
    required IconData foodIcon,
    required double progress,
    required bool isCompleted,
    required Color accentColor,
    required VoidCallback onAdd,
    required int delay,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ActivityScreen()),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: accentColor.withValues(alpha: isCompleted ? 0.4 : 0.1), width: 2),
          boxShadow:[
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 5),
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
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: accentColor.withValues(alpha: 0.15), shape: BoxShape.circle),
                      child: Icon(mealIcon, size: 20, color: accentColor),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:[
                        Text(mealType, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
                        const SizedBox(height: 4),
                        Row(
                          children:[
                            const Icon(FontAwesomeIcons.fire, size: 12, color: Colors.grey),
                            const SizedBox(width: 6),
                            Text('$mealKcal kcal', style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                if (!isCompleted)
                  InkWell(
                    onTap: onAdd,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: accentColor,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(FontAwesomeIcons.plus, size: 16, color: Colors.white),
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Colors.black87,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(FontAwesomeIcons.check, size: 16, color: Colors.white),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children:[
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: Icon(foodIcon, size: 16, color: accentColor),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:[
                        Text(foodName, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87)),
                        const SizedBox(height: 4),
                        Row(
                          children:[
                            const Icon(FontAwesomeIcons.fire, size: 10, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text('$foodKcal kcal', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 9),
            Column(
              children:[
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.grey.withValues(alpha: 0.2),
                    valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:[
                    const Text('Total calorie', style: TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500)),
                    Text(
                      isCompleted ? 'Done' : '${mealKcal - foodKcal} left',
                      style: TextStyle(fontSize: 12, color: isCompleted ? accentColor : Colors.black54, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ).animate().fade(delay: delay.ms).slideY(begin: 0.2),
    );
  }
}

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  int _selectedDateIndex = 3;
  TimelineFilter _currentFilter = TimelineFilter.all;

  final List<Map<String, dynamic>> _dates =[
    {'day': 'S', 'date': '09'},
    {'day': 'S', 'date': '10'},
    {'day': 'M', 'date': '11'},
    {'day': 'T', 'date': '12'},
    {'day': 'W', 'date': '13'},
    {'day': 'T', 'date': '14'},
    {'day': 'F', 'date': '15'},
  ];

  late List<Map<String, dynamic>> _timelineItems;

  @override
  void initState() {
    super.initState();
    _loadTimelineForDate();
  }

  void _loadTimelineForDate() {
    // Generate some fake timeline items that differ slightly based on the date
    final int seed = _selectedDateIndex;
    _timelineItems =[
      {
        'time': '6:30\nAM',
        'title': 'Morning Drink',
        'kcal': '50 kcal',
        'icon': FontAwesomeIcons.glassWater,
        'accentColor': const Color(0xFF4ADE80),
        'status': seed <= 3 ? MealStatus.completed : MealStatus.pending,
        'type': TimelineFilter.drinks,
      },
      {
        'time': '',
        'title': 'Breakfast',
        'kcal': '244 kcal',
        'icon': FontAwesomeIcons.mugHot,
        'accentColor': const Color(0xFF60A5FA),
        'status': seed <= 3 ? MealStatus.completed : MealStatus.pending,
        'type': TimelineFilter.meals,
      },
      {
        'time': '',
        'title': 'Morning Snack',
        'kcal': '144 kcal',
        'icon': FontAwesomeIcons.bowlFood,
        'accentColor': const Color(0xFFFACC15),
        'status': seed < 3 ? MealStatus.completed : MealStatus.pending,
        'type': TimelineFilter.snacks,
      },
      {
        'time': '1:30\nPM',
        'title': 'Lunch',
        'kcal': '320 kcal',
        'icon': FontAwesomeIcons.bowlRice,
        'accentColor': const Color(0xFFA855F7),
        'status': seed < 3 ? MealStatus.completed : MealStatus.pending,
        'type': TimelineFilter.meals,
      },
      {
        'time': '7:30\nPM',
        'title': 'Evening Snack',
        'kcal': '300 kcal',
        'icon': FontAwesomeIcons.cookieBite,
        'accentColor': const Color(0xFFF87171),
        'status': MealStatus.pending,
        'type': TimelineFilter.snacks,
      },
      {
        'time': '9:45\nPM',
        'title': 'Dinner',
        'kcal': '213 kcal',
        'icon': FontAwesomeIcons.utensils,
        'accentColor': const Color(0xFF3B82F6),
        'status': MealStatus.pending,
        'type': TimelineFilter.meals,
      },
    ];
  }

  void _toggleMealStatus(int index) {
    setState(() {
      final current = _timelineItems[index]['status'];
      _timelineItems[index]['status'] =
      current == MealStatus.completed ? MealStatus.pending : MealStatus.completed;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredItems = _timelineItems.where((item) {
      if (_currentFilter == TimelineFilter.all) return true;
      return item['type'] == _currentFilter;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow:[
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: const Icon(FontAwesomeIcons.chevronLeft, size: 14, color: Colors.black87),
            onPressed: () => Navigator.pop(context),
          ),
        ).animate().scale(delay: 100.ms),
        title: const Text(
          'Activity Timeline',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
        ).animate().fade(delay: 200.ms),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children:[
            _buildDateSelector(),
            const SizedBox(height: 16),
            _buildFilters(),
            const SizedBox(height: 24),
            Expanded(
              child: filteredItems.isEmpty
                  ? Center(
                child: const Text(
                  'No activities found for this filter.',
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ).animate().fade(),
              )
                  : ListView.builder(
                itemCount: filteredItems.length,
                itemBuilder: (context, index) {
                  final item = filteredItems[index];
                  // Find original index to toggle status correctly
                  final originalIndex = _timelineItems.indexOf(item);
                  return _buildTimelineItem(
                    time: item['time'],
                    title: item['title'],
                    kcal: item['kcal'],
                    icon: item['icon'],
                    accentColor: item['accentColor'],
                    status: item['status'],
                    isLast: index == filteredItems.length - 1,
                    delay: 100 + (index * 100),
                    onToggle: () => _toggleMealStatus(originalIndex),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateSelector() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      height: 90,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow:[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _dates.length,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        itemBuilder: (context, index) {
          final isSelected = _selectedDateIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedDateIndex = index;
                _loadTimelineForDate();
              });
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 6),
              width: 55,
              decoration: BoxDecoration(
                color: isSelected ? Colors.black87 : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                border: isSelected ? null : Border.all(color: Colors.grey.withValues(alpha: 0.2)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _dates[index]['day'],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white70 : Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _dates[index]['date'],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: isSelected ? Colors.white : Colors.black87,
                    ),
                  ),
                ],
              ),
            ).animate().slideY(delay: (50 * index).ms, begin: 0.2).fade(),
          );
        },
      ),
    );
  }

  Widget _buildFilters() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: TimelineFilter.values.map((filter) {
            final isSelected = _currentFilter == filter;
            final String label = filter.toString().split('.').last;
            return GestureDetector(
              onTap: () => setState(() => _currentFilter = filter),
              child: Container(
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF3B82F6) : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: isSelected ? const Color(0xFF3B82F6) : Colors.grey.withValues(alpha: 0.2)),
                  boxShadow: isSelected
                      ?[
                    BoxShadow(
                      color: const Color(0xFF3B82F6).withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    )
                  ]
                      :[],
                ),
                child: Text(
                  label[0].toUpperCase() + label.substring(1),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : Colors.black87,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    ).animate().fade(delay: 300.ms);
  }

  Widget _buildTimelineItem({
    required String time,
    required String title,
    required String kcal,
    required IconData icon,
    required Color accentColor,
    required MealStatus status,
    required bool isLast,
    required int delay,
    required VoidCallback onToggle,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children:[
          SizedBox(
            width: 55,
            child: Column(
              children:[
                if (time.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 24.0),
                    child: Text(
                      time,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54),
                    ).animate().fade(delay: delay.ms),
                  ),
              ],
            ),
          ),
          Container(
            width: 2,
            color: isLast ? Colors.transparent : Colors.grey.withValues(alpha: 0.2),
            margin: const EdgeInsets.symmetric(horizontal: 12),
          ).animate().scaleY(delay: delay.ms, alignment: Alignment.topCenter),
          Expanded(
            child: GestureDetector(
              onTap: () {
                if (title.toLowerCase().contains('breakfast') || title.toLowerCase().contains('lunch') || title.toLowerCase().contains('dinner')) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const MealDetailScreen()),
                  );
                } else {
                  onToggle();
                }
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 16, top: 12, right: 7),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
                  boxShadow:[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children:[
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: accentColor.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(icon, size: 16, color: accentColor),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children:[
                            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                            const SizedBox(height: 4),
                            Text(kcal, style: const TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: onToggle,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: status == MealStatus.completed ? const Color(0xFF4ADE80) : Colors.transparent,
                          border: Border.all(
                            color: status == MealStatus.completed ? const Color(0xFF4ADE80) : Colors.grey.shade300,
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          FontAwesomeIcons.check,
                          size: 12,
                          color: status == MealStatus.completed ? Colors.white : Colors.transparent,
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().slideX(delay: delay.ms, begin: 0.2).fade(),
            ),
          ),
        ],
      ),
    );
  }
}

class MealDetailScreen extends StatefulWidget {
  const MealDetailScreen({super.key});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  bool _isAdded = false;

  final List<Map<String, dynamic>> _ingredients =[
    {'icon': FontAwesomeIcons.carrot, 'color': Colors.orange, 'label': 'Vegetables'},
    {'icon': FontAwesomeIcons.appleWhole, 'color': Colors.lightGreen, 'label': 'Protein'},
    {'icon': FontAwesomeIcons.lemon, 'color': Colors.redAccent, 'label': 'Fruit'},
    {'icon': FontAwesomeIcons.wheatAwn, 'color': Colors.amber, 'label': 'Carbs'},
  ];

  void _toggleAdded() {
    setState(() {
      _isAdded = !_isAdded;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isAdded ? 'Meal logged successfully!' : 'Meal removed from log.'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow:[
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: const Icon(FontAwesomeIcons.chevronLeft, size: 14, color: Colors.black87),
            onPressed: () => Navigator.pop(context),
          ),
        ).animate().scale(delay: 100.ms),
        title: const Text(
          'Meal Details',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
        ).animate().fade(delay: 200.ms),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:[
              _buildHeaderCard(),
              const SizedBox(height: 24),
              _buildImageSection(),
              const SizedBox(height: 24),
              _buildIngredientsSection(),
              const SizedBox(height: 24),
              _buildAiSuggestCard(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children:[
          Row(
            children:[
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF60A5FA).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(FontAwesomeIcons.bowlFood, size: 20, color: Color(0xFF3B82F6)),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const[
                  Text('Breakfast', style: TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w600)),
                  SizedBox(height: 4),
                  Text('344 kcal', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Colors.black87)),
                ],
              ),
            ],
          ),
          GestureDetector(
            onTap: _toggleAdded,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              decoration: BoxDecoration(
                color: _isAdded ? const Color(0xFF4ADE80) : Colors.black87,
                borderRadius: BorderRadius.circular(24),
                boxShadow:[
                  BoxShadow(
                    color: (_isAdded ? const Color(0xFF4ADE80) : Colors.black87).withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                _isAdded ? 'Added' : 'Add',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ),
        ],
      ),
    ).animate().slideY(delay: 300.ms, begin: -0.1).fade();
  }

  Widget _buildImageSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow:[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children:[
          const Text('Morning Delight', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.black87)).animate().fade(delay: 400.ms),
          const SizedBox(height: 8),
          const Text('Healthy start to your day.', style: TextStyle(fontSize: 14, color: Colors.grey)).animate().fade(delay: 500.ms),
          const SizedBox(height: 24),
          Center(
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 8),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.network(
                  'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?q=80&w=800&auto=format&fit=crop',
                  fit: BoxFit.cover,
                ),
              ),
            ).animate().scale(delay: 600.ms, duration: 600.ms, curve: Curves.easeOutBack),
          ),
        ],
      ),
    );
  }

  Widget _buildIngredientsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children:[
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 7),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:[
              const Text('Ingredients', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)).animate().fade(delay: 700.ms),
              const Text('See all', style: TextStyle(fontSize: 14, color: Color(0xFF3B82F6), fontWeight: FontWeight.w600)).animate().fade(delay: 700.ms),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 7),
          height: 60,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: _ingredients.length,
            itemBuilder: (context, index) {
              final ingredient = _ingredients[index];
              return _buildIngredientChip(
                icon: ingredient['icon'],
                iconColor: ingredient['color'],
                label: ingredient['label'],
                delay: 800 + (index * 100),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildIngredientChip({
    required IconData icon,
    required Color iconColor,
    required String label,
    required int delay,
  }) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
        boxShadow:[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children:[
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 14, color: iconColor),
          ),
          const SizedBox(width: 10),
          Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
        ],
      ),
    ).animate().slideX(delay: delay.ms, begin: 0.2).fade();
  }

  Widget _buildAiSuggestCard() {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AIFoodSuggestScreen()),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFA855F7).withValues(alpha: 0.3), width: 1.5),
          boxShadow:[
            BoxShadow(
              color: const Color(0xFFA855F7).withValues(alpha: 0.05),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children:[
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    color: Color(0xFFA855F7),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(FontAwesomeIcons.wandMagicSparkles, size: 16, color: Colors.white),
                ),
                const SizedBox(width: 12),
                const Text('AI Suggestion', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
                const Spacer(),
                const Icon(FontAwesomeIcons.chevronRight, size: 14, color: Colors.grey),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              'Add more nuts and seeds to your breakfast to improve your healthy fat intake and stay full longer.',
              style: TextStyle(fontSize: 15, color: Colors.black54, height: 1.5),
            ),
          ],
        ),
      ).animate().fade(delay: 1100.ms).slideY(begin: 0.2),
    );
  }
}

class AIFoodSuggestScreen extends StatefulWidget {
  const AIFoodSuggestScreen({super.key});

  @override
  State<AIFoodSuggestScreen> createState() => _AIFoodSuggestScreenState();
}

class _AIFoodSuggestScreenState extends State<AIFoodSuggestScreen> {
  bool _isGenerating = true;
  List<Map<String, dynamic>> _aiSuggestions =[];

  @override
  void initState() {
    super.initState();
    _simulateAIGeneration();
  }

  void _simulateAIGeneration() async {
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      setState(() {
        _isGenerating = false;
        _aiSuggestions =[
          {
            'title': 'Chia Seed Pudding',
            'kcal': 220,
            'desc': 'Rich in Omega-3, great for morning energy.',
            'icon': FontAwesomeIcons.seedling,
            'color': const Color(0xFF4ADE80),
          },
          {
            'title': 'Almond Butter Toast',
            'kcal': 280,
            'desc': 'Whole grain toast with a thick layer of raw almond butter.',
            'icon': FontAwesomeIcons.breadSlice,
            'color': const Color(0xFFFACC15),
          },
          {
            'title': 'Greek Yogurt & Walnuts',
            'kcal': 190,
            'desc': 'High protein yogurt topped with crushed walnuts.',
            'icon': FontAwesomeIcons.bowlRice,
            'color': const Color(0xFF60A5FA),
          },
        ];
      });
    }
  }

  void _acceptSuggestion(int index) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${_aiSuggestions[index]['title']} added to your plan!'),
        backgroundColor: Colors.black87,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow:[
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: const Icon(FontAwesomeIcons.chevronLeft, size: 14, color: Colors.black87),
            onPressed: () => Navigator.pop(context),
          ),
        ).animate().scale(),
        title: const Text(
          'AI Nutritionist',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
        ).animate().fade(),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:[
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFFA855F7),
                borderRadius: BorderRadius.circular(24),
                boxShadow:[
                  BoxShadow(
                    color: const Color(0xFFA855F7).withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children:[
                  const Icon(FontAwesomeIcons.wandMagicSparkles, size: 40, color: Colors.white).animate().scale(curve: Curves.easeOutBack, duration: 600.ms),
                  const SizedBox(height: 16),
                  const Text(
                    'Enhancing Your Meal',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Based on your macro needs, we are finding the perfect additions.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ).animate().slideY(begin: -0.1).fade(),
            const SizedBox(height: 32),
            Expanded(
              child: _isGenerating
                  ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children:[
                    const CircularProgressIndicator(color: Color(0xFFA855F7)),
                    const SizedBox(height: 24),
                    const Text('Analyzing ingredients...', style: TextStyle(color: Colors.grey, fontSize: 16)).animate().fade().shimmer(duration: 1000.ms),
                  ],
                ),
              )
                  : ListView.builder(
                itemCount: _aiSuggestions.length,
                itemBuilder: (context, index) {
                  final suggestion = _aiSuggestions[index];
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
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
                      children: [
                        Row(
                          children:[
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: (suggestion['color'] as Color).withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(suggestion['icon'] as IconData, size: 16, color: suggestion['color'] as Color),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children:[
                                  Text(
                                    suggestion['title'] as String,
                                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${suggestion['kcal']} kcal',
                                    style: const TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          suggestion['desc'] as String,
                          style: const TextStyle(fontSize: 14, color: Colors.black54, height: 1.4),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () => _acceptSuggestion(index),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFA855F7),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                              elevation: 0,
                            ),
                            child: const Text('Add to Plan', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ],
                    ),
                  ).animate().slideX(begin: 0.1, delay: (index * 100).ms).fade();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}