import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Constants & Colors ---

const Color textDark = Color(0xFF1E1E1E);
const Color textGrey = Color(0xFF8A8A8E);
const Color cardWhite = Colors.white;
const Color mainGreen = Color(0xFF0A8526);
const Color accentOrange = Color(0xFFF29C38);
const Color bgLightGrey = Color(0xFFF5F6F6);

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums ---

enum MealStatus { pending, completed }

enum ChartFilter { week, month }

enum FoodCategory { all, popular, recent, favorites }

// ============================================================================
// SCREEN 1: DIARY SCREEN
// ============================================================================

class DiaryScreen extends StatefulWidget {
  const DiaryScreen({super.key});

  @override
  State<DiaryScreen> createState() => _DiaryScreenState();
}

class _DiaryScreenState extends State<DiaryScreen> {
  int _selectedDate = 20;
  int _consumedCalories = 1400;
  final int _targetCalories = 2200;

  void _onDateSelected(int date) {
    setState(() {
      _selectedDate = date;
      // Simulate fetching data for the new date
      _consumedCalories = 1000 + Random().nextInt(1000);
    });
  }

  void _navigateToCalendar() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CalendarScreen()),
    );
  }

  void _navigateToAddFood(String mealName) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => AddFoodScreen(mealName: mealName)),
    );
    if (result != null && result is int) {
      setState(() {
        _consumedCalories += result;
      });
    }
  }

  void _navigateToAnalytics() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AnalyticsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final int remainingCalories = _targetCalories - _consumedCalories;
    final double progress = (_consumedCalories / _targetCalories).clamp(
      0.0,
      1.0,
    );

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ).animate().fadeIn(duration: 400.ms),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Hi, Monica!',
              style: TextStyle(fontSize: 14, color: textGrey),
            ),
            const Text(
              'Ready for today?',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),
          ],
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.1),
        actions: [
          IconButton(
            icon: const Icon(
              FontAwesomeIcons.chartLine,
              color: mainGreen,
              size: 20,
            ),
            onPressed: _navigateToAnalytics,
          ).animate().fadeIn(duration: 400.ms).scale(),
          const Padding(
            padding: EdgeInsets.only(right: 14.0, left: 8.0),
            child: CircleAvatar(
              radius: 18,
              backgroundImage: NetworkImage(profileImageUrl),
            ),
          ).animate().fadeIn(duration: 400.ms).scale(),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Date Strip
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
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(
                          FontAwesomeIcons.calendarDay,
                          color: textDark,
                          size: 20,
                        ),
                        onPressed: _navigateToCalendar,
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(7, (index) {
                              final int date = 18 + index;
                              final bool isSelected = _selectedDate == date;
                              return GestureDetector(
                                onTap: () => _onDateSelected(date),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 4.0,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14.0,
                                    vertical: 8.0,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? mainGreen
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color: isSelected
                                          ? mainGreen
                                          : textGrey.withValues(alpha: 0.2),
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        [
                                          'Mo',
                                          'Tu',
                                          'We',
                                          'Th',
                                          'Fr',
                                          'Sa',
                                          'Su',
                                        ][index],
                                        style: TextStyle(
                                          color: isSelected
                                              ? cardWhite
                                              : textGrey,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '$date',
                                        style: TextStyle(
                                          color: isSelected
                                              ? cardWhite
                                              : textDark,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1),
                const SizedBox(height: 10),

                // Circular Progress Chart Section
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(20.0),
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
                              Text(
                                    '$_consumedCalories',
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: textDark,
                                    ),
                                  )
                                  .animate(
                                    key: ValueKey(
                                      'consumed_$_consumedCalories',
                                    ),
                                  )
                                  .fadeIn()
                                  .slideY(begin: 0.2),
                              const Text(
                                'Eaten',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: textGrey,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            width: 140,
                            height: 140,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                PieChart(
                                      PieChartData(
                                        startDegreeOffset: 270,
                                        centerSpaceRadius: 60,
                                        sectionsSpace: 0,
                                        sections: [
                                          PieChartSectionData(
                                            value: progress * 100,
                                            color: mainGreen,
                                            radius: 10,
                                            showTitle: false,
                                          ),
                                          PieChartSectionData(
                                            value: (1 - progress) * 100,
                                            color: bgLightGrey,
                                            radius: 10,
                                            showTitle: false,
                                          ),
                                        ],
                                      ),
                                    )
                                    .animate(key: ValueKey('chart_$progress'))
                                    .scale(
                                      duration: 800.ms,
                                      curve: Curves.easeOutBack,
                                    ),
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                          '${remainingCalories > 0 ? remainingCalories : 0}',
                                          style: const TextStyle(
                                            fontSize: 28,
                                            fontWeight: FontWeight.bold,
                                            color: textDark,
                                          ),
                                        )
                                        .animate(
                                          key: ValueKey(
                                            'remain_$remainingCalories',
                                          ),
                                        )
                                        .fadeIn()
                                        .scale(),
                                    const Text(
                                      'Remaining',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: textGrey,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Column(
                            children: [
                              Text(
                                '350',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: textDark,
                                ),
                              ),
                              Text(
                                'Burned',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: textGrey,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: MacroProgress(
                              title: 'Carbs',
                              value:
                                  '${(_consumedCalories * 0.1).round()} / 225g',
                              progress: 0.4,
                              color: accentOrange,
                              delay: 300,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: MacroProgress(
                              title: 'Protein',
                              value:
                                  '${(_consumedCalories * 0.07).round()} / 150g',
                              progress: 0.6,
                              color: mainGreen,
                              delay: 400,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: MacroProgress(
                              title: 'Fat',
                              value:
                                  '${(_consumedCalories * 0.03).round()} / 80g',
                              progress: 0.3,
                              color: Colors.blueAccent,
                              delay: 500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
                const SizedBox(height: 6),

                // Meal Cards
                MealCard(
                  title: 'Breakfast',
                  subtitle: '420 kcal • 2 items',
                  imageUrl:
                      'https://images.unsplash.com/photo-1525351484163-7529414344d8?w=200&q=80',
                  progress: 0.8,
                  delay: 600,
                  onAdd: () => _navigateToAddFood('Breakfast'),
                ),
                MealCard(
                  title: 'Lunch',
                  subtitle: '550 kcal • 1 item',
                  imageUrl:
                      'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=200&q=80',
                  progress: 0.6,
                  delay: 700,
                  onAdd: () => _navigateToAddFood('Lunch'),
                ),
                MealCard(
                  title: 'Dinner',
                  subtitle: 'Pending...',
                  imageUrl:
                      'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=200&q=80',
                  progress: 0.0,
                  delay: 800,
                  onAdd: () => _navigateToAddFood('Dinner'),
                ),
                MealCard(
                  title: 'Snacks',
                  subtitle: '120 kcal • 1 item',
                  imageUrl:
                      'https://images.unsplash.com/photo-1551024601-bec78aea704b?w=200&q=80',
                  progress: 0.3,
                  delay: 900,
                  onAdd: () => _navigateToAddFood('Snack'),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MacroProgress extends StatelessWidget {
  final String title;
  final String value;
  final double progress;
  final Color color;
  final int delay;

  const MacroProgress({
    super.key,
    required this.title,
    required this.value,
    required this.progress,
    required this.color,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ).animate(key: ValueKey('${title}_title')).fadeIn(delay: delay.ms),
        const SizedBox(height: 8),
        Container(
          height: 6,
          width: double.infinity,
          decoration: BoxDecoration(
            color: textGrey.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(3),
          ),
          child:
              FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: progress,
                    child: Container(
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  )
                  .animate(key: ValueKey('${title}_bar'))
                  .scaleX(
                    delay: (delay + 100).ms,
                    alignment: Alignment.centerLeft,
                    duration: 600.ms,
                  ),
        ),
        const SizedBox(height: 8),
        Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                color: textGrey,
                fontWeight: FontWeight.w600,
              ),
            )
            .animate(key: ValueKey('${title}_$value'))
            .fadeIn(delay: (delay + 200).ms),
      ],
    );
  }
}

class MealCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageUrl;
  final double progress;
  final int delay;
  final VoidCallback onAdd;

  const MealCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.progress,
    required this.delay,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7.0, vertical: 4.0),
      padding: const EdgeInsets.all(9.0),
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
        children: [
          SizedBox(
            width: 56,
            height: 56,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 56,
                  height: 56,
                  child: CircularProgressIndicator(
                    value: progress == 0 ? 1 : progress,
                    backgroundColor: textGrey.withValues(alpha: 0.15),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      progress == 0
                          ? textGrey.withValues(alpha: 0.3)
                          : mainGreen,
                    ),
                    strokeWidth: 4,
                  ),
                ).animate().scale(
                  delay: (delay + 100).ms,
                  curve: Curves.easeOutBack,
                  duration: 800.ms,
                ),
                ClipOval(
                  child: Image.network(
                    imageUrl,
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                  ),
                ).animate().fadeIn(delay: (delay + 200).ms),
              ],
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
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: textDark,
                  ),
                ).animate().fadeIn(delay: (delay + 100).ms).slideX(begin: -0.1),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 13,
                    color: textGrey,
                    fontWeight: FontWeight.w500,
                  ),
                ).animate().fadeIn(delay: (delay + 200).ms),
              ],
            ),
          ),
          GestureDetector(
            onTap: onAdd,
            child:
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: mainGreen.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    FontAwesomeIcons.plus,
                    size: 16,
                    color: mainGreen,
                  ),
                ).animate().scale(
                  delay: (delay + 300).ms,
                  curve: Curves.easeOutBack,
                ),
          ),
        ],
      ),
    ).animate().slideY(delay: delay.ms, begin: 0.1).fadeIn();
  }
}

// ============================================================================
// SCREEN 2: CALENDAR SCREEN
// ============================================================================

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  int _selectedDay = 20;
  String _currentMonth = 'October';

  void _onDaySelected(int day) {
    setState(() {
      _selectedDay = day;
    });
  }

  void _toggleMonth() {
    setState(() {
      _currentMonth = _currentMonth == 'October' ? 'November' : 'October';
      _selectedDay = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ).animate().fadeIn(duration: 400.ms),
        title: const Text(
          'Calendar',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ).animate().fadeIn(delay: 100.ms).slideY(begin: -0.2),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: cardWhite,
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
                    children: [
                      GestureDetector(
                            onTap: _toggleMonth,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  FontAwesomeIcons.chevronDown,
                                  size: 14,
                                  color: mainGreen,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  _currentMonth,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: textDark,
                                  ),
                                ),
                              ],
                            ),
                          )
                          .animate(key: ValueKey(_currentMonth))
                          .fadeIn()
                          .slideY(begin: -0.1),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su']
                            .map((day) {
                              return SizedBox(
                                width: 32,
                                child: Center(
                                  child: Text(
                                    day,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: textGrey,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ).animate().fadeIn(delay: 200.ms);
                            })
                            .toList(),
                      ),
                      const SizedBox(height: 16),
                      GridView.builder(
                        key: ValueKey(_currentMonth),
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 7,
                              mainAxisSpacing: 16,
                              crossAxisSpacing: 8,
                            ),
                        itemCount: 35,
                        itemBuilder: (context, index) {
                          int dayNumber = index + 1;
                          bool isNextMonth = dayNumber > 31;
                          int displayDay = isNextMonth
                              ? dayNumber - 31
                              : dayNumber;
                          bool isSelected =
                              displayDay == _selectedDay && !isNextMonth;

                          return GestureDetector(
                            onTap: () {
                              if (!isNextMonth) _onDaySelected(displayDay);
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? mainGreen
                                    : (isNextMonth
                                          ? Colors.transparent
                                          : bgLightGrey),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                displayDay.toString(),
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.w600,
                                  color: isSelected
                                      ? cardWhite
                                      : (isNextMonth
                                            ? textGrey.withValues(alpha: 0.5)
                                            : textDark),
                                ),
                              ),
                            ),
                          ).animate().scale(
                            delay: (300 + (index * 10)).ms,
                            curve: Curves.easeOutBack,
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    StatItem(
                      icon: FontAwesomeIcons.trophy,
                      title: 'Active streak',
                      value: '25 days',
                      delay: 600,
                    ),
                    StatItem(
                      icon: FontAwesomeIcons.certificate,
                      innerIcon: FontAwesomeIcons.check,
                      title: 'Balanced days',
                      value: '18 / 31',
                      delay: 700,
                    ),
                    StatItem(
                      icon: FontAwesomeIcons.weightScale,
                      title: 'Weight Progress',
                      value: '- 2.4 kg',
                      delay: 800,
                    ),
                  ],
                ),
                const SizedBox(height: 40),
                GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Progress Shared!'),
                        backgroundColor: mainGreen,
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 7.0),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    decoration: BoxDecoration(
                      color: cardWhite,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: textGrey.withValues(alpha: 0.2),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.02),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          FontAwesomeIcons.arrowUpFromBracket,
                          size: 18,
                          color: mainGreen,
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Share Progress',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: mainGreen,
                          ),
                        ),
                      ],
                    ),
                  ).animate().slideY(delay: 900.ms, begin: 0.2).fadeIn(),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class StatItem extends StatelessWidget {
  final IconData icon;
  final IconData? innerIcon;
  final String title;
  final String value;
  final int delay;

  const StatItem({
    super.key,
    required this.icon,
    this.innerIcon,
    required this.title,
    required this.value,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4.0),
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: cardWhite,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            SizedBox(
              width: 36,
              height: 36,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    icon,
                    size: 28,
                    color: textGrey.withValues(alpha: 0.4),
                  ).animate().scale(delay: delay.ms, curve: Curves.bounceOut),
                  if (innerIcon != null)
                    Icon(innerIcon, size: 12, color: mainGreen).animate().scale(
                      delay: (delay + 100).ms,
                      curve: Curves.easeOutBack,
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                color: textGrey,
                fontWeight: FontWeight.w600,
              ),
            ).animate().fadeIn(delay: (delay + 100).ms),
            const SizedBox(height: 4),
            Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ).animate().fadeIn(delay: (delay + 200).ms),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 3: ADD FOOD SCREEN
// ============================================================================

class AddFoodScreen extends StatefulWidget {
  final String mealName;
  const AddFoodScreen({super.key, required this.mealName});

  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  FoodCategory _selectedCategory = FoodCategory.all;
  String _searchQuery = '';
  final Set<int> _selectedFoodIndices = {};

  final List<Map<String, dynamic>> _foodItems = [
    {
      'name': 'Avocado Toast',
      'cal': 250,
      'cat': FoodCategory.popular,
      'icon': '🥑',
    },
    {
      'name': 'Grilled Chicken',
      'cal': 350,
      'cat': FoodCategory.recent,
      'icon': '🍗',
    },
    {
      'name': 'Greek Yogurt',
      'cal': 120,
      'cat': FoodCategory.favorites,
      'icon': '🥣',
    },
    {'name': 'Oatmeal', 'cal': 180, 'cat': FoodCategory.popular, 'icon': '🌾'},
    {
      'name': 'Almonds',
      'cal': 160,
      'cat': FoodCategory.favorites,
      'icon': '🥜',
    },
    {
      'name': 'Salmon Salad',
      'cal': 420,
      'cat': FoodCategory.recent,
      'icon': '🥗',
    },
  ];

  List<Map<String, dynamic>> get _filteredFoods {
    return _foodItems.where((food) {
      final matchesCategory =
          _selectedCategory == FoodCategory.all ||
          food['cat'] == _selectedCategory;
      final matchesSearch = (food['name'] as String).toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _toggleFoodSelection(int index) {
    setState(() {
      if (_selectedFoodIndices.contains(index)) {
        _selectedFoodIndices.remove(index);
      } else {
        _selectedFoodIndices.add(index);
      }
    });
  }

  void _addSelectedFoods() {
    int totalAddedCals = 0;
    for (var i in _selectedFoodIndices) {
      totalAddedCals += _filteredFoods[i]['cal'] as int;
    }
    if (Navigator.canPop(context)) {
      Navigator.pop(context, totalAddedCals);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ).animate().fadeIn(duration: 400.ms),
        title: Text(
          'Add to ${widget.mealName}',
          style: const TextStyle(
            color: textDark,
            fontSize: 18,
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
                    hintText: 'Search food...',
                    hintStyle: const TextStyle(color: textGrey, fontSize: 15),
                    border: InputBorder.none,
                    icon: const Icon(Icons.search, color: textGrey),
                    suffixIcon: const Icon(
                      Icons.qr_code_scanner,
                      color: mainGreen,
                    ),
                  ),
                ),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
              const SizedBox(height: 24),

              // Categories
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: FoodCategory.values.map((cat) {
                    final bool isSelected = _selectedCategory == cat;
                    return GestureDetector(
                      onTap: () => setState(() {
                        _selectedCategory = cat;
                        _selectedFoodIndices.clear();
                      }),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20.0,
                          vertical: 12.0,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? mainGreen : cardWhite,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isSelected
                                ? mainGreen
                                : textGrey.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Text(
                          cat.name.toUpperCase(),
                          style: TextStyle(
                            color: isSelected ? cardWhite : textGrey,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.1),
              ),
              const SizedBox(height: 24),

              // Food List
              Expanded(
                child: _filteredFoods.isEmpty
                    ? const Center(
                        child: Text(
                          'No food found.',
                          style: TextStyle(color: textGrey),
                        ),
                      )
                    : ListView.separated(
                        itemCount: _filteredFoods.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final food = _filteredFoods[index];
                          final bool isSelected = _selectedFoodIndices.contains(
                            index,
                          );
                          return GestureDetector(
                            onTap: () => _toggleFoodSelection(index),
                            child:
                                AnimatedContainer(
                                      duration: const Duration(
                                        milliseconds: 300,
                                      ),
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 7.0,
                                      ),
                                      padding: const EdgeInsets.all(16.0),
                                      decoration: BoxDecoration(
                                        color: cardWhite,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: isSelected
                                              ? mainGreen
                                              : Colors.transparent,
                                          width: 2,
                                        ),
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
                                              color: bgLightGrey,
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                            ),
                                            child: Text(
                                              food['icon'] as String,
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
                                                    color: textDark,
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  '${food['cal']} kcal',
                                                  style: const TextStyle(
                                                    color: mainGreen,
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Icon(
                                            isSelected
                                                ? Icons.check_circle
                                                : Icons.circle_outlined,
                                            color: isSelected
                                                ? mainGreen
                                                : textGrey,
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

              const SizedBox(height: 16),

              // Bottom Add Button
              if (_selectedFoodIndices.isNotEmpty)
                GestureDetector(
                  onTap: _addSelectedFoods,
                  child:
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.symmetric(vertical: 18.0),
                        decoration: BoxDecoration(
                          color: mainGreen,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: mainGreen.withValues(alpha: 0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            'Add ${_selectedFoodIndices.length} Item(s)',
                            style: const TextStyle(
                              color: cardWhite,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ).animate().scale(
                        duration: 400.ms,
                        curve: Curves.easeOutBack,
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
// SCREEN 4: ANALYTICS SCREEN
// ============================================================================

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  ChartFilter _selectedFilter = ChartFilter.week;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ).animate().fadeIn(duration: 400.ms),
        title: const Text(
          'Analytics',
          style: TextStyle(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              // Filter Toggle
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.all(6.0),
                decoration: BoxDecoration(
                  color: cardWhite,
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
                  children: ChartFilter.values.map((filter) {
                    final bool isSelected = _selectedFilter == filter;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedFilter = filter),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: isSelected ? textDark : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Center(
                            child: Text(
                              filter.name.toUpperCase(),
                              style: TextStyle(
                                color: isSelected ? cardWhite : textGrey,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
              const SizedBox(height: 24),

              // Chart Area
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(20.0),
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Macro Distribution',
                            style: TextStyle(
                              color: textDark,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            _selectedFilter == ChartFilter.week
                                ? 'Avg 1,850 kcal'
                                : 'Avg 1,920 kcal',
                            style: const TextStyle(
                              color: mainGreen,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      Expanded(
                        child:
                            BarChart(
                                  key: ValueKey(_selectedFilter),
                                  BarChartData(
                                    alignment: BarChartAlignment.spaceAround,
                                    maxY: 300,
                                    barTouchData: BarTouchData(enabled: false),
                                    titlesData: FlTitlesData(
                                      show: true,
                                      bottomTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: true,
                                          getTitlesWidget: (value, meta) {
                                            const style = TextStyle(
                                              color: textGrey,
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                            );
                                            String text =
                                                _selectedFilter ==
                                                    ChartFilter.week
                                                ? [
                                                    'M',
                                                    'T',
                                                    'W',
                                                    'T',
                                                    'F',
                                                    'S',
                                                    'S',
                                                  ][value.toInt() % 7]
                                                : 'W${value.toInt() + 1}';
                                            return SideTitleWidget(
                                              axisSide: meta.axisSide,
                                              child: Text(text, style: style),
                                            );
                                          },
                                        ),
                                      ),
                                      leftTitles: AxisTitles(
                                        sideTitles: SideTitles(
                                          showTitles: false,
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
                                    barGroups:
                                        _selectedFilter == ChartFilter.week
                                        ? _getWeeklyChartData()
                                        : _getMonthlyChartData(),
                                  ),
                                )
                                .animate(key: ValueKey(_selectedFilter))
                                .scaleY(
                                  alignment: Alignment.bottomCenter,
                                  duration: 600.ms,
                                  curve: Curves.easeOutBack,
                                ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildLegend(accentOrange, 'Carbs'),
                          _buildLegend(mainGreen, 'Protein'),
                          _buildLegend(Colors.blueAccent, 'Fat'),
                        ],
                      ).animate().fadeIn(delay: 400.ms),
                    ],
                  ),
                ).animate().scale(duration: 500.ms, curve: Curves.easeOutBack),
              ),
              const SizedBox(height: 24),

              // Additional Summary Widget
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: bgLightGrey,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        color: mainGreen,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        FontAwesomeIcons.medal,
                        color: cardWhite,
                        size: 24,
                      ),
                    ).animate().scale(delay: 500.ms, curve: Curves.bounceOut),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Excellent Consistency!',
                            style: TextStyle(
                              color: textDark,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'You kept your carbs under 200g for 5 days.',
                            style: TextStyle(
                              color: textGrey,
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2),
              const SizedBox(height: 24),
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
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: textDark,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  List<BarChartGroupData> _getWeeklyChartData() {
    return [
      _buildStackedBar(0, 120, 80, 50),
      _buildStackedBar(1, 150, 60, 40),
      _buildStackedBar(2, 110, 90, 60),
      _buildStackedBar(3, 90, 70, 50),
      _buildStackedBar(4, 160, 85, 45),
      _buildStackedBar(5, 140, 75, 55),
      _buildStackedBar(6, 130, 80, 60),
    ];
  }

  List<BarChartGroupData> _getMonthlyChartData() {
    return [
      _buildStackedBar(0, 180, 100, 70),
      _buildStackedBar(1, 160, 110, 60),
      _buildStackedBar(2, 190, 95, 80),
      _buildStackedBar(3, 175, 105, 65),
    ];
  }

  BarChartGroupData _buildStackedBar(
    int x,
    double carbs,
    double protein,
    double fat,
  ) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: carbs + protein + fat,
          width: 16,
          borderRadius: BorderRadius.circular(6),
          rodStackItems: [
            BarChartRodStackItem(0, carbs, accentOrange),
            BarChartRodStackItem(carbs, carbs + protein, mainGreen),
            BarChartRodStackItem(
              carbs + protein,
              carbs + protein + fat,
              Colors.blueAccent,
            ),
          ],
        ),
      ],
    );
  }
}
