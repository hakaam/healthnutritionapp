import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:math';

// --- ENUMS ---
enum MeasurementUnit { cm, inches }

enum WeightUnit { kg, lbs }

// --- DUMMY DATA MODELS ---
class BodyMeasurementRecord {
  String id;
  DateTime date;
  double waist;
  double chest;
  double weight;
  double bodyFatEstimate;

  BodyMeasurementRecord({
    required this.id,
    required this.date,
    required this.waist,
    required this.chest,
    required this.weight,
    required this.bodyFatEstimate,
  });
}

class BodyMeasurementDummyData {
  static List<BodyMeasurementRecord> records = [
    BodyMeasurementRecord(
      id: '1',
      date: DateTime.now(),
      waist: 82.5,
      chest: 102.0,
      weight: 78.5,
      bodyFatEstimate: 16.5,
    ),
    BodyMeasurementRecord(
      id: '2',
      date: DateTime.now().subtract(const Duration(days: 7)),
      waist: 83.0,
      chest: 101.5,
      weight: 79.0,
      bodyFatEstimate: 17.0,
    ),
    BodyMeasurementRecord(
      id: '3',
      date: DateTime.now().subtract(const Duration(days: 14)),
      waist: 84.5,
      chest: 100.0,
      weight: 80.2,
      bodyFatEstimate: 18.2,
    ),
    BodyMeasurementRecord(
      id: '4',
      date: DateTime.now().subtract(const Duration(days: 21)),
      waist: 85.0,
      chest: 99.5,
      weight: 80.8,
      bodyFatEstimate: 18.8,
    ),
    BodyMeasurementRecord(
      id: '5',
      date: DateTime.now().subtract(const Duration(days: 28)),
      waist: 86.5,
      chest: 98.0,
      weight: 82.0,
      bodyFatEstimate: 20.1,
    ),
  ];

  static BodyMeasurementRecord get latest => records.first;
}

// --- SCREEN 1: BODY MEASUREMENTS DASHBOARD ---
class BodyMeasurementsDashboardScreen extends StatefulWidget {
  const BodyMeasurementsDashboardScreen({super.key});

  @override
  State<BodyMeasurementsDashboardScreen> createState() =>
      BodyMeasurementsDashboardScreenState();
}

class BodyMeasurementsDashboardScreenState
    extends State<BodyMeasurementsDashboardScreen> {
  final Color primaryColor = const Color(0xFF0EA5E9); // Sky Blue
  final Color bgColor = const Color(0xFFF5F7FA);

  void refresh() {
    setState(() {
      // Sort records by date descending
      BodyMeasurementDummyData.records.sort((a, b) => b.date.compareTo(a.date));
    });
  }

  String formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final latest = BodyMeasurementDummyData.latest;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: const Text(
          'Body Measurements',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ).animate().fade(duration: 400.ms).slideX(),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundImage: const NetworkImage(
                'https://randomuser.me/api/portraits/men/11.jpg',
              ),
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
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryColor, const Color(0xFF38BDF8)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.monitor_weight_rounded,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Current Body Fat',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${latest.bodyFatEstimate.toStringAsFixed(1)}%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fade(duration: 500.ms).slideY(begin: -0.2, end: 0),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: buildStatCard(
                    'Waist',
                    '${latest.waist} cm',
                    Icons.straighten_rounded,
                    const Color(0xFFF59E0B),
                  ).animate().fade(delay: 200.ms).slideX(begin: -0.1, end: 0),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildStatCard(
                    'Chest',
                    '${latest.chest} cm',
                    Icons.accessibility_new_rounded,
                    const Color(0xFF10B981),
                  ).animate().fade(delay: 300.ms).slideX(begin: 0.1, end: 0),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              'Actions',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 400.ms),
            const SizedBox(height: 10),
            buildActionTile(
              title: 'Log New Measurement',
              subtitle: 'Update your waist, chest, and weight',
              icon: Icons.add_circle_outline_rounded,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LogMeasurementScreen(),
                  ),
                ).then((_) => refresh());
              },
            ).animate().fade(delay: 500.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 10),
            buildActionTile(
              title: 'View Trends & Analytics',
              subtitle: 'See how your body is changing over time',
              icon: Icons.trending_up_rounded,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MeasurementTrendsScreen(),
                  ),
                );
              },
            ).animate().fade(delay: 600.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 5),
            const Text(
              'Recent Logs',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 700.ms),
            const SizedBox(height: 6),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: min(BodyMeasurementDummyData.records.length, 5),
              itemBuilder: (context, index) {
                final record = BodyMeasurementDummyData.records[index];
                return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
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
                              color: primaryColor.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.history_rounded,
                              color: primaryColor,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  formatDate(record.date),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Waist: ${record.waist}cm | Chest: ${record.chest}cm',
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '${record.bodyFatEstimate.toStringAsFixed(1)}%',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: primaryColor,
                                ),
                              ),
                              const Text(
                                'Body Fat',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                    .animate()
                    .fade(delay: Duration(milliseconds: 800 + (index * 100)))
                    .slideX();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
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
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 16),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildActionTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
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
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: primaryColor, size: 30),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.grey.shade400,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 2: LOG MEASUREMENT SCREEN ---
class LogMeasurementScreen extends StatefulWidget {
  const LogMeasurementScreen({super.key});

  @override
  State<LogMeasurementScreen> createState() => LogMeasurementScreenState();
}

class LogMeasurementScreenState extends State<LogMeasurementScreen> {
  final Color primaryColor = const Color(0xFF0EA5E9);
  final Color bgColor = const Color(0xFFF5F7FA);

  late TextEditingController waistController;
  late TextEditingController chestController;
  late TextEditingController weightController;

  double estimatedBodyFat = 0.0;

  @override
  void initState() {
    super.initState();
    final latest = BodyMeasurementDummyData.latest;
    waistController = TextEditingController(text: latest.waist.toString());
    chestController = TextEditingController(text: latest.chest.toString());
    weightController = TextEditingController(text: latest.weight.toString());

    _calculateEstimate();
  }

  void _calculateEstimate() {
    // Dummy formula for UI interactivity purposes
    double w = double.tryParse(waistController.text) ?? 0;
    double c = double.tryParse(chestController.text) ?? 0;
    double wt = double.tryParse(weightController.text) ?? 0;

    if (w > 0 && c > 0 && wt > 0) {
      setState(() {
        estimatedBodyFat = ((w * 0.5) - (c * 0.2) + (wt * 0.1)).clamp(
          5.0,
          50.0,
        );
      });
    }
  }

  void saveMeasurement() {
    final newRecord = BodyMeasurementRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      date: DateTime.now(),
      waist: double.tryParse(waistController.text) ?? 0,
      chest: double.tryParse(chestController.text) ?? 0,
      weight: double.tryParse(weightController.text) ?? 0,
      bodyFatEstimate: estimatedBodyFat,
    );
    BodyMeasurementDummyData.records.insert(0, newRecord);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Log Measurements',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Enter Details',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 20),
                  buildInputField(
                    'Waist (cm)',
                    waistController,
                    Icons.straighten_rounded,
                    _calculateEstimate,
                  ),
                  const SizedBox(height: 16),
                  buildInputField(
                    'Chest (cm)',
                    chestController,
                    Icons.accessibility_new_rounded,
                    _calculateEstimate,
                  ),
                  const SizedBox(height: 16),
                  buildInputField(
                    'Weight (kg)',
                    weightController,
                    Icons.monitor_weight_rounded,
                    _calculateEstimate,
                  ),
                ],
              ),
            ).animate().fade().slideY(begin: 0.1, end: 0),
            const SizedBox(height: 30),
            const Text(
              'Smart Estimate',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).animate().fade(delay: 200.ms),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryColor.withValues(alpha: 0.8), primaryColor],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.analytics_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Estimated Body Fat',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${estimatedBodyFat.toStringAsFixed(1)}%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Calculated based on your inputs.',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ).animate().fade(delay: 300.ms).scale(),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: saveMeasurement,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 5,
                  shadowColor: primaryColor.withValues(alpha: 0.4),
                ),
                child: const Text(
                  'Save Log',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ).animate().fade(delay: 400.ms).slideY(begin: 0.1, end: 0),
          ],
        ),
      ),
    );
  }

  Widget buildInputField(
    String label,
    TextEditingController controller,
    IconData icon,
    VoidCallback onChanged,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: primaryColor, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              onChanged: (val) => onChanged(),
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

// --- SCREEN 3: MEASUREMENT TRENDS ---
class MeasurementTrendsScreen extends StatefulWidget {
  const MeasurementTrendsScreen({super.key});

  @override
  State<MeasurementTrendsScreen> createState() =>
      MeasurementTrendsScreenState();
}

class MeasurementTrendsScreenState extends State<MeasurementTrendsScreen> {
  final Color bgColor = const Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) {
    // Reverse data for chronological charting (oldest to newest)
    final chartData = List<BodyMeasurementRecord>.from(
      BodyMeasurementDummyData.records,
    ).reversed.toList();

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Trends & Analytics',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Chart 1: Body Fat %
            buildChartCard(
              title: 'Body Fat % Trend',
              color: const Color(0xFF0EA5E9),
              data: chartData,
              valueMapper: (record) => record.bodyFatEstimate,
              minY: 10,
              maxY: 25,
            ).animate().fade().slideY(),
            const SizedBox(height: 24),

            // Chart 2: Waist Trend
            buildChartCard(
              title: 'Waist Measurement (cm)',
              color: const Color(0xFFF59E0B),
              data: chartData,
              valueMapper: (record) => record.waist,
              minY: 70,
              maxY: 100,
            ).animate().fade(delay: 200.ms).slideY(),
            const SizedBox(height: 24),

            // Chart 3: Chest Trend
            buildChartCard(
              title: 'Chest Measurement (cm)',
              color: const Color(0xFF10B981),
              data: chartData,
              valueMapper: (record) => record.chest,
              minY: 90,
              maxY: 110,
            ).animate().fade(delay: 400.ms).slideY(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget buildChartCard({
    required String title,
    required Color color,
    required List<BodyMeasurementRecord> data,
    required double Function(BodyMeasurementRecord) valueMapper,
    required double minY,
    required double maxY,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  getDrawingHorizontalLine: (value) => FlLine(
                    color: Colors.grey.withValues(alpha: 0.15),
                    strokeWidth: 1,
                  ),
                ),
                titlesData: FlTitlesData(
                  show: true,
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
                        if (value.toInt() >= 0 && value.toInt() < data.length) {
                          final date = data[value.toInt()].date;
                          return Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(
                              '${date.day}/${date.month}',
                              style: const TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.bold,
                                fontSize: 10,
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
                      reservedSize: 40,
                      getTitlesWidget: (value, meta) {
                        return Text(
                          value.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 10,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                borderData: FlBorderData(show: false),
                minX: 0,
                maxX: (data.length - 1).toDouble(),
                minY: minY,
                maxY: maxY,
                lineBarsData: [
                  LineChartBarData(
                    spots: data.asMap().entries.map((e) {
                      return FlSpot(e.key.toDouble(), valueMapper(e.value));
                    }).toList(),
                    isCurved: true,
                    color: color,
                    barWidth: 4,
                    isStrokeCapRound: true,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) =>
                          FlDotCirclePainter(
                            radius: 4,
                            color: Colors.white,
                            strokeWidth: 2,
                            strokeColor: color,
                          ),
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      color: color.withValues(alpha: 0.1),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
