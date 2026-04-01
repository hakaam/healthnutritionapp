import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Theme Constants ---
const Color textDark = Color(0xFF1E1E1E);
const Color textGrey = Color(0xFF8E8E93);
const Color primaryTeal = Color(0xFF4DB6AC);
const Color darkTeal = Color(0xFF2D7264);
const Color greenAccent = Color(0xFF2E7D32);
const Color cardWhite = Colors.white;

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums & Models ---
enum TimeFilter { week, month }

enum InsightType { vitaminB, vitaminE }

enum InsightFilter { products, brands }

class FoodProduct {
  final String id;
  final String name;
  final String subtitle;
  final String imageUrl;
  final bool isBrand;
  bool isFavorite;

  FoodProduct({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.imageUrl,
    required this.isBrand,
    this.isFavorite = true,
  });
}

class Symptom {
  final String title;
  bool isChecked;

  Symptom(this.title, this.isChecked);
}

// --- Mock Data ---
final List<FoodProduct> _mockProducts = [
  FoodProduct(
    id: 'p1',
    name: 'Avocado',
    subtitle: '6 times',
    imageUrl:
        'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?w=100&q=80',
    isBrand: false,
  ),
  FoodProduct(
    id: 'p2',
    name: 'Apple',
    subtitle: '6 times',
    imageUrl:
        'https://images.unsplash.com/photo-1635857487970-7cc46f93ff6c?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    isBrand: false,
  ),
  FoodProduct(
    id: 'p3',
    name: 'Fish',
    subtitle: '5 times',
    imageUrl:
        'https://plus.unsplash.com/premium_photo-1770048475549-75d47c3837e3?q=80&w=715&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    isBrand: false,
  ),
  FoodProduct(
    id: 'p4',
    name: 'Eggs',
    subtitle: '7 times',
    imageUrl:
        'https://images.unsplash.com/photo-1577111064880-4601019411fe?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    isBrand: false,
  ),
  FoodProduct(
    id: 'p1',
    name: 'Avocado',
    subtitle: '6 times',
    imageUrl:
    'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?w=100&q=80',
    isBrand: false,
  ),
  FoodProduct(
    id: 'p2',
    name: 'Apple',
    subtitle: '6 times',
    imageUrl:
    'https://images.unsplash.com/photo-1635857487970-7cc46f93ff6c?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    isBrand: false,
  ),
  FoodProduct(
    id: 'p3',
    name: 'Fish',
    subtitle: '5 times',
    imageUrl:
    'https://plus.unsplash.com/premium_photo-1770048475549-75d47c3837e3?q=80&w=715&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    isBrand: false,
  ),
  FoodProduct(
    id: 'p4',
    name: 'Eggs',
    subtitle: '7 times',
    imageUrl:
    'https://images.unsplash.com/photo-1577111064880-4601019411fe?q=80&w=735&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    isBrand: false,
  ),
];

final List<FoodProduct> _mockBrands = [
  FoodProduct(
    id: 'b1',
    name: 'Danone SA',
    subtitle: 'Dairy',
    imageUrl:
        'https://images.unsplash.com/photo-1626816039720-9660b001f74e?q=80&w=688&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    isBrand: true,
  ),
  FoodProduct(
    id: 'b2',
    name: 'Mondelez',
    subtitle: 'Snacks',
    imageUrl:
        'https://plus.unsplash.com/premium_photo-1664392115681-28de35ca10a7?q=80&w=1373&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    isBrand: true,
  ),
  FoodProduct(
    id: 'b3',
    name: 'Unilever',
    subtitle: 'Groceries',
    imageUrl:
        'https://plus.unsplash.com/premium_photo-1683619761468-b06992704398?q=80&w=665&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    isBrand: true,
  ),
  FoodProduct(
    id: 'b4',
    name: 'Nestle',
    subtitle: 'Drinks',
    imageUrl:
        'https://images.unsplash.com/photo-1750085037444-31b30cfcbaf0?q=80&w=1366&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
    isBrand: true,
  ),
];

// ============================================================================
// SCREEN 1: DAILY STATS SCREEN (DASHBOARD)
// ============================================================================

class DailyStatsScreen extends StatefulWidget {
  const DailyStatsScreen({super.key});

  @override
  State<DailyStatsScreen> createState() => _DailyStatsScreenState();
}

class _DailyStatsScreenState extends State<DailyStatsScreen> {
  TimeFilter _selectedFilter = TimeFilter.week;
  int _touchedPieIndex = -1;

  @override
  Widget build(BuildContext context) {
    int dailyCals = _selectedFilter == TimeFilter.week ? 2181 : 2500;
    int eatenCals = _selectedFilter == TimeFilter.week ? 890 : 1200;
    int availableCals = dailyCals - eatenCals;
    double progress = (eatenCals / dailyCals) * 100;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: textDark,
          ).animate().fadeIn().scale(),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ),
        title: const Text(
          'Your Daily stats',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ).animate().fade(delay: 100.ms).slideX(begin: -0.1),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(profileImageUrl),
            ),
          ).animate().scale(delay: 200.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            // Top Main Stats Card
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ChoiceChip(
                        label: const Text('This Week'),
                        selected: _selectedFilter == TimeFilter.week,
                        onSelected: (val) {
                          if (val) {
                            setState(() => _selectedFilter = TimeFilter.week);
                          }
                        },
                        selectedColor: primaryTeal.withValues(alpha: 0.2),
                      ),
                      const SizedBox(width: 16),
                      ChoiceChip(
                        label: const Text('This Month'),
                        selected: _selectedFilter == TimeFilter.month,
                        onSelected: (val) {
                          if (val) {
                            setState(() => _selectedFilter = TimeFilter.month);
                          }
                        },
                        selectedColor: primaryTeal.withValues(alpha: 0.2),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            const Icon(
                              FontAwesomeIcons.circleCheck,
                              size: 20,
                              color: textDark,
                            ).animate().scale(delay: 400.ms),
                            const SizedBox(height: 8),
                            Text(
                              '$dailyCals',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ).animate(key: ValueKey(dailyCals)).fade(),
                            const SizedBox(height: 4),
                            const Text(
                              'Daily calories',
                              style: TextStyle(fontSize: 12, color: textGrey),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 130,
                        height: 130,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            PieChart(
                                  PieChartData(
                                    startDegreeOffset: 270,
                                    centerSpaceRadius: 50,
                                    sectionsSpace: 0,
                                    sections: [
                                      PieChartSectionData(
                                        value: progress,
                                        color: primaryTeal,
                                        radius: 8,
                                        showTitle: false,
                                      ),
                                      PieChartSectionData(
                                        value: 100 - progress,
                                        color: Colors.grey.withValues(
                                          alpha: 0.15,
                                        ),
                                        radius: 8,
                                        showTitle: false,
                                      ),
                                    ],
                                  ),
                                )
                                .animate(key: ValueKey(progress))
                                .scale(
                                  duration: 800.ms,
                                  curve: Curves.easeOutBack,
                                ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '$availableCals',
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ).animate(key: ValueKey(availableCals)).fade(),
                                const SizedBox(height: 2),
                                const Text(
                                  'Kcal available',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: textGrey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            const Icon(
                              FontAwesomeIcons.utensils,
                              size: 20,
                              color: Colors.black54,
                            ).animate().scale(delay: 400.ms),
                            const SizedBox(height: 8),
                            Text(
                              '$eatenCals',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ).animate(key: ValueKey(eatenCals)).fade(),
                            const SizedBox(height: 4),
                            const Text(
                              'Eaten',
                              style: TextStyle(fontSize: 12, color: textGrey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fade(delay: 200.ms).slideY(begin: 0.1),

            // Favourites Row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FoodInsightsScreen(
                            initialFilter: InsightFilter.products,
                          ),
                        ),
                      );
                    },
                    child: _buildFavouriteCard(
                      'Favourite product',
                      '+ 2 ',
                      'this week',
                      _mockProducts.take(2).toList(),
                      300,
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FoodInsightsScreen(
                            initialFilter: InsightFilter.brands,
                          ),
                        ),
                      );
                    },
                    child: _buildFavouriteCard(
                      'Favourite brand',
                      '+ 1 ',
                      'this week',
                      _mockBrands.take(2).toList(),
                      400,
                    ),
                  ),
                ),
              ],
            ),

            // Statistics Pie Chart Card
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 10.0,
              ),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.02),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Statistics of products',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: textDark,
                        ),
                      ),
                      Row(
                        children: const [
                          Text(
                            'week',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            FontAwesomeIcons.angleDown,
                            size: 12,
                            color: Colors.black54,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: SizedBox(
                          height: 140,
                          child:
                              PieChart(
                                PieChartData(
                                  pieTouchData: PieTouchData(
                                    touchCallback:
                                        (FlTouchEvent event, pieTouchResponse) {
                                          setState(() {
                                            if (!event
                                                    .isInterestedForInteractions ||
                                                pieTouchResponse == null ||
                                                pieTouchResponse
                                                        .touchedSection ==
                                                    null) {
                                              _touchedPieIndex = -1;
                                              return;
                                            }
                                            _touchedPieIndex = pieTouchResponse
                                                .touchedSection!
                                                .touchedSectionIndex;
                                          });
                                        },
                                  ),
                                  sectionsSpace: 2,
                                  centerSpaceRadius: 35,
                                  sections: [
                                    _buildPieSection(
                                      0,
                                      40,
                                      const Color(0xFF1C433C),
                                      '40%',
                                    ),
                                    _buildPieSection(
                                      1,
                                      14,
                                      const Color(0xFF24584E),
                                      '14%',
                                    ),
                                    _buildPieSection(
                                      2,
                                      18,
                                      const Color(0xFF2D7264),
                                      '18%',
                                    ),
                                    _buildPieSection(
                                      3,
                                      9,
                                      const Color(0xFF3B9684),
                                      '9%',
                                    ),
                                    _buildPieSection(
                                      4,
                                      13,
                                      const Color(0xFF4CB9A4),
                                      '13%',
                                    ),
                                    _buildPieSection(
                                      5,
                                      6,
                                      const Color(0xFF76D2C0),
                                      '6%',
                                    ),
                                  ],
                                ),
                              ).animate().scale(
                                delay: 500.ms,
                                duration: 800.ms,
                                curve: Curves.easeOutBack,
                              ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildLegendItem(
                              5,
                              const Color(0xFF76D2C0),
                              'Fish',
                              600,
                            ),
                            _buildLegendItem(
                              4,
                              const Color(0xFF4CB9A4),
                              'Meat',
                              650,
                            ),
                            _buildLegendItem(
                              3,
                              const Color(0xFF3B9684),
                              'Dairy',
                              700,
                            ),
                            _buildLegendItem(
                              2,
                              const Color(0xFF2D7264),
                              'Whole grain',
                              750,
                            ),
                            _buildLegendItem(
                              1,
                              const Color(0xFF24584E),
                              'Fruits',
                              800,
                            ),
                            _buildLegendItem(
                              0,
                              const Color(0xFF1C433C),
                              'Vegetables',
                              850,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().fade(delay: 500.ms).slideY(begin: 0.1),

            // Health Stats Line Chart Card
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HealthTrendScreen()),
                );
              },
              child: Container(
                margin: const EdgeInsets.only(
                  left: 7.0,
                  right: 7.0,
                  bottom: 14.0,
                ),
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: cardWhite,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.02),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Your health stats',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: textDark,
                          ),
                        ),
                        const Icon(Icons.chevron_right, color: textGrey),
                      ],
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                          height: 120,
                          child: LineChart(
                            LineChartData(
                              gridData: FlGridData(
                                show: true,
                                drawVerticalLine: false,
                                horizontalInterval: 1,
                                getDrawingHorizontalLine: (value) => FlLine(
                                  color: Colors.grey.withValues(alpha: 0.1),
                                  strokeWidth: 1,
                                  dashArray: [4, 4],
                                ),
                              ),
                              titlesData: FlTitlesData(
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    interval: 1,
                                    reservedSize: 28,
                                    getTitlesWidget: (value, meta) {
                                      IconData iconData;
                                      if (value == 1) {
                                        iconData = FontAwesomeIcons.faceFrown;
                                      } else if (value == 2) {
                                        iconData = FontAwesomeIcons.faceMeh;
                                      } else if (value == 3) {
                                        iconData = FontAwesomeIcons.faceSmile;
                                      } else {
                                        return const SizedBox.shrink();
                                      }
                                      return Padding(
                                        padding: const EdgeInsets.only(
                                          right: 8.0,
                                        ),
                                        child: Icon(
                                          iconData,
                                          size: 14,
                                          color: Colors.grey.shade600,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    interval: 1,
                                    reservedSize: 22,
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
                                      if (value >= 0 && value < 7) {
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            top: 8.0,
                                          ),
                                          child: Text(
                                            days[value.toInt()],
                                            style: const TextStyle(
                                              fontSize: 10,
                                              color: textDark,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        );
                                      }
                                      return const SizedBox.shrink();
                                    },
                                  ),
                                ),
                                rightTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                                topTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                              ),
                              borderData: FlBorderData(show: false),
                              minX: 0,
                              maxX: 6,
                              minY: 0.5,
                              maxY: 3.5,
                              lineBarsData: [
                                LineChartBarData(
                                  spots: const [
                                    FlSpot(0, 1.5),
                                    FlSpot(1, 2.5),
                                    FlSpot(2, 1.4),
                                    FlSpot(3, 1.0),
                                    FlSpot(4, 2.0),
                                    FlSpot(5, 2.3),
                                    FlSpot(6, 1.8),
                                  ],
                                  isCurved: true,
                                  color: primaryTeal,
                                  barWidth: 2,
                                  isStrokeCapRound: true,
                                  dotData: FlDotData(
                                    show: true,
                                    getDotPainter:
                                        (spot, percent, barData, index) =>
                                            FlDotCirclePainter(
                                              radius: 3,
                                              color: Colors.white,
                                              strokeWidth: 2,
                                              strokeColor: primaryTeal,
                                            ),
                                  ),
                                  belowBarData: BarAreaData(
                                    show: true,
                                    gradient: LinearGradient(
                                      colors: [
                                        primaryTeal.withValues(alpha: 0.4),
                                        primaryTeal.withValues(alpha: 0.0),
                                      ],
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .animate()
                        .fade(duration: 800.ms)
                        .scaleY(alignment: Alignment.bottomCenter),
                  ],
                ),
              ).animate().fade(delay: 600.ms).slideY(begin: 0.1),
            ),

            // Vitamins Insights Card
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.02),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Vitamins Insights',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                  const SizedBox(height: 16),

                  RichText(
                    text: const TextSpan(
                      text: 'You have a deficiency of ',
                      style: TextStyle(fontSize: 13, color: textDark),
                      children: [
                        TextSpan(
                          text: 'B-group vitamins',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: greenAccent,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: cardWhite,
                        foregroundColor: primaryTeal,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: const BorderSide(
                            color: primaryTeal,
                            width: 1.5,
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 12,
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const VitaminDetailScreen(
                              insight: InsightType.vitaminB,
                            ),
                          ),
                        );
                      },
                      child: const Text(
                        'See Details & Foods',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fade(delay: 700.ms).slideY(begin: 0.1),
          ],
        ),
      ),
    );
  }

  Widget _buildFavouriteCard(
    String title,
    String highlight,
    String subtitle,
    List<FoodProduct> items,
    int delay,
  ) {
    return Container(
      margin: const EdgeInsets.only(left: 7.0, right: 7.0, bottom: 14.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
          ),
          const SizedBox(height: 4),
          RichText(
            text: TextSpan(
              text: highlight,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: greenAccent,
              ),
              children: [
                TextSpan(
                  text: subtitle,
                  style: const TextStyle(
                    fontWeight: FontWeight.normal,
                    color: textGrey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: items
                .map(
                  (e) => Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2.0),
                      child: _buildGridItem(
                        e.name,
                        e.subtitle,
                        e.imageUrl,
                        delay,
                        isLogo: e.isBrand,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    ).animate().fade(delay: delay.ms).slideY(begin: 0.1);
  }

  Widget _buildGridItem(
    String title,
    String? subtitle,
    String imageUrl,
    int delay, {
    bool isLogo = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FA),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(isLogo ? 0 : 8),
            child: Image.network(
              imageUrl,
              height: 28,
              width: isLogo ? 45 : 28,
              fit: isLogo ? BoxFit.contain : BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.image, size: 28, color: Colors.grey),
            ),
          ).animate().scale(delay: delay.ms, curve: Curves.easeOutBack),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: textDark,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(fontSize: 9, color: textGrey),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }

  PieChartSectionData _buildPieSection(
    int index,
    double value,
    Color color,
    String title,
  ) {
    final isTouched = index == _touchedPieIndex;
    final double radius = isTouched ? 40 : 35;
    return PieChartSectionData(
      value: value,
      color: color,
      title: title,
      titleStyle: TextStyle(
        fontSize: isTouched ? 12 : 10,
        fontWeight: FontWeight.bold,
        color: cardWhite,
      ),
      radius: radius,
    );
  }

  Widget _buildLegendItem(int index, Color color, String text, int delay) {
    final isTouched = index == _touchedPieIndex;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              color: textDark,
              fontWeight: isTouched ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ).animate().fade(delay: delay.ms).slideX(begin: 0.2),
    );
  }
}

// ============================================================================
// SCREEN 2: FOOD INSIGHTS SCREEN
// ============================================================================

class FoodInsightsScreen extends StatefulWidget {
  final InsightFilter initialFilter;
  const FoodInsightsScreen({super.key, required this.initialFilter});

  @override
  State<FoodInsightsScreen> createState() => _FoodInsightsScreenState();
}

class _FoodInsightsScreenState extends State<FoodInsightsScreen> {
  late InsightFilter _filter;
  late List<FoodProduct> _items;

  @override
  void initState() {
    super.initState();
    _filter = widget.initialFilter;
    _updateItems();
  }

  void _updateItems() {
    _items = _filter == InsightFilter.products ? _mockProducts : _mockBrands;
  }

  void _toggleFavorite(int index) {
    setState(() {
      _items[index].isFavorite = !_items[index].isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: textDark,
          ).animate().fadeIn().scale(),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Favourite Items',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 8.0,
              ),
              padding: const EdgeInsets.all(10.0),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ChoiceChip(
                    label: const Text('Products'),
                    selected: _filter == InsightFilter.products,
                    onSelected: (val) {
                      if (val) {
                        setState(() {
                          _filter = InsightFilter.products;
                          _updateItems();
                        });
                      }
                    },
                    selectedColor: primaryTeal.withValues(alpha: 0.2),
                  ),
                  const SizedBox(width: 16),
                  ChoiceChip(
                    label: const Text('Brands'),
                    selected: _filter == InsightFilter.brands,
                    onSelected: (val) {
                      if (val) {
                        setState(() {
                          _filter = InsightFilter.brands;
                          _updateItems();
                        });
                      }
                    },
                    selectedColor: primaryTeal.withValues(alpha: 0.2),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1),

            ..._items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              return Container(
                margin: const EdgeInsets.only(
                  left: 7.0,
                  right: 7.0,
                  bottom: 8.0,
                ),
                padding: const EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  color: cardWhite,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(
                        item.isBrand ? 0 : 12,
                      ),
                      child: Image.network(
                        item.imageUrl,
                        width: 50,
                        height: 50,
                        fit: item.isBrand ? BoxFit.contain : BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Consumed ${item.subtitle}',
                            style: const TextStyle(
                              color: textGrey,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        item.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: item.isFavorite ? Colors.redAccent : textGrey,
                      ),
                      onPressed: () => _toggleFavorite(index),
                    ).animate(key: ValueKey(item.isFavorite)).scale(),
                  ],
                ),
              ).animate().fadeIn(delay: (100 + index * 100).ms).slideX();
            }),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 3: VITAMIN DETAIL SCREEN
// ============================================================================

class VitaminDetailScreen extends StatefulWidget {
  final InsightType insight;
  const VitaminDetailScreen({super.key, required this.insight});

  @override
  State<VitaminDetailScreen> createState() => _VitaminDetailScreenState();
}

class _VitaminDetailScreenState extends State<VitaminDetailScreen> {
  late String title;
  late String description;
  late List<Symptom> symptoms;

  @override
  void initState() {
    super.initState();
    if (widget.insight == InsightType.vitaminB) {
      title = 'Vitamin B-Group';
      description =
          'B vitamins play a vital role in maintaining good health and well-being. As the building blocks of a healthy body, B vitamins have a direct impact on your energy levels, brain function, and cell metabolism.';
      symptoms = [
        Symptom('Fatigue and weakness', false),
        Symptom('Skin problems', false),
        Symptom('Digestive issues', false),
        Symptom('Anemia', false),
        Symptom('Neurological symptoms', false),
      ];
    } else {
      title = 'Vitamin E';
      description =
          'Vitamin E is a nutrient that\'s important to vision, reproduction, and the health of your blood, brain and skin. Vitamin E also has antioxidant properties.';
      symptoms = [
        Symptom('Muscle weakness', false),
        Symptom('Vision problems', false),
        Symptom('Immune system changes', false),
        Symptom('Numbness', false),
      ];
    }
  }

  void _toggleSymptom(int index) {
    setState(() {
      symptoms[index].isChecked = !symptoms[index].isChecked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: textDark,
          ).animate().fadeIn().scale(),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            // Description Card
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: greenAccent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  const Icon(
                    FontAwesomeIcons.circleInfo,
                    color: greenAccent,
                    size: 28,
                  ).animate().scale(),
                  const SizedBox(height: 12),
                  Text(
                    description,
                    style: const TextStyle(
                      color: textDark,
                      fontSize: 14,
                      height: 1.4,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1),

            // Symptoms Checklist Card
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Do you experience any of these?',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 12),
                  ...symptoms.asMap().entries.map((entry) {
                    final index = entry.key;
                    final symptom = entry.value;
                    return CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      activeColor: primaryTeal,
                      title: Text(
                        symptom.title,
                        style: TextStyle(
                          decoration: symptom.isChecked
                              ? TextDecoration.lineThrough
                              : null,
                          color: symptom.isChecked ? textGrey : textDark,
                        ),
                      ),
                      value: symptom.isChecked,
                      onChanged: (val) => _toggleSymptom(index),
                    ).animate().fadeIn(delay: (100 + index * 50).ms);
                  }),
                ],
              ),
            ).animate().slideY(begin: 0.1),

            // Food Sources Card
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Recommended Foods',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  if (widget.insight == InsightType.vitaminB) ...[
                    _buildFoodRec(
                      'Almond',
                      '88% DV',
                      'https://images.unsplash.com/photo-1508061253366-f7da158b6d46?w=200&q=80',
                      300,
                    ),
                    _buildFoodRec(
                      'Beef',
                      '66% DV',
                      'https://images.unsplash.com/photo-1600891964092-4316c288032e?w=200&q=80',
                      400,
                    ),
                    _buildFoodRec(
                      'Salmon',
                      '37% DV',
                      'https://images.unsplash.com/photo-1485921325833-c519f76c4927?w=200&q=80',
                      500,
                    ),
                  ] else ...[
                    _buildFoodRec(
                      'Peanuts',
                      '33% DV',
                      'https://images.unsplash.com/photo-1536511132770-e3eb554f6b5f?w=200&q=80',
                      300,
                    ),
                    _buildFoodRec(
                      'Avocado',
                      '14% DV',
                      'https://images.unsplash.com/photo-1523049673857-eb18f1d7b578?w=200&q=80',
                      400,
                    ),
                  ],
                ],
              ),
            ).animate().slideY(begin: 0.1),
          ],
        ),
      ),
    );
  }

  Widget _buildFoodRec(
    String title,
    String subtitle,
    String imageUrl,
    int delay,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              width: 60,
              height: 60,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: textGrey)),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add_circle_outline, color: primaryTeal),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Added $title to meal plan'),
                  backgroundColor: darkTeal,
                ),
              );
            },
          ),
        ],
      ).animate().fadeIn(delay: delay.ms).slideX(),
    );
  }
}

// ============================================================================
// SCREEN 4: HEALTH TREND SCREEN
// ============================================================================

class HealthTrendScreen extends StatefulWidget {
  const HealthTrendScreen({super.key});

  @override
  State<HealthTrendScreen> createState() => _HealthTrendScreenState();
}

class _HealthTrendScreenState extends State<HealthTrendScreen> {
  final List<double> _healthScores = [1.5, 2.5, 1.4, 1.0, 2.0, 2.3, 1.8];

  void _logTodayMood(double moodValue) {
    setState(() {
      _healthScores.removeAt(0);
      _healthScores.add(moodValue);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Today\'s health logged successfully'),
        backgroundColor: darkTeal,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: textDark,
          ).animate().fadeIn().scale(),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Health Trends',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          children: [
            // Large Chart Card
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    '7 Day Health Score',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 200,
                    child:
                        LineChart(
                              LineChartData(
                                gridData: FlGridData(
                                  show: true,
                                  drawVerticalLine: false,
                                  horizontalInterval: 1,
                                  getDrawingHorizontalLine: (value) => FlLine(
                                    color: Colors.grey.withValues(alpha: 0.1),
                                    strokeWidth: 1,
                                    dashArray: [4, 4],
                                  ),
                                ),
                                titlesData: FlTitlesData(
                                  leftTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      interval: 1,
                                      reservedSize: 32,
                                      getTitlesWidget: (value, meta) {
                                        IconData iconData;
                                        if (value == 1) {
                                          iconData = FontAwesomeIcons.faceFrown;
                                        } else if (value == 2) {
                                          iconData = FontAwesomeIcons.faceMeh;
                                        } else if (value == 3) {
                                          iconData = FontAwesomeIcons.faceSmile;
                                        } else {
                                          return const SizedBox.shrink();
                                        }
                                        return Padding(
                                          padding: const EdgeInsets.only(
                                            right: 8.0,
                                          ),
                                          child: Icon(
                                            iconData,
                                            size: 16,
                                            color: Colors.grey.shade600,
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  bottomTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      interval: 1,
                                      reservedSize: 22,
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
                                        if (value >= 0 && value < 7) {
                                          return Padding(
                                            padding: const EdgeInsets.only(
                                              top: 8.0,
                                            ),
                                            child: Text(
                                              days[value.toInt()],
                                              style: const TextStyle(
                                                fontSize: 10,
                                                color: textDark,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          );
                                        }
                                        return const SizedBox.shrink();
                                      },
                                    ),
                                  ),
                                  rightTitles: const AxisTitles(
                                    sideTitles: SideTitles(showTitles: false),
                                  ),
                                  topTitles: const AxisTitles(
                                    sideTitles: SideTitles(showTitles: false),
                                  ),
                                ),
                                borderData: FlBorderData(show: false),
                                minX: 0,
                                maxX: 6,
                                minY: 0.5,
                                maxY: 3.5,
                                lineBarsData: [
                                  LineChartBarData(
                                    spots: _healthScores
                                        .asMap()
                                        .entries
                                        .map(
                                          (e) =>
                                              FlSpot(e.key.toDouble(), e.value),
                                        )
                                        .toList(),
                                    isCurved: true,
                                    color: primaryTeal,
                                    barWidth: 3,
                                    isStrokeCapRound: true,
                                    dotData: FlDotData(
                                      show: true,
                                      getDotPainter:
                                          (spot, percent, barData, index) =>
                                              FlDotCirclePainter(
                                                radius: 4,
                                                color: Colors.white,
                                                strokeWidth: 2,
                                                strokeColor: primaryTeal,
                                              ),
                                    ),
                                    belowBarData: BarAreaData(
                                      show: true,
                                      gradient: LinearGradient(
                                        colors: [
                                          primaryTeal.withValues(alpha: 0.4),
                                          primaryTeal.withValues(alpha: 0.0),
                                        ],
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                            .animate(key: ValueKey(_healthScores.last))
                            .fade(duration: 800.ms)
                            .scaleY(alignment: Alignment.bottomCenter),
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1),

            // Log Today Card
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: cardWhite,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    'How are you feeling today?',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildMoodButton(
                        FontAwesomeIcons.faceFrown,
                        1.0,
                        Colors.redAccent,
                        200,
                      ),
                      _buildMoodButton(
                        FontAwesomeIcons.faceMeh,
                        2.0,
                        Colors.orangeAccent,
                        300,
                      ),
                      _buildMoodButton(
                        FontAwesomeIcons.faceSmile,
                        3.0,
                        primaryTeal,
                        400,
                      ),
                    ],
                  ),
                ],
              ),
            ).animate().slideY(begin: 0.1, delay: 100.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildMoodButton(IconData icon, double value, Color color, int delay) {
    return GestureDetector(
      onTap: () => _logTodayMood(value),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 36),
      ).animate().scale(delay: delay.ms),
    );
  }
}
