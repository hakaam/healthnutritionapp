import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS & DATA MODELS ---

enum BmiCategory { underweight, normal, overweight, obese }

class BmiRecordData {
  final int id;
  final String month;
  final double bmiValue;
  final double weight;

  BmiRecordData({
    required this.id,
    required this.month,
    required this.bmiValue,
    required this.weight,
  });
}

class HealthRecommendation {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  HealthRecommendation({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

// --- MAIN BMI CALCULATOR SCREEN ---

class BmiCalculatorScreen extends StatefulWidget {
  const BmiCalculatorScreen({super.key});

  @override
  State<BmiCalculatorScreen> createState() => BmiCalculatorScreenState();
}

class BmiCalculatorScreenState extends State<BmiCalculatorScreen> {
  double heightCm = 170.0;
  double weightKg = 65.0;
  double currentBmi = 22.5;

  @override
  void initState() {
    super.initState();
    calculateBmi();
  }

  void calculateBmi() {
    setState(() {
      // BMI = weight(kg) / (height(m))^2
      double heightM = heightCm / 100;
      currentBmi = weightKg / pow(heightM, 2);
    });
  }

  BmiCategory getCategory(double bmi) {
    if (bmi < 18.5) return BmiCategory.underweight;
    if (bmi >= 18.5 && bmi < 25.0) return BmiCategory.normal;
    if (bmi >= 25.0 && bmi < 30.0) return BmiCategory.overweight;
    return BmiCategory.obese;
  }

  Color getCategoryColor(BmiCategory category) {
    switch (category) {
      case BmiCategory.underweight:
        return Colors.orangeAccent;
      case BmiCategory.normal:
        return Colors.teal;
      case BmiCategory.overweight:
        return Colors.deepOrangeAccent;
      case BmiCategory.obese:
        return Colors.redAccent;
    }
  }

  String getCategoryName(BmiCategory category) {
    switch (category) {
      case BmiCategory.underweight:
        return "Underweight";
      case BmiCategory.normal:
        return "Normal";
      case BmiCategory.overweight:
        return "Overweight";
      case BmiCategory.obese:
        return "Obese";
    }
  }

  @override
  Widget build(BuildContext context) {
    BmiCategory category = getCategory(currentBmi);
    Color categoryColor = getCategoryColor(category);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'BMI Calculator',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions:[
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: const CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(
                'https://randomuser.me/api/portraits/men/11.jpg',
              ),
            ).animate().scale(duration: 400.ms, curve: Curves.easeOutBack),
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            // Current BMI Live Display Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow:[
                  BoxShadow(
                    color: categoryColor.withValues(alpha: 0.15),
                    blurRadius: 20,
                    spreadRadius: 2,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                children:[
                  Text(
                    'Your Current BMI',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TweenAnimationBuilder<double>(
                    tween: Tween<double>(begin: 0, end: currentBmi),
                    duration: const Duration(milliseconds: 500),
                    builder: (context, value, child) {
                      return Text(
                        value.toStringAsFixed(1),
                        style: TextStyle(
                          fontSize: 56,
                          fontWeight: FontWeight.bold,
                          color: categoryColor,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: categoryColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      getCategoryName(category).toUpperCase(),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: categoryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fade().scale(curve: Curves.easeOutBack),
            const SizedBox(height: 10),

            // Height Input Card
            const Text(
              'Height (cm)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms).slideX(begin: -0.1),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children:[
                  Text(
                    '${heightCm.toInt()} cm',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                  ),
                  Slider(
                    value: heightCm,
                    min: 100,
                    max: 230,
                    activeColor: Colors.blueAccent,
                    inactiveColor: Colors.blueAccent.withValues(alpha: 0.1),
                    onChanged: (value) {
                      setState(() {
                        heightCm = value;
                        calculateBmi();
                      });
                    },
                  ),
                ],
              ),
            ).animate().fade(delay: 300.ms).slideY(begin: 0.1),
            const SizedBox(height: 12),

            // Weight Input Card
            const Text(
              'Weight (kg)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 400.ms).slideX(begin: -0.1),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children:[
                  Text(
                    '${weightKg.toInt()} kg',
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  Slider(
                    value: weightKg,
                    min: 30,
                    max: 150,
                    activeColor: Colors.teal,
                    inactiveColor: Colors.teal.withValues(alpha: 0.1),
                    onChanged: (value) {
                      setState(() {
                        weightKg = value;
                        calculateBmi();
                      });
                    },
                  ),
                ],
              ),
            ).animate().fade(delay: 500.ms).slideY(begin: 0.1),
            const SizedBox(height: 10),

            // Navigation Options
            const Text(
              'More Details',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 600.ms).slideX(begin: -0.1),
            const SizedBox(height: 8),

            BmiNavigationCard(
              title: 'Health Recommendations',
              subtitle: 'View personalized advice',
              icon: Icons.health_and_safety_rounded,
              iconColor: Colors.deepPurpleAccent,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BmiRecommendationsScreen(
                      bmi: currentBmi,
                      category: category,
                      categoryName: getCategoryName(category),
                      categoryColor: categoryColor,
                    ),
                  ),
                );
              },
            ).animate().fade(delay: 700.ms).slideY(begin: 0.1),
            const SizedBox(height: 12),

            BmiNavigationCard(
              title: 'BMI History & Trends',
              subtitle: 'Track your progress over time',
              icon: Icons.timeline_rounded,
              iconColor: Colors.blueAccent,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const BmiHistoryScreen()),
                );
              },
            ).animate().fade(delay: 800.ms).slideY(begin: 0.1),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

class BmiNavigationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const BmiNavigationCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow:[
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children:[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(width: 16),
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
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded,
                color: Colors.grey, size: 16),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 2: BMI RECOMMENDATIONS & DETAILS ---

class BmiRecommendationsScreen extends StatefulWidget {
  final double bmi;
  final BmiCategory category;
  final String categoryName;
  final Color categoryColor;

  const BmiRecommendationsScreen({
    super.key,
    required this.bmi,
    required this.category,
    required this.categoryName,
    required this.categoryColor,
  });

  @override
  State<BmiRecommendationsScreen> createState() =>
      BmiRecommendationsScreenState();
}

class BmiRecommendationsScreenState extends State<BmiRecommendationsScreen> {
  List<HealthRecommendation> getRecommendations() {
    switch (widget.category) {
      case BmiCategory.underweight:
        return[
          HealthRecommendation(
              title: "Nutrient-Rich Diet",
              description:
              "Focus on eating calorie-dense foods like nuts, avocados, and whole grains.",
              icon: Icons.restaurant_menu_rounded,
              color: Colors.orangeAccent),
          HealthRecommendation(
              title: "Strength Training",
              description:
              "Build muscle mass through targeted strength workouts rather than excessive cardio.",
              icon: Icons.fitness_center_rounded,
              color: Colors.blueAccent),
          HealthRecommendation(
              title: "Frequent Meals",
              description:
              "Eat 5-6 smaller meals throughout the day instead of 3 large ones.",
              icon: Icons.schedule_rounded,
              color: Colors.teal),
        ];
      case BmiCategory.normal:
        return[
          HealthRecommendation(
              title: "Maintain Balance",
              description:
              "Keep up the great work! Maintain a balanced diet of proteins, carbs, and healthy fats.",
              icon: Icons.monitor_weight_rounded,
              color: Colors.teal),
          HealthRecommendation(
              title: "Regular Exercise",
              description:
              "Continue with at least 150 minutes of moderate aerobic activity per week.",
              icon: Icons.directions_run_rounded,
              color: Colors.blueAccent),
          HealthRecommendation(
              title: "Stay Hydrated",
              description:
              "Drink plenty of water to support your metabolism and overall health.",
              icon: Icons.water_drop_rounded,
              color: Colors.lightBlue),
        ];
      case BmiCategory.overweight:
      case BmiCategory.obese:
        return[
          HealthRecommendation(
              title: "Caloric Deficit",
              description:
              "Aim to consume slightly fewer calories than you burn daily to encourage fat loss.",
              icon: Icons.fastfood_rounded,
              color: Colors.deepOrangeAccent),
          HealthRecommendation(
              title: "Increase Activity",
              description:
              "Incorporate daily walks, swimming, or cycling to boost cardiovascular health.",
              icon: Icons.directions_walk_rounded,
              color: Colors.green),
          HealthRecommendation(
              title: "Portion Control",
              description:
              "Be mindful of portion sizes and fill half your plate with vegetables.",
              icon: Icons.pie_chart_rounded,
              color: Colors.purpleAccent),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    List<HealthRecommendation> recommendations = getRecommendations();

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Health Advice',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        children:[
          // Detailed Summary Card
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow:[
                BoxShadow(
                  color: widget.categoryColor.withValues(alpha: 0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              children:[
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: widget.categoryColor.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      widget.bmi.toStringAsFixed(1),
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: widget.categoryColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:[
                      Text(
                        'Status: ${widget.categoryName}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Based on World Health Organization (WHO) guidelines, your BMI falls into the ${widget.categoryName.toLowerCase()} range.',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ).animate().fade().slideY(begin: 0.2),
          const SizedBox(height: 30),

          const Text(
            'Personalized Recommendations',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ).animate().fade(delay: 200.ms).slideX(begin: -0.1),
          const SizedBox(height: 16),

          // Recommendation List
          ...List.generate(recommendations.length, (index) {
            final rec = recommendations[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: rec.color.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(rec.icon, color: rec.color, size: 28),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:[
                        Text(
                          rec.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          rec.description,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fade(delay: (300 + (index * 100)).ms).slideX(begin: 0.1);
          }),
        ],
      ),
    );
  }
}

// --- SCREEN 3: BMI HISTORY & TRENDS ---

class BmiHistoryScreen extends StatefulWidget {
  const BmiHistoryScreen({super.key});

  @override
  State<BmiHistoryScreen> createState() => BmiHistoryScreenState();
}

class BmiHistoryScreenState extends State<BmiHistoryScreen> {
  // Dummy historical data
  final List<BmiRecordData> historyData =[
    BmiRecordData(id: 0, month: 'Jan', bmiValue: 24.5, weight: 72.0),
    BmiRecordData(id: 1, month: 'Feb', bmiValue: 24.0, weight: 70.5),
    BmiRecordData(id: 2, month: 'Mar', bmiValue: 23.8, weight: 69.8),
    BmiRecordData(id: 3, month: 'Apr', bmiValue: 23.2, weight: 68.0),
    BmiRecordData(id: 4, month: 'May', bmiValue: 22.8, weight: 66.5),
    BmiRecordData(id: 5, month: 'Jun', bmiValue: 22.5, weight: 65.0),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'History & Trends',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            // Chart Card
            Container(
              height: 300,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow:[
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children:[
                  const Text(
                    '6 Month BMI Trend',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: LineChart(
                      LineChartData(
                        gridData: FlGridData(
                          show: true,
                          drawVerticalLine: false,
                          getDrawingHorizontalLine: (value) => FlLine(
                            color: Colors.grey.withValues(alpha: 0.1),
                            strokeWidth: 1,
                          ),
                        ),
                        titlesData: FlTitlesData(
                          show: true,
                          rightTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                          topTitles: const AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 30,
                              interval: 1,
                              getTitlesWidget: (value, meta) {
                                if (value.toInt() >= 0 &&
                                    value.toInt() < historyData.length) {
                                  return Padding(
                                    padding: const EdgeInsets.only(top: 8.0),
                                    child: Text(
                                      historyData[value.toInt()].month,
                                      style: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  );
                                }
                                return const Text('');
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval: 1,
                              reservedSize: 35,
                              getTitlesWidget: (value, meta) {
                                return Text(
                                  value.toInt().toString(),
                                  style: TextStyle(
                                    color: Colors.grey.shade500,
                                    fontSize: 12,
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        borderData: FlBorderData(show: false),
                        minX: 0,
                        maxX: (historyData.length - 1).toDouble(),
                        minY: 20,
                        maxY: 28,
                        lineBarsData:[
                          LineChartBarData(
                            spots: historyData
                                .map((data) => FlSpot(
                                data.id.toDouble(), data.bmiValue))
                                .toList(),
                            isCurved: true,
                            color: Colors.blueAccent,
                            barWidth: 4,
                            isStrokeCapRound: true,
                            dotData: const FlDotData(show: true),
                            belowBarData: BarAreaData(
                              show: true,
                              color: Colors.blueAccent.withValues(alpha: 0.1),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fade().scale(duration: 500.ms, curve: Curves.easeOut),
            const SizedBox(height: 30),

            const Text(
              'Past Logs',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms).slideX(begin: -0.1),
            const SizedBox(height: 16),

            // History Logs
            ...List.generate(historyData.reversed.length, (index) {
              final record = historyData.reversed.toList()[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow:[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.02),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children:[
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.blueAccent.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.calendar_month_rounded,
                              color: Colors.blueAccent, size: 24),
                        ),
                        const SizedBox(width: 16),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children:[
                            Text(
                              '${record.month} 2026',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Weight: ${record.weight} kg',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.teal.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'BMI: ${record.bmiValue.toStringAsFixed(1)}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fade(delay: (300 + (index * 100)).ms).slideY(begin: 0.1);
            }),
          ],
        ),
      ),
    );
  }
}