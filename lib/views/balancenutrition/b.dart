import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

enum Status { pending, completed }
enum TimeFrame { week, month, year }
enum DietType { vegan, keto, paleo, standard }

class BalancesNutritionScreen extends StatefulWidget {
  const BalancesNutritionScreen({super.key});

  @override
  State<BalancesNutritionScreen> createState() => _BalancesNutritionScreenState();
}

class _BalancesNutritionScreenState extends State<BalancesNutritionScreen> {
  DateTime _selectedDate = DateTime.now();
  final String _profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          padding: EdgeInsets.zero,
          icon: const Icon(
            FontAwesomeIcons.chevronLeft,
            size: 14,
            color: Colors.black87,
          ),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ).animate().scale(
          delay: 100.ms,
          duration: 400.ms,
          curve: Curves.easeOutBack,
        ),
        title: const Text(
          'Balances Nutrition',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ).animate().fade(delay: 200.ms).slideY(begin: -0.2),
        actions:[
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 7),
            padding: const EdgeInsets.all(9),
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
            child: InkWell(
              onTap: _pickDate,
              child: const Icon(
                FontAwesomeIcons.calendar,
                size: 16,
                color: Colors.black87,
              ),
            ),
          ).animate().scale(
            delay: 300.ms,
            duration: 400.ms,
            curve: Curves.easeOutBack,
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 7),
            padding: const EdgeInsets.all(9),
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
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NutritionProfileScreen(),
                  ),
                );
              },
              child: ClipOval(
                child: Image.network(
                  _profileImageUrl,
                  width: 24,
                  height: 24,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ).animate().scale(
            delay: 400.ms,
            duration: 400.ms,
            curve: Curves.easeOutBack,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:[
              Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  child: const Text(
                    "Today's Status",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ).animate().fade(delay: 400.ms).slideX(begin: -0.1),
              const SizedBox(height: 10),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(16),
                height: 300,
                width: double.infinity,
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
                child: Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children:[
                    PieChart(
                      PieChartData(
                        centerSpaceRadius: 95,
                        sectionsSpace: 0,
                        sections:[
                          PieChartSectionData(
                            value: 100,
                            color: Colors.grey.withValues(alpha: 0.1),
                            radius: 18,
                            showTitle: false,
                          ),
                        ],
                      ),
                    ).animate().fade(delay: 500.ms, duration: 600.ms),
                    PieChart(
                      PieChartData(
                        centerSpaceRadius: 95,
                        sectionsSpace: 8,
                        startDegreeOffset: -90,
                        sections:[
                          _buildChartSection(
                            value: 8,
                            color: const Color(0xFF60A5FA),
                            title: '8%',
                          ),
                          _buildChartSection(
                            value: 30,
                            color: const Color(0xFFFACC15),
                            title: '30%',
                          ),
                          _buildChartSection(
                            value: 21,
                            color: const Color(0xFF4ADE80),
                            title: '21%',
                          ),
                          _buildChartSection(
                            value: 30,
                            color: const Color(0xFF3B82F6),
                            title: '30%',
                          ),
                          _buildChartSection(
                            value: 11,
                            color: const Color(0xFFA855F7),
                            title: '11%',
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .scale(
                      delay: 600.ms,
                      duration: 800.ms,
                      curve: Curves.easeOutBack,
                    )
                        .fade(duration: 800.ms),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children:[
                        const Icon(
                          FontAwesomeIcons.fire,
                          color: Color(0xFF4ADE80),
                          size: 28,
                        ).animate().scale(delay: 700.ms, curve: Curves.bounceOut),
                        const SizedBox(height: 8),
                        const Text(
                          '1420',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w900,
                            color: Colors.black87,
                          ),
                        ).animate().fade(delay: 800.ms).slideY(begin: 0.2),
                        const Text(
                          'Kcal Gained',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ).animate().fade(delay: 900.ms).slideY(begin: 0.2),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              _buildMealCard(
                title: 'Breakfast',
                rangeKcal: '270-380 Kcal',
                actualKcal: '320 Kcal',
                accentColor: const Color(0xFFFACC15),
                mainImageUrl:
                'https://images.unsplash.com/photo-1533089860892-a7c6f0a88666?w=150&q=80',
                delay: 1000,
              ),
              const SizedBox(height: 8),
              _buildMealCard(
                title: 'Lunch',
                rangeKcal: '270-400 Kcal',
                actualKcal: '400 Kcal',
                accentColor: const Color(0xFF4ADE80),
                mainImageUrl:
                'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=150&q=80',
                delay: 1100,
              ),
              const SizedBox(height: 8),
              _buildMealCard(
                title: 'Snack',
                rangeKcal: '400-600 Kcal',
                actualKcal: '480 Kcal',
                accentColor: const Color(0xFF60A5FA),
                mainImageUrl:
                'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=150&q=80',
                delay: 1200,
              ),
              const SizedBox(height: 8),
              _buildMealCard(
                title: 'Dinner',
                rangeKcal: '150-240 Kcal',
                actualKcal: '350 Kcal',
                accentColor: const Color(0xFFA855F7),
                mainImageUrl:
                'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=150&q=80',
                delay: 1300,
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  PieChartSectionData _buildChartSection({
    required double value,
    required Color color,
    required String title,
  }) {
    return PieChartSectionData(
      value: value,
      color: color,
      radius: 18,
      showTitle: false,
      badgeWidget: _buildBadge(color, title),
      badgePositionPercentageOffset: 1.25,
    );
  }

  Widget _buildBadge(Color color, String text) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow:[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children:[
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.symmetric(horizontal: 7),
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMealCard({
    required String title,
    required String rangeKcal,
    required String actualKcal,
    required Color accentColor,
    required String mainImageUrl,
    required int delay,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MealDetailsScreen(
              title: title,
              mainImageUrl: mainImageUrl,
              accentColor: accentColor,
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(24),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7),
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: accentColor.withValues(alpha: 0.3), width: 1.5),
          boxShadow:[
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children:[
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: accentColor,
                  width: 2,
                ),
              ),
              child: ClipOval(
                child: Image.network(
                  mainImageUrl,
                  width: 46,
                  height: 46,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 46,
                    height: 46,
                    margin: const EdgeInsets.symmetric(horizontal: 7),
                    padding: const EdgeInsets.all(9),
                    color: Colors.grey.withValues(alpha: 0.1),
                    child: Icon(
                      FontAwesomeIcons.utensils,
                      color: accentColor,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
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
                  const SizedBox(height: 2),
                  Text(
                    rangeKcal,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.black.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children:[
                Text(
                  actualKcal,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: accentColor,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7),
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(FontAwesomeIcons.plus, size: 12, color: accentColor),
                ),
              ],
            ),
          ],
        ),
      ).animate().slideY(begin: 0.3, delay: delay.ms).fade(duration: 500.ms),
    );
  }
}

class MealDetailsScreen extends StatefulWidget {
  final String title;
  final String mainImageUrl;
  final Color accentColor;

  const MealDetailsScreen({
    super.key,
    required this.title,
    required this.mainImageUrl,
    required this.accentColor,
  });

  @override
  State<MealDetailsScreen> createState() => _MealDetailsScreenState();
}

class _MealDetailsScreenState extends State<MealDetailsScreen> {
  int _selectedTabIndex = 0;

  final List<Map<String, String>> _ingredients =[
    {
      'name': 'Avocado',
      'weight': '100g',
      'kcal': '160 kcal',
      'img': 'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?w=150&q=80'
    },
    {
      'name': 'Eggs',
      'weight': '2 large',
      'kcal': '140 kcal',
      'img': 'https://images.unsplash.com/photo-1587486913049-53fc88980cfc?w=150&q=80'
    },
    {
      'name': 'Whole Grain Bread',
      'weight': '2 slices',
      'kcal': '180 kcal',
      'img': 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=150&q=80'
    },
    {
      'name': 'Avocado',
      'weight': '100g',
      'kcal': '160 kcal',
      'img': 'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?w=150&q=80'
    },
    {
      'name': 'Eggs',
      'weight': '2 large',
      'kcal': '140 kcal',
      'img': 'https://images.unsplash.com/photo-1587486913049-53fc88980cfc?w=150&q=80'
    },
    {
      'name': 'Whole Grain Bread',
      'weight': '2 slices',
      'kcal': '180 kcal',
      'img': 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=150&q=80'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text(
          widget.title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children:[
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              padding: const EdgeInsets.all(9),
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                image: DecorationImage(
                  image: NetworkImage(widget.mainImageUrl),
                  fit: BoxFit.cover,
                ),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
            ).animate().fade().scale(curve: Curves.easeOutBack),
            const SizedBox(height: 10),
            const SizedBox(height: 10),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 5,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children:[
                  Expanded(
                    child: _buildTabButton('Ingredients', 0),
                  ),
                  Expanded(
                    child: _buildTabButton('Recipe', 1),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _selectedTabIndex == 0
                  ? ListView.separated(
                itemCount: _ingredients.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final ingredient = _ingredients[index];
                  return _buildIngredientCard(ingredient, index);
                },
              )
                  : Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7),
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    'Recipe instructions for ${widget.title} will appear here.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black.withValues(alpha: 0.6),
                    ),
                  ),
                ).animate().fade(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton(String text, int index) {
    final isSelected = _selectedTabIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTabIndex = index;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 9),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? widget.accentColor : Colors.transparent,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isSelected ? widget.accentColor : Colors.black54,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIngredientCard(Map<String, String> ingredient, int index) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => IngredientStatsScreen(
              ingredientName: ingredient['name']!,
              imageUrl: ingredient['img']!,
              accentColor: widget.accentColor,
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow:[
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children:[
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 7),
              padding: const EdgeInsets.all(9),
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  image: NetworkImage(ingredient['img']!),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                  Text(
                    ingredient['name']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    ingredient['weight']!,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              ingredient['kcal']!,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: widget.accentColor,
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              FontAwesomeIcons.chevronRight,
              size: 14,
              color: Colors.black.withValues(alpha: 0.3),
            )
          ],
        ),
      ).animate().slideX(begin: 0.2, delay: (100 * index).ms).fade(),
    );
  }
}

class IngredientStatsScreen extends StatefulWidget {
  final String ingredientName;
  final String imageUrl;
  final Color accentColor;

  const IngredientStatsScreen({
    super.key,
    required this.ingredientName,
    required this.imageUrl,
    required this.accentColor,
  });

  @override
  State<IngredientStatsScreen> createState() => _IngredientStatsScreenState();
}

class _IngredientStatsScreenState extends State<IngredientStatsScreen> {
  TimeFrame _selectedTimeFrame = TimeFrame.week;
  bool _isLogged = false;

  List<BarChartGroupData> _getChartData() {
    switch (_selectedTimeFrame) {
      case TimeFrame.week:
        return[
          _makeGroupData(0, 5, 12),
          _makeGroupData(1, 8, 15),
          _makeGroupData(2, 6, 10),
          _makeGroupData(3, 10, 16),
          _makeGroupData(4, 4, 8),
          _makeGroupData(5, 7, 14),
          _makeGroupData(6, 9, 13),
        ];
      case TimeFrame.month:
        return[
          _makeGroupData(0, 20, 40),
          _makeGroupData(1, 25, 45),
          _makeGroupData(2, 18, 38),
          _makeGroupData(3, 30, 50),
        ];
      case TimeFrame.year:
        return[
          _makeGroupData(0, 100, 200),
          _makeGroupData(1, 150, 250),
          _makeGroupData(2, 120, 220),
        ];
    }
  }

  BarChartGroupData _makeGroupData(int x, double y1, double y2) {
    return BarChartGroupData(
      x: x,
      barRods:[
        BarChartRodData(
          toY: y1,
          color: widget.accentColor,
          width: 12,
          borderRadius: BorderRadius.circular(4),
        ),
        BarChartRodData(
          toY: y2,
          color: Colors.grey.withValues(alpha: 0.3),
          width: 12,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Nutrition Stats',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: SingleChildScrollView(
          child: Column(
            children:[
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow:[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children:[
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: NetworkImage(widget.imageUrl),
                      backgroundColor: Colors.transparent,
                    ).animate().scale(curve: Curves.elasticOut),
                    const SizedBox(height: 12),
                    Text(
                      widget.ingredientName,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children:[
                        _buildMacroStat('Carbs', '12g', Colors.orange),
                        _buildMacroStat('Protein', '8g', Colors.redAccent),
                        _buildMacroStat('Fat', '5g', Colors.blue),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow:[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 5,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children:[
                    _buildTimeFilter('Week', TimeFrame.week),
                    _buildTimeFilter('Month', TimeFrame.month),
                    _buildTimeFilter('Year', TimeFrame.year),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(12),
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow:[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    barGroups: _getChartData(),
                    titlesData: FlTitlesData(
                      leftTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      topTitles: const AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            return Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                value.toInt().toString(),
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 10,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    gridData: const FlGridData(show: false),
                    borderData: FlBorderData(show: false),
                  ),
                ),
              ).animate().fade().slideY(begin: 0.1),
              const SizedBox(height: 24),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow:[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:[
                    const Text(
                      'Log this ingredient',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Switch(
                      value: _isLogged,
                      activeThumbColor: widget.accentColor,
                      onChanged: (val) {
                        setState(() {
                          _isLogged = val;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              _isLogged ? 'Ingredient Logged!' : 'Ingredient Removed!',
                            ),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMacroStat(String label, String value, Color color) {
    return Column(
      children:[
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 7),
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(FontAwesomeIcons.dna, size: 16, color: color),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.black.withValues(alpha: 0.5),
          ),
        ),
      ],
    );
  }

  Widget _buildTimeFilter(String text, TimeFrame timeFrame) {
    final isSelected = _selectedTimeFrame == timeFrame;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTimeFrame = timeFrame;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? widget.accentColor : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? widget.accentColor : Colors.grey.withValues(alpha: 0.3),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : Colors.black54,
          ),
        ),
      ),
    );
  }
}

class NutritionProfileScreen extends StatefulWidget {
  const NutritionProfileScreen({super.key});

  @override
  State<NutritionProfileScreen> createState() => _NutritionProfileScreenState();
}

class _NutritionProfileScreenState extends State<NutritionProfileScreen> {
  final Map<DietType, bool> _preferences = {
    DietType.vegan: false,
    DietType.keto: true,
    DietType.paleo: false,
    DietType.standard: false,
  };

  final String _profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

  void _togglePreference(DietType type, bool value) {
    setState(() {
      _preferences[type] = value;
    });
  }

  String _getDietName(DietType type) {
    switch (type) {
      case DietType.vegan:
        return 'Vegan';
      case DietType.keto:
        return 'Keto';
      case DietType.paleo:
        return 'Paleo';
      case DietType.standard:
        return 'Standard';
    }
  }

  IconData _getDietIcon(DietType type) {
    switch (type) {
      case DietType.vegan:
        return FontAwesomeIcons.leaf;
      case DietType.keto:
        return FontAwesomeIcons.bacon;
      case DietType.paleo:
        return FontAwesomeIcons.drumstickBite;
      case DietType.standard:
        return FontAwesomeIcons.bowlRice;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Profile & Preferences',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: SingleChildScrollView(
          child: Column(
            children:[
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(24),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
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
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 7),
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF60A5FA),
                          width: 3,
                        ),
                      ),
                      child: ClipOval(
                        child: Image.network(
                          _profileImageUrl,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ).animate().scale(curve: Curves.easeOutBack, duration: 600.ms),
                    const SizedBox(height: 16),
                    const Text(
                      'John Doe',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Daily Goal: 2200 Kcal',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7),
                padding: const EdgeInsets.all(9),
                alignment: Alignment.centerLeft,
                child: const Text(
                  'Diet Preferences',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              ...DietType.values.map((type) {
                return Column(
                  children:[
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 7),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow:[
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.03),
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children:[
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 7),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF60A5FA).withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              _getDietIcon(type),
                              color: const Color(0xFF3B82F6),
                              size: 18,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _getDietName(type),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          Switch(
                            value: _preferences[type] ?? false,
                            activeThumbColor: const Color(0xFF4ADE80),
                            onChanged: (value) => _togglePreference(type, value),
                          ),
                        ],
                      ),
                    ).animate().fade().slideX(begin: 0.1, delay: 100.ms),
                    const SizedBox(height: 12),
                  ],
                );
              }),
              const SizedBox(height: 20),
              InkWell(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Preferences Saved Successfully!')),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7),
                  padding: const EdgeInsets.all(16),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFF60A5FA), width: 2),
                  ),
                  child: const Center(
                    child: Text(
                      'Save Changes',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3B82F6),
                      ),
                    ),
                  ),
                ),
              ).animate().fade().slideY(begin: 0.2, delay: 300.ms),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}