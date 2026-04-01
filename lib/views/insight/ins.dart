import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Constants & Colors ---

const Color darkTextColor = Color(0xFF2D3142);
const Color greyTextColor = Color(0xFF9C9EB9);
const Color cardBgColor = Colors.white;

const Color blueBar = Color(0xFF4A3AFF);
const Color yellowBar = Color(0xFFFFB84C);
const Color redBar = Color(0xFFFF4A4A);
const Color trackBgColor = Color(0xFFF9F9FB);

const Color greenAccent = Color(0xFF4CAF50);

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums ---

enum FoodCategory { all, fruits, nuts, vegetables }

enum ChartView { weekly, monthly }

// ============================================================================
// SCREEN 1: INSIGHT SCREEN
// ============================================================================

class InsightScreenqaa extends StatefulWidget {
  const InsightScreenqaa({super.key});

  @override
  State<InsightScreenqaa> createState() => _InsightScreenqaaState();
}

class _InsightScreenqaaState extends State<InsightScreenqaa> {
  ChartView _selectedView = ChartView.weekly;

  void _navigateToDailyLog(FoodCategory category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DailyLogScreen(initialCategory: category),
      ),
    );
  }

  void _navigateToGoalSetting() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const GoalSettingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: darkTextColor,
            size: 20,
          ),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ),
        title: const Text(
          'Insight',
          style: TextStyle(
            color: darkTextColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14.0),
            child: GestureDetector(
              onTap: _navigateToGoalSetting,
              child: const CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(profileImageUrl),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header & Toggle
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Today's Calorie Intake",
                        style: TextStyle(
                          color: greyTextColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ).animate().fadeIn(delay: 100.ms).slideX(),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(4.0),
                        decoration: BoxDecoration(
                          color: cardBgColor,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 5,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            _buildViewToggle(ChartView.weekly, 'Week'),
                            _buildViewToggle(ChartView.monthly, 'Month'),
                          ],
                        ),
                      ).animate().fadeIn(delay: 200.ms),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Chart Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(13.0),
                  decoration: BoxDecoration(
                    color: cardBgColor,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Summary',
                            style: TextStyle(
                              color: darkTextColor,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            _selectedView == ChartView.weekly
                                ? 'Total: 12,500 kcal'
                                : 'Total: 45,000 kcal',
                            style: const TextStyle(
                              color: darkTextColor,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 240,
                        child:
                            BarChart(
                                  key: ValueKey(_selectedView),
                                  BarChartData(
                                    alignment: BarChartAlignment.spaceAround,
                                    maxY: 500,
                                    barTouchData: BarTouchData(enabled: false),
                                    titlesData: FlTitlesData(
                                      show: true,
                                      bottomTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          getTitlesWidget: (value, meta) {
                                            const style = TextStyle(
                                              color: greyTextColor,
                                              fontSize: 10,
                                              fontWeight: FontWeight.w600,
                                            );
                                            String text =
                                                _selectedView ==
                                                    ChartView.weekly
                                                ? [
                                                    'M',
                                                    'T',
                                                    'W',
                                                    'T',
                                                    'F',
                                                    'S',
                                                    'S',
                                                  ][value.toInt() % 7]
                                                : '0${value.toInt() + 1}';
                                            return SideTitleWidget(
                                              axisSide: meta.axisSide,
                                              child: Text(text, style: style),
                                            );
                                          },
                                        ),
                                      ),
                                      leftTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          reservedSize: 30,
                                          interval: 100,
                                          getTitlesWidget: (value, meta) {
                                            if (value == 0) {
                                              return const SizedBox();
                                            }
                                            return Text(
                                              value.toInt().toString(),
                                              style: const TextStyle(
                                                color: greyTextColor,
                                                fontSize: 10,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            );
                                          },
                                        ),
                                      ),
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
                                    ),
                                    gridData: FlGridData(show: false),
                                    borderData: FlBorderData(show: false),
                                    barGroups: _selectedView == ChartView.weekly
                                        ? _getWeeklyChartData()
                                        : _getMonthlyChartData(),
                                  ),
                                )
                                .animate()
                                .fadeIn(duration: 600.ms)
                                .scaleY(
                                  alignment: Alignment.bottomCenter,
                                  curve: Curves.easeOutBack,
                                ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                const Text(
                  'Food Categories',
                  style: TextStyle(
                    color: darkTextColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn(delay: 300.ms),
                const SizedBox(height: 8),

                // Food Category Cards
                FoodCategoryItem(
                  category: FoodCategory.fruits,
                  emojiTitle: "🍇🍌🍊",
                  title: "Fruits",
                  calories: "165 Cal",
                  onTap: () => _navigateToDailyLog(FoodCategory.fruits),
                  delay: 400,
                ),
                const SizedBox(height: 8),
                FoodCategoryItem(
                  category: FoodCategory.nuts,
                  emojiTitle: "🌰🥜",
                  title: "Nuts & Seeds",
                  calories: "1200 Cal",
                  onTap: () => _navigateToDailyLog(FoodCategory.nuts),
                  delay: 500,
                ),
                const SizedBox(height: 8),
                FoodCategoryItem(
                  category: FoodCategory.vegetables,
                  emojiTitle: "🥦🥕🥗",
                  title: "Vegetables",
                  calories: "320 Cal",
                  onTap: () => _navigateToDailyLog(FoodCategory.vegetables),
                  delay: 600,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildViewToggle(ChartView view, String label) {
    final bool isSelected = _selectedView == view;
    return GestureDetector(
      onTap: () => setState(() => _selectedView = view),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? darkTextColor : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? cardBgColor : greyTextColor,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  List<BarChartGroupData> _getWeeklyChartData() {
    return [
      _buildStackedBar(0, [SegData(blueBar, 100), SegData(yellowBar, 80)]),
      _buildStackedBar(1, [
        SegData(blueBar, 60),
        SegData(yellowBar, 140),
        SegData(redBar, 100),
      ]),
      _buildStackedBar(2, [SegData(blueBar, 150), SegData(redBar, 120)]),
      _buildStackedBar(3, [
        SegData(blueBar, 50),
        SegData(yellowBar, 140),
        SegData(redBar, 230),
      ]),
      _buildStackedBar(4, [SegData(blueBar, 100), SegData(redBar, 180)]),
      _buildStackedBar(5, [
        SegData(blueBar, 60),
        SegData(yellowBar, 40),
        SegData(redBar, 160),
      ]),
      _buildStackedBar(6, [
        SegData(blueBar, 40),
        SegData(yellowBar, 100),
        SegData(redBar, 40),
      ]),
    ];
  }

  List<BarChartGroupData> _getMonthlyChartData() {
    return List.generate(10, (index) {
      return _buildStackedBar(index, [
        SegData(blueBar, 50.0 + (index * 10)),
        SegData(yellowBar, 100.0 - (index * 5)),
        SegData(redBar, 40.0 + (index * 15)),
      ]);
    });
  }

  BarChartGroupData _buildStackedBar(int x, List<SegData> segments) {
    List<BarChartRodStackItem> stackItems = [];
    double currentY = 0;
    const double gapSize = 8;

    for (int i = 0; i < segments.length; i++) {
      double startY = currentY;
      double endY = currentY + segments[i].value;
      stackItems.add(BarChartRodStackItem(startY, endY, segments[i].color));
      currentY = endY;
      if (i < segments.length - 1) currentY += gapSize;
    }

    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: currentY,
          width: 14,
          borderRadius: BorderRadius.circular(10),
          rodStackItems: stackItems,
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 500,
            color: trackBgColor,
          ),
          color: Colors.transparent,
        ),
      ],
    );
  }
}

class SegData {
  final Color color;
  final double value;
  SegData(this.color, this.value);
}

class FoodCategoryItem extends StatelessWidget {
  final FoodCategory category;
  final String emojiTitle;
  final String title;
  final String calories;
  final VoidCallback onTap;
  final int delay;

  const FoodCategoryItem({
    super.key,
    required this.category,
    required this.emojiTitle,
    required this.title,
    required this.calories,
    required this.onTap,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7.0),
        padding: const EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          color: cardBgColor,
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
                color: trackBgColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(emojiTitle, style: const TextStyle(fontSize: 24)),
            ).animate().scale(
              delay: (delay + 100).ms,
              curve: Curves.easeOutBack,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: darkTextColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    calories,
                    style: const TextStyle(
                      color: greyTextColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: greyTextColor),
          ],
        ),
      ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.1),
    );
  }
}

// ============================================================================
// SCREEN 2: DAILY LOG SCREEN
// ============================================================================

class DailyLogScreen extends StatefulWidget {
  final FoodCategory initialCategory;
  const DailyLogScreen({super.key, required this.initialCategory});

  @override
  State<DailyLogScreen> createState() => _DailyLogScreenState();
}

class _DailyLogScreenState extends State<DailyLogScreen> {
  late FoodCategory _selectedCategory;
  String _searchQuery = '';

  final List<Map<String, dynamic>> _allFoods = [
    {
      'name': 'Banana',
      'cat': FoodCategory.fruits,
      'emoji': '🍌',
      'cal': 105,
      'prot': 1,
      'fat': 0,
      'carb': 27,
    },
    {
      'name': 'Orange',
      'cat': FoodCategory.fruits,
      'emoji': '🍊',
      'cal': 62,
      'prot': 1,
      'fat': 0,
      'carb': 15,
    },
    {
      'name': 'Almonds',
      'cat': FoodCategory.nuts,
      'emoji': '🥜',
      'cal': 164,
      'prot': 6,
      'fat': 14,
      'carb': 6,
    },
    {
      'name': 'Walnuts',
      'cat': FoodCategory.nuts,
      'emoji': '🌰',
      'cal': 185,
      'prot': 4,
      'fat': 18,
      'carb': 4,
    },
    {
      'name': 'Broccoli',
      'cat': FoodCategory.vegetables,
      'emoji': '🥦',
      'cal': 55,
      'prot': 4,
      'fat': 1,
      'carb': 11,
    },
    {
      'name': 'Carrots',
      'cat': FoodCategory.vegetables,
      'emoji': '🥕',
      'cal': 41,
      'prot': 1,
      'fat': 0,
      'carb': 10,
    },
    {
      'name': 'Salad Bowl',
      'cat': FoodCategory.vegetables,
      'emoji': '🥗',
      'cal': 120,
      'prot': 3,
      'fat': 5,
      'carb': 15,
    }, {
      'name': 'Banana',
      'cat': FoodCategory.fruits,
      'emoji': '🍌',
      'cal': 105,
      'prot': 1,
      'fat': 0,
      'carb': 27,
    },
    {
      'name': 'Orange',
      'cat': FoodCategory.fruits,
      'emoji': '🍊',
      'cal': 62,
      'prot': 1,
      'fat': 0,
      'carb': 15,
    },
    {
      'name': 'Almonds',
      'cat': FoodCategory.nuts,
      'emoji': '🥜',
      'cal': 164,
      'prot': 6,
      'fat': 14,
      'carb': 6,
    },
    {
      'name': 'Walnuts',
      'cat': FoodCategory.nuts,
      'emoji': '🌰',
      'cal': 185,
      'prot': 4,
      'fat': 18,
      'carb': 4,
    },
    {
      'name': 'Broccoli',
      'cat': FoodCategory.vegetables,
      'emoji': '🥦',
      'cal': 55,
      'prot': 4,
      'fat': 1,
      'carb': 11,
    },
    {
      'name': 'Carrots',
      'cat': FoodCategory.vegetables,
      'emoji': '🥕',
      'cal': 41,
      'prot': 1,
      'fat': 0,
      'carb': 10,
    },
    {
      'name': 'Salad Bowl',
      'cat': FoodCategory.vegetables,
      'emoji': '🥗',
      'cal': 120,
      'prot': 3,
      'fat': 5,
      'carb': 15,
    }, {
      'name': 'Banana',
      'cat': FoodCategory.fruits,
      'emoji': '🍌',
      'cal': 105,
      'prot': 1,
      'fat': 0,
      'carb': 27,
    },
    {
      'name': 'Orange',
      'cat': FoodCategory.fruits,
      'emoji': '🍊',
      'cal': 62,
      'prot': 1,
      'fat': 0,
      'carb': 15,
    },
    {
      'name': 'Almonds',
      'cat': FoodCategory.nuts,
      'emoji': '🥜',
      'cal': 164,
      'prot': 6,
      'fat': 14,
      'carb': 6,
    },
    {
      'name': 'Walnuts',
      'cat': FoodCategory.nuts,
      'emoji': '🌰',
      'cal': 185,
      'prot': 4,
      'fat': 18,
      'carb': 4,
    },
    {
      'name': 'Broccoli',
      'cat': FoodCategory.vegetables,
      'emoji': '🥦',
      'cal': 55,
      'prot': 4,
      'fat': 1,
      'carb': 11,
    },
    {
      'name': 'Carrots',
      'cat': FoodCategory.vegetables,
      'emoji': '🥕',
      'cal': 41,
      'prot': 1,
      'fat': 0,
      'carb': 10,
    },
    {
      'name': 'Salad Bowl',
      'cat': FoodCategory.vegetables,
      'emoji': '🥗',
      'cal': 120,
      'prot': 3,
      'fat': 5,
      'carb': 15,
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
  }

  List<Map<String, dynamic>> get _filteredFoods {
    return _allFoods.where((food) {
      final matchesCat =
          _selectedCategory == FoodCategory.all ||
          food['cat'] == _selectedCategory;
      final matchesSearch = (food['name'] as String).toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      return matchesCat && matchesSearch;
    }).toList();
  }

  void _goToDetail(Map<String, dynamic> food) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => FoodDetailScreen(foodData: food)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: darkTextColor,
            size: 20,
          ),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ),
        title: const Text(
          'Food Log',
          style: TextStyle(
            color: darkTextColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Search Bar
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 4.0,
                ),
                decoration: BoxDecoration(
                  color: cardBgColor,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TextField(
                  onChanged: (val) => setState(() => _searchQuery = val),
                  decoration: const InputDecoration(
                    hintText: 'Search food...',
                    hintStyle: TextStyle(color: greyTextColor, fontSize: 15),
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: greyTextColor),
                  ),
                ),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
              const SizedBox(height: 10),

              // Categories
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: FoodCategory.values.map((cat) {
                    final isSelected = _selectedCategory == cat;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedCategory = cat),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 12.0,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? darkTextColor : cardBgColor,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected
                                ? darkTextColor
                                : greyTextColor.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Text(
                          cat.name.toUpperCase(),
                          style: TextStyle(
                            color: isSelected ? cardBgColor : greyTextColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.1),
              ),
              const SizedBox(height: 12),

              // Food List
              Expanded(
                child: _filteredFoods.isEmpty
                    ? const Center(
                        child: Text(
                          'No food found.',
                          style: TextStyle(color: greyTextColor),
                        ),
                      )
                    : ListView.separated(
                        itemCount: _filteredFoods.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final food = _filteredFoods[index];
                          return GestureDetector(
                            onTap: () => _goToDetail(food),
                            child:
                                Container(
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 7.0,
                                      ),
                                      padding: const EdgeInsets.all(11.0),
                                      decoration: BoxDecoration(
                                        color: cardBgColor,
                                        borderRadius: BorderRadius.circular(20),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withValues(
                                              alpha: 0.03,
                                            ),
                                            blurRadius: 5,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: trackBgColor,
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                            ),
                                            child: Text(
                                              food['emoji'] as String,
                                              style: const TextStyle(
                                                fontSize: 24,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  food['name'] as String,
                                                  style: const TextStyle(
                                                    color: darkTextColor,
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  '${food['cal']} kcal',
                                                  style: const TextStyle(
                                                    color: greenAccent,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const Icon(
                                            Icons.add_circle,
                                            color: darkTextColor,
                                            size: 28,
                                          ),
                                        ],
                                      ),
                                    )
                                    .animate()
                                    .fadeIn(delay: (400 + index * 50).ms)
                                    .slideX(begin: 0.05),
                          );
                        },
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
// SCREEN 3: FOOD DETAIL SCREEN
// ============================================================================

class FoodDetailScreen extends StatefulWidget {
  final Map<String, dynamic> foodData;
  const FoodDetailScreen({super.key, required this.foodData});

  @override
  State<FoodDetailScreen> createState() => _FoodDetailScreenState();
}

class _FoodDetailScreenState extends State<FoodDetailScreen> {
  int _servings = 1;

  void _adjustServings(int delta) {
    setState(() {
      _servings = (_servings + delta).clamp(1, 10);
    });
  }

  void _logFood() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${widget.foodData['name']} logged successfully!'),
        backgroundColor: greenAccent,
        behavior: SnackBarBehavior.floating,
      ),
    );
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && Navigator.canPop(context)) Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final int cal = (widget.foodData['cal'] as int) * _servings;
    final int prot = (widget.foodData['prot'] as int) * _servings;
    final int fat = (widget.foodData['fat'] as int) * _servings;
    final int carb = (widget.foodData['carb'] as int) * _servings;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: darkTextColor,
            size: 20,
          ),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ),
        title: const Text(
          'Detail',
          style: TextStyle(
            color: darkTextColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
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
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(40.0),
                        decoration: BoxDecoration(
                          color: trackBgColor,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Text(
                          widget.foodData['emoji'] as String,
                          style: const TextStyle(fontSize: 80),
                        ),
                      ).animate().scale(
                        duration: 500.ms,
                        curve: Curves.easeOutBack,
                      ),
                      const SizedBox(height: 24),

                      Text(
                        widget.foodData['name'] as String,
                        style: const TextStyle(
                          color: darkTextColor,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ).animate().fadeIn(delay: 200.ms),
                      const SizedBox(height: 32),

                      // Servings Adjuster
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(16.0),
                        decoration: BoxDecoration(
                          color: cardBgColor,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Servings',
                              style: TextStyle(
                                color: darkTextColor,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () => _adjustServings(-1),
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: trackBgColor,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.remove,
                                      color: darkTextColor,
                                      size: 20,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                SizedBox(
                                  width: 30,
                                  child: Text(
                                    '$_servings',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: darkTextColor,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ).animate(key: ValueKey(_servings)).scale(),
                                ),
                                const SizedBox(width: 16),
                                GestureDetector(
                                  onTap: () => _adjustServings(1),
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: const BoxDecoration(
                                      color: darkTextColor,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.add,
                                      color: cardBgColor,
                                      size: 20,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),
                      const SizedBox(height: 24),

                      // Macros Pie Chart
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(24.0),
                        decoration: BoxDecoration(
                          color: cardBgColor,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              '$cal kcal',
                              style: const TextStyle(
                                color: darkTextColor,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ).animate(key: ValueKey(cal)).fadeIn(),
                            const SizedBox(height: 32),
                            SizedBox(
                                  height: 180,
                                  child: PieChart(
                                    PieChartData(
                                      sectionsSpace: 4,
                                      centerSpaceRadius: 50,
                                      sections: [
                                        PieChartSectionData(
                                          color: blueBar,
                                          value: prot.toDouble() > 0
                                              ? prot.toDouble()
                                              : 1,
                                          title: '${prot}g',
                                          radius: 40,
                                          titleStyle: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: cardBgColor,
                                          ),
                                        ),
                                        PieChartSectionData(
                                          color: yellowBar,
                                          value: fat.toDouble() > 0
                                              ? fat.toDouble()
                                              : 1,
                                          title: '${fat}g',
                                          radius: 40,
                                          titleStyle: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: cardBgColor,
                                          ),
                                        ),
                                        PieChartSectionData(
                                          color: redBar,
                                          value: carb.toDouble() > 0
                                              ? carb.toDouble()
                                              : 1,
                                          title: '${carb}g',
                                          radius: 40,
                                          titleStyle: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: cardBgColor,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                .animate(key: ValueKey(_servings))
                                .scale(
                                  duration: 500.ms,
                                  curve: Curves.easeOutBack,
                                ),
                            const SizedBox(height: 32),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                _buildLegend(blueBar, 'Protein'),
                                _buildLegend(yellowBar, 'Fat'),
                                _buildLegend(redBar, 'Carbs'),
                              ],
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.1),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),

              // Action Button
              GestureDetector(
                onTap: _logFood,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.symmetric(vertical: 18.0),
                  decoration: BoxDecoration(
                    color: darkTextColor,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: darkTextColor.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      'Log Food',
                      style: TextStyle(
                        color: cardBgColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ).animate().scale(delay: 500.ms),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLegend(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            color: greyTextColor,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// SCREEN 4: GOAL SETTING SCREEN
// ============================================================================

class GoalSettingScreen extends StatefulWidget {
  const GoalSettingScreen({super.key});

  @override
  State<GoalSettingScreen> createState() => _GoalSettingScreenState();
}

class _GoalSettingScreenState extends State<GoalSettingScreen> {
  double _proteinTarget = 120;
  double _fatTarget = 60;
  double _carbsTarget = 200;

  int get _totalCalories =>
      (_proteinTarget * 4 + _carbsTarget * 4 + _fatTarget * 9).round();

  void _saveGoals() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Nutrition goals updated!'),
        backgroundColor: greenAccent,
        behavior: SnackBarBehavior.floating,
      ),
    );
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && Navigator.canPop(context)) Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: darkTextColor,
            size: 20,
          ),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ),
        title: const Text(
          'Nutrition Goals',
          style: TextStyle(
            color: darkTextColor,
            fontSize: 20,
            fontWeight: FontWeight.bold,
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
                      // Total Calories Summary
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(32.0),
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: darkTextColor,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: darkTextColor.withValues(alpha: 0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            const Text(
                              'Daily Calorie Target',
                              style: TextStyle(
                                color: greyTextColor,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              '$_totalCalories kcal',
                              style: const TextStyle(
                                color: cardBgColor,
                                fontSize: 40,
                                fontWeight: FontWeight.bold,
                              ),
                            ).animate(key: ValueKey(_totalCalories)).scale(),
                          ],
                        ),
                      ).animate().fadeIn(duration: 500.ms).slideY(begin: -0.1),
                      const SizedBox(height: 32),

                      // Macro Sliders
                      _buildMacroSliderCard(
                        'Protein (g)',
                        _proteinTarget,
                        50,
                        250,
                        blueBar,
                        (val) {
                          setState(() => _proteinTarget = val);
                        },
                        200,
                      ),
                      const SizedBox(height: 16),
                      _buildMacroSliderCard(
                        'Fat (g)',
                        _fatTarget,
                        30,
                        150,
                        yellowBar,
                        (val) {
                          setState(() => _fatTarget = val);
                        },
                        300,
                      ),
                      const SizedBox(height: 16),
                      _buildMacroSliderCard(
                        'Carbs (g)',
                        _carbsTarget,
                        50,
                        400,
                        redBar,
                        (val) {
                          setState(() => _carbsTarget = val);
                        },
                        400,
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),

              // Save Button
              GestureDetector(
                onTap: _saveGoals,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.symmetric(vertical: 18.0),
                  decoration: BoxDecoration(
                    color: greenAccent,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: greenAccent.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      'Save Goals',
                      style: TextStyle(
                        color: cardBgColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ).animate().scale(delay: 500.ms),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMacroSliderCard(
    String label,
    double value,
    double min,
    double max,
    Color activeColor,
    ValueChanged<double> onChanged,
    int delay,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7.0),
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: cardBgColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: darkTextColor,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: trackBgColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${value.round()}g',
                  style: TextStyle(
                    color: activeColor,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: activeColor,
              inactiveTrackColor: trackBgColor,
              thumbColor: activeColor,
              trackHeight: 8.0,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12.0),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 24.0),
            ),
            child: Slider(
              value: value,
              min: min,
              max: max,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms).slideX(begin: 0.1);
  }
}
