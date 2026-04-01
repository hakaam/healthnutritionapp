import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// --- Constants & Colors ---

const Color textDark = Color(0xFF1F2224);
const Color textGrey = Color(0xFF8A8F98);
const Color darkGreenBg = Color(0xFF2C5E4E);
const Color barGreen = Color(0xFF235546);
const Color accentOrange = Color(0xFFEFA037);
const Color cardWhite = Colors.white;
const Color lightGreyBg = Color(0xFFF5F6F8);

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums ---

enum TimeFilter { day, week, month, year, all }

enum MacroType { carbs, protein, fat }

enum MealCategory { breakfast, lunch, dinner, snack }

// ============================================================================
// SCREEN 1: NUTRITIONS SCORE
// ============================================================================

class NutritionsScoreScreen extends StatefulWidget {
  const NutritionsScoreScreen({super.key});

  @override
  State<NutritionsScoreScreen> createState() => _NutritionsScoreScreenState();
}

class _NutritionsScoreScreenState extends State<NutritionsScoreScreen> {
  TimeFilter _selectedFilter = TimeFilter.week;

  final Map<TimeFilter, List<double>> _chartDataMap = {
    TimeFilter.day: [500, 0, 0, 0, 0, 0, 0],
    TimeFilter.week: [1200, 1500, 1800, 1400, 1700, 1300, 1600],
    TimeFilter.month: [1800, 1850, 1750, 1900, 1600, 1700, 1800],
    TimeFilter.year: [2000, 2100, 1950, 1800, 2200, 1900, 2050],
    TimeFilter.all: [1500, 1600, 1550, 1650, 1500, 1700, 1600],
  };

  void _navigateToOverview() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NutritionsOverviewScreen()),
    );
  }

  void _navigateToHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NutritionHistoryScreen()),
    );
  }

  void _navigateToLogMeal() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LogMealScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final chartData = _chartDataMap[_selectedFilter]!;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        // STRICT RULE: Add a fully working back button ONLY on the first screen
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ).animate().fadeIn(duration: 400.ms).scale(),
        title: const Text(
          'Nutrition Score',
          style: TextStyle(
            color: textDark,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14.0),
            child: const CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(profileImageUrl),
            ).animate().fadeIn(duration: 400.ms).scale(),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Score Card
                GestureDetector(
                  onTap: _navigateToOverview,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 7.0),
                    padding: const EdgeInsets.all(13.0),
                    width: double.infinity,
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
                        Container(
                          padding: const EdgeInsets.all(16.0),
                          decoration: BoxDecoration(
                            color: barGreen.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const FaIcon(
                            FontAwesomeIcons.leaf,
                            color: barGreen,
                            size: 28,
                          ),
                        ).animate().scale(
                          delay: 200.ms,
                          duration: 500.ms,
                          curve: Curves.easeOutBack,
                        ),
                        const SizedBox(height: 9),
                        const Text(
                          '62.7',
                          style: TextStyle(
                            color: textDark,
                            fontSize: 56,
                            fontWeight: FontWeight.bold,
                            height: 1.0,
                          ),
                        ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
                        const SizedBox(height: 8),
                        const Text(
                          'Nutrition Score',
                          style: TextStyle(
                            color: textDark,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ).animate().fadeIn(delay: 400.ms),
                        const SizedBox(height: 5),
                        const Text(
                          "Let's start logging your meals!",
                          style: TextStyle(color: textGrey, fontSize: 14),
                        ).animate().fadeIn(delay: 500.ms),
                      ],
                    ),
                  ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1),
                ),
                const SizedBox(height: 10),

                // Filters Container
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(12.0),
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
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: TimeFilter.values.map((filter) {
                        final isSelected = _selectedFilter == filter;
                        return GestureDetector(
                          onTap: () => setState(() => _selectedFilter = filter),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                              vertical: 8.0,
                            ),
                            margin: const EdgeInsets.only(right: 8.0),
                            decoration: BoxDecoration(
                              color: isSelected ? barGreen : Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isSelected
                                    ? barGreen
                                    : textGrey.withValues(alpha: 0.2),
                              ),
                            ),
                            child: Text(
                              filter.name.toUpperCase(),
                              style: TextStyle(
                                color: isSelected ? cardWhite : textGrey,
                                fontWeight: isSelected
                                    ? FontWeight.bold
                                    : FontWeight.w500,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ).animate().fadeIn(delay: 400.ms).slideX(begin: 0.1),
                const SizedBox(height: 12),

                // Chart Container
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(20.0),
                  height: 240,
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
                  child:
                      BarChart(
                            key: ValueKey(_selectedFilter),
                            BarChartData(
                              alignment: BarChartAlignment.spaceAround,
                              maxY: 2500,
                              barTouchData: BarTouchData(enabled: false),
                              titlesData: FlTitlesData(
                                show: true,
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    getTitlesWidget: (value, meta) {
                                      const days = [
                                        'Mon',
                                        'Tue',
                                        'Wed',
                                        'Thu',
                                        'Fri',
                                        'Sat',
                                        'Sun',
                                      ];
                                      if (value >= 0 && value < days.length) {
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            top: 8.0,
                                          ),
                                          child: Text(
                                            days[value.toInt()],
                                            style: const TextStyle(
                                              color: textGrey,
                                              fontSize: 11,
                                            ),
                                          ),
                                        );
                                      }
                                      return const SizedBox();
                                    },
                                  ),
                                ),
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 35,
                                    interval: 1000,
                                    getTitlesWidget: (value, meta) {
                                      if (value == 0) return const SizedBox();
                                      return Text(
                                        '${(value / 1000).toStringAsFixed(1)}k',
                                        style: const TextStyle(
                                          color: textDark,
                                          fontSize: 11,
                                        ),
                                      );
                                    },
                                  ),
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
                                horizontalInterval: 1000,
                                getDrawingHorizontalLine: (value) {
                                  return FlLine(
                                    color: textGrey.withValues(alpha: 0.1),
                                    strokeWidth: 1,
                                    dashArray: [4, 4],
                                  );
                                },
                              ),
                              borderData: FlBorderData(show: false),
                              barGroups: List.generate(7, (index) {
                                return BarChartGroupData(
                                  x: index,
                                  barRods: [
                                    BarChartRodData(
                                      toY: chartData[index],
                                      width: 14,
                                      color: barGreen,
                                      borderRadius: BorderRadius.circular(4),
                                      backDrawRodData:
                                          BackgroundBarChartRodData(
                                            show: true,
                                            toY: 2500,
                                            color: lightGreyBg,
                                          ),
                                    ),
                                  ],
                                );
                              }),
                            ),
                          )
                          .animate(key: ValueKey(_selectedFilter))
                          .scaleY(
                            alignment: Alignment.bottomCenter,
                            duration: 500.ms,
                            curve: Curves.easeOutBack,
                          ),
                ),
                const SizedBox(height: 12),

                // Action Buttons
                GestureDetector(
                  onTap: _navigateToLogMeal,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 7.0),
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: barGreen,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: barGreen.withValues(alpha: 0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.add, color: cardWhite, size: 20),
                        const SizedBox(width: 8),
                        const Text(
                          'Log New Meal',
                          style: TextStyle(
                            color: cardWhite,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
                ),
                const SizedBox(height: 16),

                GestureDetector(
                  onTap: _navigateToHistory,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 7.0),
                    padding: const EdgeInsets.all(20.0),
                    decoration: BoxDecoration(
                      color: cardWhite,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: textGrey.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: accentOrange.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const FaIcon(
                            FontAwesomeIcons.bowlFood,
                            color: accentOrange,
                            size: 24,
                          ),
                        ),
                        const SizedBox(width: 16),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Browse Meals',
                                style: TextStyle(
                                  color: textDark,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Explore curated nutrition history',
                                style: TextStyle(color: textGrey, fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right, color: textGrey),
                      ],
                    ),
                  ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 2: NUTRITIONS OVERVIEW
// ============================================================================

class NutritionsOverviewScreen extends StatefulWidget {
  const NutritionsOverviewScreen({super.key});

  @override
  State<NutritionsOverviewScreen> createState() =>
      _NutritionsOverviewScreenState();
}

class _NutritionsOverviewScreenState extends State<NutritionsOverviewScreen> {
  bool _showDetailedMacros = false;

  void _toggleMacroView() {
    setState(() {
      _showDetailedMacros = !_showDetailedMacros;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading:
            false, // STRICT RULE: No back button in app bar
        title: const Text(
          'Daily Overview',
          style: TextStyle(
            color: textDark,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Top Overview Card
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
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Column(
                                  children: [
                                    const Text(
                                      '648',
                                      style: TextStyle(
                                        color: textDark,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ).animate().fadeIn(delay: 200.ms),
                                    const Text(
                                      'consumed',
                                      style: TextStyle(
                                        color: textGrey,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  width: 140,
                                  height: 140,
                                  child: Stack(
                                    fit: StackFit.expand,
                                    children: [
                                      CircularProgressIndicator(
                                        value: 1.0,
                                        strokeWidth: 8,
                                        color: lightGreyBg,
                                      ),
                                      CircularProgressIndicator(
                                        value: 0.75,
                                        strokeWidth: 8,
                                        backgroundColor: Colors.transparent,
                                        color: barGreen,
                                        strokeCap: StrokeCap.round,
                                      ).animate().scaleXY(
                                        delay: 300.ms,
                                        duration: 800.ms,
                                        curve: Curves.easeOutCubic,
                                      ),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const Text(
                                            '2,181',
                                            style: TextStyle(
                                              color: textDark,
                                              fontSize: 28,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ).animate().fadeIn(delay: 400.ms),
                                          const Text(
                                            'kcal left',
                                            style: TextStyle(
                                              color: textGrey,
                                              fontSize: 13,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  children: [
                                    const Text(
                                      '2,500',
                                      style: TextStyle(
                                        color: textDark,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ).animate().fadeIn(delay: 200.ms),
                                    const Text(
                                      'target',
                                      style: TextStyle(
                                        color: textGrey,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 32),

                            // Interactive Macros Row
                            GestureDetector(
                              onTap: _toggleMacroView,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: _showDetailedMacros
                                      ? lightGreyBg
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceEvenly,
                                      children: [
                                        _buildMacroLine(
                                          'Carbs',
                                          '23/72g',
                                          accentOrange,
                                          0.3,
                                          500,
                                        ),
                                        _buildMacroLine(
                                          'Protein',
                                          '15/20g',
                                          barGreen,
                                          0.75,
                                          600,
                                        ),
                                        _buildMacroLine(
                                          'Fat',
                                          '125/220g',
                                          accentOrange,
                                          0.5,
                                          700,
                                        ),
                                      ],
                                    ),
                                    if (_showDetailedMacros) ...[
                                      const SizedBox(height: 16),
                                      const Divider(),
                                      const SizedBox(height: 8),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceEvenly,
                                        children: [
                                          _buildDetailedStat(
                                            'Fiber',
                                            '12g',
                                            Icons.grass,
                                          ),
                                          _buildDetailedStat(
                                            'Sugar',
                                            '8g',
                                            Icons.science,
                                          ),
                                          _buildDetailedStat(
                                            'Sodium',
                                            '1.2g',
                                            Icons.water_drop,
                                          ),
                                        ],
                                      ).animate().fadeIn(),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1),

                      const SizedBox(height: 24),

                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(20.0),
                        decoration: BoxDecoration(
                          color: barGreen.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.check_circle,
                              color: barGreen,
                              size: 28,
                            ).animate().scale(delay: 400.ms),
                            const SizedBox(width: 16),
                            const Expanded(
                              child: Text(
                                "You're on track for your calorie goal today! Keep it up!",
                                style: TextStyle(
                                  color: textDark,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 500.ms),

                      const SizedBox(height: 24),

                      // Recent Logs (Mock UI)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 7.0),
                        child: Row(
                          children: [
                            const Text(
                              'Recent Logs',
                              style: TextStyle(
                                color: textDark,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 600.ms),
                      const SizedBox(height: 12),

                      _buildHistoryCard(
                        '285kcal',
                        'Morning Oatmeal',
                        '8:30 AM',
                        700,
                      ),
                      _buildHistoryCard(
                        '450kcal',
                        'Chicken Salad',
                        '12:45 PM',
                        800,
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),

              // In-body Back Navigation to satisfy strict constraints
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  decoration: BoxDecoration(
                    color: cardWhite,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: textDark, width: 2),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.arrow_back, color: textDark, size: 20),
                      const SizedBox(width: 8),
                      const Text(
                        'Return to Score',
                        style: TextStyle(
                          color: textDark,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ).animate().scale(delay: 900.ms),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMacroLine(
    String title,
    String value,
    Color color,
    double fraction,
    int delay,
  ) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6.0),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                color: textGrey,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ).animate().fadeIn(delay: delay.ms),
            const SizedBox(height: 8),
            Stack(
              children: [
                Container(
                  height: 6,
                  decoration: BoxDecoration(
                    color: lightGreyBg,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: fraction,
                  child: Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ).animate().scaleX(
                  delay: (delay + 100).ms,
                  alignment: Alignment.centerLeft,
                  duration: 600.ms,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                color: textDark,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ).animate().fadeIn(delay: (delay + 150).ms),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailedStat(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: textGrey, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: textDark,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        Text(label, style: const TextStyle(color: textGrey, fontSize: 11)),
      ],
    );
  }

  Widget _buildHistoryCard(String cals, String title, String time, int delay) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7.0, vertical: 6.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: textGrey.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: lightGreyBg,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.restaurant, color: textDark, size: 20),
          ).animate().scale(delay: delay.ms),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn(delay: (delay + 50).ms),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: const TextStyle(color: textGrey, fontSize: 13),
                ).animate().fadeIn(delay: (delay + 100).ms),
              ],
            ),
          ),
          Text(
            cals,
            style: const TextStyle(
              color: barGreen,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ).animate().fadeIn(delay: (delay + 150).ms),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms).slideX(begin: 0.05);
  }
}

// ============================================================================
// SCREEN 3: NUTRITION HISTORY
// ============================================================================

class NutritionHistoryScreen extends StatefulWidget {
  const NutritionHistoryScreen({super.key});

  @override
  State<NutritionHistoryScreen> createState() => _NutritionHistoryScreenState();
}

class _NutritionHistoryScreenState extends State<NutritionHistoryScreen> {
  MealCategory _selectedCategory = MealCategory.breakfast;
  String _searchQuery = '';

  final List<Map<String, dynamic>> _allMeals = [
    {
      'title': 'Morning Oatmeal',
      'cal': 285,
      'cat': MealCategory.breakfast,
      'f': '12g',
      'c': '45g',
      'p': '8g',
    },
    {
      'title': 'Avocado Toast',
      'cal': 320,
      'cat': MealCategory.breakfast,
      'f': '18g',
      'c': '30g',
      'p': '10g',
    },
    {
      'title': 'Chicken Salad',
      'cal': 450,
      'cat': MealCategory.lunch,
      'f': '20g',
      'c': '15g',
      'p': '35g',
    },
    {
      'title': 'Grilled Salmon',
      'cal': 520,
      'cat': MealCategory.dinner,
      'f': '25g',
      'c': '10g',
      'p': '42g',
    },
    {
      'title': 'Greek Yogurt',
      'cal': 150,
      'cat': MealCategory.snack,
      'f': '4g',
      'c': '12g',
      'p': '15g',
    },
  ];

  List<Map<String, dynamic>> get _filteredMeals {
    return _allMeals.where((meal) {
      final matchesCat = meal['cat'] == _selectedCategory;
      final matchesSearch = (meal['title'] as String).toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      return matchesCat && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false, // STRICT RULE
        title: const Text(
          'Nutrition History',
          style: TextStyle(
            color: textDark,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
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
                child: TextField(
                  onChanged: (val) => setState(() => _searchQuery = val),
                  decoration: InputDecoration(
                    hintText: 'Search nutrition...',
                    hintStyle: const TextStyle(color: textGrey, fontSize: 15),
                    border: InputBorder.none,
                    icon: const Icon(Icons.search, color: textGrey, size: 22),
                    suffixIcon: Icon(
                      Icons.tune,
                      color: textGrey.withValues(alpha: 0.5),
                      size: 20,
                    ),
                  ),
                ),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
              const SizedBox(height: 24),

              // Category Filters
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: MealCategory.values.map((cat) {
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
                          color: isSelected ? textDark : cardWhite,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected
                                ? textDark
                                : textGrey.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Text(
                          cat.name.toUpperCase(),
                          style: TextStyle(
                            color: isSelected ? cardWhite : textGrey,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.1),
              ),
              const SizedBox(height: 24),

              // List of Meals
              Expanded(
                child: _filteredMeals.isEmpty
                    ? Center(
                        child: const Text(
                          'No meals found.',
                          style: TextStyle(color: textGrey, fontSize: 16),
                        ).animate().fadeIn(),
                      )
                    : ListView.separated(
                        itemCount: _filteredMeals.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final meal = _filteredMeals[index];
                          return _buildHistoryCard(
                            '${meal['cal']}kcal',
                            meal['title'] as String,
                            'Today',
                            meal['f'] as String,
                            meal['c'] as String,
                            meal['p'] as String,
                            400 + (index * 100),
                          );
                        },
                      ),
              ),

              const SizedBox(height: 16),

              // In-body Back Navigation
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  decoration: BoxDecoration(
                    color: textDark,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.close, color: cardWhite, size: 20),
                      const SizedBox(width: 8),
                      const Text(
                        'Close History',
                        style: TextStyle(
                          color: cardWhite,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ).animate().scale(delay: 600.ms),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryCard(
    String cals,
    String title,
    String date,
    String f,
    String c,
    String p,
    int delay,
  ) {
    return Container(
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: lightGreyBg,
              shape: BoxShape.circle,
            ),
            child: const FaIcon(
              FontAwesomeIcons.appleWhole,
              color: textDark,
              size: 20,
            ),
          ).animate().scale(delay: delay.ms),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cals,
                  style: const TextStyle(
                    color: barGreen,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn(delay: (delay + 50).ms),
                const SizedBox(height: 4),
                Text(
                  title,
                  style: const TextStyle(
                    color: textDark,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ).animate().fadeIn(delay: (delay + 100).ms),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _buildMacroTag('F', f, accentOrange, (delay + 150)),
                    const SizedBox(width: 12),
                    _buildMacroTag('C', c, barGreen, (delay + 200)),
                    const SizedBox(width: 12),
                    _buildMacroTag('P', p, Colors.blueAccent, (delay + 250)),
                  ],
                ),
              ],
            ),
          ),
          Text(
            date,
            style: const TextStyle(
              color: textGrey,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ).animate().fadeIn(delay: (delay + 100).ms),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.1);
  }

  Widget _buildMacroTag(String letter, String value, Color color, int delay) {
    return Row(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            shape: BoxShape.circle,
            border: Border.all(color: color.withValues(alpha: 0.5)),
          ),
          child: Center(
            child: Text(
              letter,
              style: TextStyle(
                color: color,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ).animate().scale(delay: delay.ms),
        const SizedBox(width: 6),
        Text(
          value,
          style: const TextStyle(
            color: textDark,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ).animate().fadeIn(delay: (delay + 50).ms),
      ],
    );
  }
}

// ============================================================================
// SCREEN 4: LOG MEAL SCREEN (New Addition to meet screen count & interactivity)
// ============================================================================

class LogMealScreen extends StatefulWidget {
  const LogMealScreen({super.key});

  @override
  State<LogMealScreen> createState() => _LogMealScreenState();
}

class _LogMealScreenState extends State<LogMealScreen> {
  MealCategory _selectedCategory = MealCategory.lunch;
  double _calories = 450;
  bool _isSaving = false;

  void _saveMeal() {
    setState(() => _isSaving = true);
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && Navigator.canPop(context)) {
        Navigator.pop(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false, // STRICT RULE
        title: const Text(
          'Log New Meal',
          style: TextStyle(
            color: textDark,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Meal Name Input
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 8.0,
                        ),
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
                        child: const TextField(
                          decoration: InputDecoration(
                            labelText: 'Meal Name',
                            labelStyle: TextStyle(color: textGrey),
                            border: InputBorder.none,
                          ),
                          style: TextStyle(
                            color: textDark,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ).animate().fadeIn(delay: 200.ms).slideX(begin: 0.1),
                      const SizedBox(height: 24),

                      // Category Selector
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 7.0),
                        child: const Text(
                          'Meal Type',
                          style: TextStyle(
                            color: textDark,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ).animate().fadeIn(delay: 300.ms),
                      const SizedBox(height: 12),

                      Wrap(
                        spacing: 0,
                        runSpacing: 12,
                        children: MealCategory.values.map((cat) {
                          final isSelected = _selectedCategory == cat;
                          return GestureDetector(
                            onTap: () =>
                                setState(() => _selectedCategory = cat),
                            child: Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 7.0,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24.0,
                                vertical: 14.0,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected ? accentOrange : cardWhite,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: isSelected
                                      ? accentOrange
                                      : textGrey.withValues(alpha: 0.2),
                                ),
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: accentOrange.withValues(
                                            alpha: 0.3,
                                          ),
                                          blurRadius: 8,
                                          offset: const Offset(0, 4),
                                        ),
                                      ]
                                    : [],
                              ),
                              child: Text(
                                cat.name.toUpperCase(),
                                style: TextStyle(
                                  color: isSelected ? cardWhite : textGrey,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ).animate().fadeIn(delay: 400.ms),
                      const SizedBox(height: 32),

                      // Calorie Slider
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
                                  'Estimated Calories',
                                  style: TextStyle(
                                    color: textDark,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  '${_calories.toInt()} kcal',
                                  style: const TextStyle(
                                    color: barGreen,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            SliderTheme(
                              data: SliderTheme.of(context).copyWith(
                                activeTrackColor: barGreen,
                                inactiveTrackColor: lightGreyBg,
                                thumbColor: cardWhite,
                                trackHeight: 8.0,
                                thumbShape: const RoundSliderThumbShape(
                                  enabledThumbRadius: 12.0,
                                ),
                              ),
                              child: Slider(
                                value: _calories,
                                min: 50,
                                max: 1500,
                                divisions: 145,
                                onChanged: (val) =>
                                    setState(() => _calories = val),
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.1),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        margin: const EdgeInsets.only(left: 7.0, right: 3.5),
                        padding: const EdgeInsets.symmetric(vertical: 18.0),
                        decoration: BoxDecoration(
                          color: cardWhite,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: textGrey.withValues(alpha: 0.3),
                          ),
                        ),
                        child: const Center(
                          child: Text(
                            'Cancel',
                            style: TextStyle(
                              color: textDark,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ).animate().scale(delay: 600.ms),
                  ),
                  Expanded(
                    flex: 2,
                    child: GestureDetector(
                      onTap: _isSaving ? null : _saveMeal,
                      child: Container(
                        margin: const EdgeInsets.only(left: 3.5, right: 7.0),
                        padding: const EdgeInsets.symmetric(vertical: 18.0),
                        decoration: BoxDecoration(
                          color: _isSaving
                              ? barGreen.withValues(alpha: 0.5)
                              : barGreen,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: barGreen.withValues(alpha: 0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Center(
                          child: _isSaving
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: cardWhite,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text(
                                  'Save Meal',
                                  style: TextStyle(
                                    color: cardWhite,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                    ).animate().scale(delay: 700.ms),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
