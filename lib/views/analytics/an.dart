import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

const String _profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

enum BmiCategory { underweight, healthy, overweight, obese }
enum TimeRange { week, month, year }

class AnalyticsScreenqqqqa extends StatefulWidget {
  const AnalyticsScreenqqqqa({super.key});

  @override
  State<AnalyticsScreenqqqqa> createState() => _AnalyticsScreenqqqqaState();
}

class _AnalyticsScreenqqqqaState extends State<AnalyticsScreenqqqqa> {
  double _currentWeight = 57.0;
  double _targetWeight = 50.0;
  final double _heightInMeters = 1.70;

  final List<double> _weightHistory =[59.5, 59.0, 58.6, 58.2, 57.8, 57.4, 57.0];

  double get _bmi => _currentWeight / (_heightInMeters * _heightInMeters);

  BmiCategory get _bmiCategory {
    if (_bmi < 18.5) return BmiCategory.underweight;
    if (_bmi < 25) return BmiCategory.healthy;
    if (_bmi < 30) return BmiCategory.overweight;
    return BmiCategory.obese;
  }

  void _navigateToLogWeight() async {
    final result = await Navigator.push<double>(
      context,
      MaterialPageRoute(
        builder: (context) => LogWeightScreen(
          currentWeight: _currentWeight,
          weightHistory: List.from(_weightHistory),
        ),
      ),
    );
    if (result != null) {
      setState(() {
        _currentWeight = result;
        _weightHistory.add(result);
        if (_weightHistory.length > 7) {
          _weightHistory.removeAt(0);
        }
      });
    }
  }

  void _navigateToSetGoal() async {
    final result = await Navigator.push<double>(
      context,
      MaterialPageRoute(
        builder: (context) => SetGoalScreen(
          currentWeight: _currentWeight,
          targetWeight: _targetWeight,
        ),
      ),
    );
    if (result != null) {
      setState(() {
        _targetWeight = result;
      });
    }
  }

  void _navigateToBmiDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BMIDetailsScreen(
          bmi: _bmi,
          category: _bmiCategory,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(FontAwesomeIcons.chevronLeft, size: 18, color: Colors.black87),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
        title: const Text(
          'Analytics',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        actions:[
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(_profileImageUrl),
            ),
          ).animate().scale(delay: 200.ms),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:[
              _buildProfileSection(),
              const SizedBox(height: 10),

              _buildGoalStatsCard(),
              const SizedBox(height: 10),

              _buildCurrentWeightCard(),
              const SizedBox(height: 10),

              _buildBmiCard(),
              const SizedBox(height: 10),

              _buildActivityList(),
              const SizedBox(height: 12),

              Center(
                child: InkWell(
                  onTap: _navigateToLogWeight,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Color(0xFF82FF6C),
                      shape: BoxShape.circle,
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: const BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(FontAwesomeIcons.plus, color: Colors.white, size: 24),
                    ),
                  ),
                ).animate().scale(delay: 800.ms, curve: Curves.easeOutBack),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(16),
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
      child: Row(
        children:[
          Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(color: Color(0xFF82FF6C), shape: BoxShape.circle),
            child: const CircleAvatar(
              radius: 28,
              backgroundImage: NetworkImage(_profileImageUrl),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children:[
                const Text(
                  'Welcome back,',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Alex Johnson',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fade().slideY(begin: 0.1);
  }

  Widget _buildGoalStatsCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(16),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children:[
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:[
              Text(
                'Weight goal',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 8),
              Text(
                '${_targetWeight.toStringAsFixed(1)} kg',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: Colors.black87),
              ),
            ],
          ),
          InkWell(
            onTap: _navigateToSetGoal,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFF82FF6C),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'Update',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
            ),
          ),
        ],
      ),
    ).animate().fade(delay: 100.ms).slideY(begin: 0.1);
  }

  Widget _buildCurrentWeightCard() {
    return InkWell(
      onTap: _navigateToLogWeight,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7),
        padding: const EdgeInsets.all(16),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children:[
                const Text(
                  'Current Weight',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                Icon(FontAwesomeIcons.arrowTrendDown, size: 16, color: Colors.grey.shade400),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '${_currentWeight.toStringAsFixed(1)} kg',
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.black87),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 100,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(show: false),
                  borderData: FlBorderData(show: false),
                  lineBarsData:[
                    LineChartBarData(
                      spots: _weightHistory.asMap().entries.map((e) => FlSpot(e.key.toDouble(), e.value)).toList(),
                      isCurved: true,
                      color: const Color(0xFF82FF6C),
                      barWidth: 4,
                      isStrokeCapRound: true,
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        color: const Color(0xFF82FF6C).withValues(alpha: 0.2),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fade(delay: 200.ms).slideY(begin: 0.1);
  }

  Widget _buildBmiCard() {
    return InkWell(
      onTap: _navigateToBmiDetails,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7),
        padding: const EdgeInsets.all(16),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children:[
                    Text('Your weight is', style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getCategoryColor(_bmiCategory).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _getCategoryName(_bmiCategory),
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: _getCategoryColor(_bmiCategory)),
                      ),
                    ),
                  ],
                ),
                Icon(FontAwesomeIcons.circleInfo, size: 20, color: Colors.grey.shade400),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              _bmi.toStringAsFixed(2),
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.black87),
            ),
            const SizedBox(height: 16),
            Row(
              children:[
                _buildBmiSegment(Colors.blue, 3),
                const SizedBox(width: 4),
                _buildBmiSegment(Colors.green, 4),
                const SizedBox(width: 4),
                _buildBmiSegment(Colors.orange, 2),
                const SizedBox(width: 4),
                _buildBmiSegment(Colors.red, 2),
              ],
            ),
          ],
        ),
      ),
    ).animate().fade(delay: 300.ms).slideY(begin: 0.1);
  }

  Widget _buildActivityList() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(16),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          const Text(
            'Recent Activity',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 3,
            separatorBuilder: (context, index) => const Divider(),
            itemBuilder: (context, index) {
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF82FF6C).withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(FontAwesomeIcons.weightScale, size: 14, color: Colors.black87),
                ),
                title: Text('Logged ${_weightHistory.reversed.toList()[index]} kg', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: Text('${index + 1} days ago', style: const TextStyle(fontSize: 12)),
                trailing: const Icon(FontAwesomeIcons.chevronRight, size: 14, color: Colors.grey),
              );
            },
          ),
        ],
      ),
    ).animate().fade(delay: 400.ms).slideY(begin: 0.1);
  }

  Widget _buildBmiSegment(Color color, int flex) {
    return Expanded(
      flex: flex,
      child: Container(
        height: 8,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }

  String _getCategoryName(BmiCategory category) {
    switch (category) {
      case BmiCategory.underweight: return 'Underweight';
      case BmiCategory.healthy: return 'Healthy';
      case BmiCategory.overweight: return 'Overweight';
      case BmiCategory.obese: return 'Obese';
    }
  }

  Color _getCategoryColor(BmiCategory category) {
    switch (category) {
      case BmiCategory.underweight: return Colors.blue;
      case BmiCategory.healthy: return Colors.green;
      case BmiCategory.overweight: return Colors.orange;
      case BmiCategory.obese: return Colors.red;
    }
  }
}

class LogWeightScreen extends StatefulWidget {
  final double currentWeight;
  final List<double> weightHistory;

  const LogWeightScreen({
    super.key,
    required this.currentWeight,
    required this.weightHistory,
  });

  @override
  State<LogWeightScreen> createState() => _LogWeightScreenState();
}

class _LogWeightScreenState extends State<LogWeightScreen> {
  late double _newWeight;
  TimeRange _selectedRange = TimeRange.week;
  final List<String> _notes =[];

  @override
  void initState() {
    super.initState();
    _newWeight = widget.currentWeight;
  }

  void _incrementWeight() {
    setState(() => _newWeight += 0.1);
  }

  void _decrementWeight() {
    setState(() => _newWeight -= 0.1);
  }

  void _saveLog() {
    Navigator.pop(context, _newWeight);
  }

  void _cancel() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: BackButton(),
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          'Log Weight',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        actions:[
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(_profileImageUrl),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: SingleChildScrollView(
          child: Column(
            children:[
              _buildControlCard(),
              const SizedBox(height: 16),
              _buildChartCard(),
              const SizedBox(height: 16),
              _buildNotesCard(),
              const SizedBox(height: 32),
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildControlCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(15),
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
          const Text(
            "Today's Weight",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 24),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children:[
                InkWell(
                  onTap: _decrementWeight,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(FontAwesomeIcons.minus, size: 20, color: Colors.black87),
                  ),
                ),
                const SizedBox(width: 32),
                Text(
                  '${_newWeight.toStringAsFixed(1)} kg',
                  style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: Colors.black87),
                ),
                const SizedBox(width: 32),
                InkWell(
                  onTap: _incrementWeight,
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(FontAwesomeIcons.plus, size: 20, color: Colors.black87),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ).animate().fade().slideY(begin: 0.1);
  }

  Widget _buildChartCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(16),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:[
              const Text(
                'Progress History',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              Row(
                children:[
                  _buildRangeButton('W', TimeRange.week),
                  const SizedBox(width: 8),
                  _buildRangeButton('M', TimeRange.month),
                ],
              )
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 180,
            child: BarChart(
              BarChartData(
                gridData: const FlGridData(show: false),
                titlesData: const FlTitlesData(
                  leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: true, reservedSize: 22),
                  ),
                ),
                borderData: FlBorderData(show: false),
                barGroups: widget.weightHistory.asMap().entries.map((e) {
                  return BarChartGroupData(
                    x: e.key,
                    barRods:[
                      BarChartRodData(
                        toY: e.value,
                        color: const Color(0xFF82FF6C),
                        width: 16,
                        borderRadius: BorderRadius.circular(4),
                        backDrawRodData: BackgroundBarChartRodData(
                          show: true,
                          toY: 70,
                          color: Colors.grey.shade100,
                        ),
                      )
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    ).animate().fade(delay: 100.ms).slideY(begin: 0.1);
  }

  Widget _buildRangeButton(String label, TimeRange range) {
    final isSelected = _selectedRange == range;
    return InkWell(
      onTap: () => setState(() => _selectedRange = range),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black87 : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  Widget _buildNotesCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(16),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:[
              const Text(
                'Notes',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
              InkWell(
                onTap: () {
                  setState(() {
                    _notes.add('Felt energetic today!');
                  });
                },
                child: const Icon(FontAwesomeIcons.plus, size: 16, color: Colors.blue),
              )
            ],
          ),
          const SizedBox(height: 12),
          if (_notes.isEmpty)
            Text('No notes added yet.', style: TextStyle(fontSize: 14, color: Colors.grey.shade500))
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    children:[
                      const Icon(FontAwesomeIcons.circle, size: 8, color: Color(0xFF82FF6C)),
                      const SizedBox(width: 8),
                      Expanded(child: Text(_notes[index], style: const TextStyle(fontSize: 14))),
                      InkWell(
                        onTap: () => setState(() => _notes.removeAt(index)),
                        child: const Icon(FontAwesomeIcons.xmark, size: 14, color: Colors.red),
                      )
                    ],
                  ),
                );
              },
            ),
        ],
      ),
    ).animate().fade(delay: 200.ms).slideY(begin: 0.1);
  }

  Widget _buildActionButtons() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      child: Row(
        children:[
          Expanded(
            child: InkWell(
              onTap: _cancel,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Cancel',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: InkWell(
              onTap: _saveLog,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF82FF6C),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow:[
                    BoxShadow(
                      color: const Color(0xFF82FF6C).withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Save Log',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ),
            ),
          ),
        ],
      ),
    ).animate().fade(delay: 300.ms).slideY(begin: 0.1);
  }
}

class SetGoalScreen extends StatefulWidget {
  final double currentWeight;
  final double targetWeight;

  const SetGoalScreen({
    super.key,
    required this.currentWeight,
    required this.targetWeight,
  });

  @override
  State<SetGoalScreen> createState() => _SetGoalScreenState();
}

class _SetGoalScreenState extends State<SetGoalScreen> {
  late double _selectedGoal;

  @override
  void initState() {
    super.initState();
    _selectedGoal = widget.targetWeight;
  }

  void _saveGoal() {
    Navigator.pop(context, _selectedGoal);
  }

  void _cancel() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final double difference = (widget.currentWeight - _selectedGoal).abs();
    final int estimatedWeeks = (difference / 0.5).ceil();

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          'Set Goal',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        actions:[
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(_profileImageUrl),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: SingleChildScrollView(
          child: Column(
            children:[
              _buildTargetCard(),
              const SizedBox(height: 16),
              _buildEstimatesCard(difference, estimatedWeeks),
              const SizedBox(height: 16),
              _buildMilestonesList(),
              const SizedBox(height: 32),
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTargetCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(24),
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
          const Text(
            'Target Weight',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 24),
          Text(
            '${_selectedGoal.toStringAsFixed(1)} kg',
            style: const TextStyle(fontSize: 42, fontWeight: FontWeight.w900, color: Color(0xFF82FF6C)),
          ),
          const SizedBox(height: 24),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: const Color(0xFF82FF6C),
              inactiveTrackColor: Colors.grey.shade200,
              thumbColor: Colors.black87,
              trackHeight: 8,
            ),
            child: Slider(
              value: _selectedGoal,
              min: 40,
              max: 120,
              divisions: 160,
              onChanged: (val) {
                setState(() {
                  _selectedGoal = val;
                });
              },
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:[
              Text('40 kg', style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
              Text('120 kg', style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
            ],
          ),
        ],
      ),
    ).animate().fade().slideY(begin: 0.1);
  }

  Widget _buildEstimatesCard(double difference, int weeks) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(20),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children:[
          _buildStatItem('To Lose', '${difference.toStringAsFixed(1)} kg', FontAwesomeIcons.fire),
          Container(width: 1, height: 40, color: Colors.grey.shade200),
          _buildStatItem('Time', '~$weeks wks', FontAwesomeIcons.clock),
          Container(width: 1, height: 40, color: Colors.grey.shade200),
          _buildStatItem('Pace', '0.5 kg/w', FontAwesomeIcons.personRunning),
        ],
      ),
    ).animate().fade(delay: 100.ms).slideY(begin: 0.1);
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children:[
        Icon(icon, size: 20, color: Colors.grey.shade400),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade500)),
      ],
    );
  }

  Widget _buildMilestonesList() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(16),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          const Text(
            'Milestones',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
          const SizedBox(height: 16),
          _buildMilestoneRow('Start', '${widget.currentWeight.toStringAsFixed(1)} kg', true),
          _buildMilestoneRow('Halfway', '${(widget.currentWeight - ((widget.currentWeight - _selectedGoal) / 2)).toStringAsFixed(1)} kg', false),
          _buildMilestoneRow('Goal', '${_selectedGoal.toStringAsFixed(1)} kg', false, isLast: true),
        ],
      ),
    ).animate().fade(delay: 200.ms).slideY(begin: 0.1);
  }

  Widget _buildMilestoneRow(String title, String weight, bool isDone, {bool isLast = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children:[
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: isDone ? const Color(0xFF82FF6C) : Colors.grey.shade300,
                shape: BoxShape.circle,
              ),
              child: isDone ? const Icon(FontAwesomeIcons.check, size: 10, color: Colors.black87) : null,
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 30,
                color: isDone ? const Color(0xFF82FF6C) : Colors.grey.shade200,
              )
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:[
              Text(title, style: TextStyle(fontSize: 14, fontWeight: isDone ? FontWeight.bold : FontWeight.normal, color: Colors.black87)),
              const SizedBox(height: 24),
            ],
          ),
        ),
        Text(weight, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      child: Row(
        children:[
          Expanded(
            child: InkWell(
              onTap: _cancel,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Cancel',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: InkWell(
              onTap: _saveGoal,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow:[
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const Text(
                  'Confirm Goal',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    ).animate().fade(delay: 300.ms).slideY(begin: 0.1);
  }
}

class BMIDetailsScreen extends StatefulWidget {
  final double bmi;
  final BmiCategory category;

  const BMIDetailsScreen({
    super.key,
    required this.bmi,
    required this.category,
  });

  @override
  State<BMIDetailsScreen> createState() => _BMIDetailsScreenState();
}

class _BMIDetailsScreenState extends State<BMIDetailsScreen> {
  int _selectedTab = 0;

  void _goBack() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          'BMI Insights',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        actions:[
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(_profileImageUrl),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: SingleChildScrollView(
          child: Column(
            children:[
              _buildMainBmiCard(),
              const SizedBox(height: 10),
              _buildTabsCard(),
              const SizedBox(height: 10),
              _selectedTab == 0 ? _buildOverviewContent() : _buildTipsContent(),
              const SizedBox(height: 15),
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainBmiCard() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(24),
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
          const Text('Current BMI', style: TextStyle(fontSize: 16, color: Colors.grey)),
          const SizedBox(height: 12),
          Text(
            widget.bmi.toStringAsFixed(2),
            style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: Colors.black87),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: _getCategoryColor(widget.category).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _getCategoryName(widget.category).toUpperCase(),
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: _getCategoryColor(widget.category)),
            ),
          ),
        ],
      ),
    ).animate().fade().scale(curve: Curves.easeOutBack);
  }

  Widget _buildTabsCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      padding: const EdgeInsets.all(8),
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
          Expanded(child: _buildTab(0, 'Overview')),
          Expanded(child: _buildTab(1, 'Tips & Diet')),
        ],
      ),
    ).animate().fade(delay: 100.ms).slideY(begin: 0.1);
  }

  Widget _buildTab(int index, String title) {
    final isSelected = _selectedTab == index;
    return InkWell(
      onTap: () => setState(() => _selectedTab = index),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF82FF6C) : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            color: isSelected ? Colors.black87 : Colors.grey.shade600,
          ),
        ),
      ),
    );
  }

  Widget _buildOverviewContent() {
    return Column(
      children:[
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 7),
          padding: const EdgeInsets.all(20),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children:[
              const Text('Est. Body Composition', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
              const SizedBox(height: 24),
              SizedBox(
                height: 180,
                child: Stack(
                  alignment: Alignment.center,
                  children:[
                    PieChart(
                      PieChartData(
                        sectionsSpace: 4,
                        centerSpaceRadius: 50,
                        sections:[
                          PieChartSectionData(value: 20, color: Colors.yellow, radius: 24, showTitle: false),
                          PieChartSectionData(value: 45, color: Colors.blue, radius: 24, showTitle: false),
                          PieChartSectionData(value: 35, color: Colors.redAccent, radius: 24, showTitle: false),
                        ],
                      ),
                    ),
                    const Text('100%', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children:[
                  _buildLegend(Colors.yellow, 'Fat 20%'),
                  _buildLegend(Colors.blue, 'Water 45%'),
                  _buildLegend(Colors.redAccent, 'Muscle 35%'),
                ],
              )
            ],
          ),
        ).animate().fade().slideX(begin: 0.1),
        const SizedBox(height: 16),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 7),
          padding: const EdgeInsets.all(20),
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children:[
              const Text('Basal Metabolic Rate', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87)),
              Text('~ 1,650 kcal', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blue.shade700)),
            ],
          ),
        ).animate().fade().slideX(begin: 0.1),
      ],
    );
  }

  Widget _buildLegend(Color color, String text) {
    return Row(
      children:[
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black87)),
      ],
    );
  }

  Widget _buildTipsContent() {
    final List<Map<String, dynamic>> tips =[
      {'icon': FontAwesomeIcons.glassWater, 'title': 'Stay Hydrated', 'desc': 'Drink at least 2.5L of water daily.', 'color': Colors.blue},
      {'icon': FontAwesomeIcons.appleWhole, 'title': 'Eat Whole Foods', 'desc': 'Focus on fruits, veggies, and lean meats.', 'color': Colors.red},
      {'icon': FontAwesomeIcons.personWalking, 'title': 'Active Lifestyle', 'desc': 'Aim for 10,000 steps a day minimum.', 'color': Colors.orange},
      {'icon': FontAwesomeIcons.bed, 'title': 'Rest Well', 'desc': 'Get 7-8 hours of sleep for recovery.', 'color': Colors.indigo},
    ];

    return Column(
      children: tips.map((tip) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow:[
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children:[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: (tip['color'] as Color).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(tip['icon'] as IconData, size: 20, color: tip['color'] as Color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(tip['title'] as String, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
                    const SizedBox(height: 4),
                    Text(tip['desc'] as String, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
                  ],
                ),
              ),
            ],
          ),
        ).animate().fade().slideX(begin: 0.1);
      }).toList(),
    );
  }

  Widget _buildActionButtons() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      width: double.infinity,
      child: InkWell(
        onTap: _goBack,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(16),
            boxShadow:[
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: const Text(
            'Close Insights',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    ).animate().fade(delay: 200.ms).slideY(begin: 0.1);
  }

  String _getCategoryName(BmiCategory category) {
    switch (category) {
      case BmiCategory.underweight: return 'Underweight';
      case BmiCategory.healthy: return 'Healthy';
      case BmiCategory.overweight: return 'Overweight';
      case BmiCategory.obese: return 'Obese';
    }
  }

  Color _getCategoryColor(BmiCategory category) {
    switch (category) {
      case BmiCategory.underweight: return Colors.blue;
      case BmiCategory.healthy: return Colors.green;
      case BmiCategory.overweight: return Colors.orange;
      case BmiCategory.obese: return Colors.red;
    }
  }
}