import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS ---
enum MealCategory { breakfast, lunch, dinner, snack, custom }

// --- DUMMY DATA MODELS ---
class ReminderData {
  String id;
  String title;
  TimeOfDay time;
  IconData icon;
  bool isActive;
  MealCategory category;
  List<String> activeDays;

  ReminderData({
    required this.id,
    required this.title,
    required this.time,
    required this.icon,
    required this.isActive,
    required this.category,
    required this.activeDays,
  });
}

class DummyData {
  static List<ReminderData> reminders = [
    ReminderData(
      id: '1',
      title: 'Breakfast',
      time: const TimeOfDay(hour: 8, minute: 0),
      icon: Icons.free_breakfast_rounded,
      isActive: true,
      category: MealCategory.breakfast,
      activeDays: ['M', 'T', 'W', 'T', 'F', 'S', 'S'],
    ),
    ReminderData(
      id: '2',
      title: 'Lunch',
      time: const TimeOfDay(hour: 13, minute: 30),
      icon: Icons.lunch_dining_rounded,
      isActive: true,
      category: MealCategory.lunch,
      activeDays: ['M', 'T', 'W', 'T', 'F'],
    ),
    ReminderData(
      id: '3',
      title: 'Snack',
      time: const TimeOfDay(hour: 16, minute: 45),
      icon: Icons.apple_rounded,
      isActive: false,
      category: MealCategory.snack,
      activeDays: ['M', 'W', 'F'],
    ),
    ReminderData(
      id: '4',
      title: 'Dinner',
      time: const TimeOfDay(hour: 20, minute: 0),
      icon: Icons.dinner_dining_rounded,
      isActive: true,
      category: MealCategory.dinner,
      activeDays: ['M', 'T', 'W', 'T', 'F', 'S', 'S'],
    ),
  ];
}

// --- SCREEN 1: MEAL REMINDER LIST ---
class MealReminderScreen extends StatefulWidget {
  const MealReminderScreen({super.key});

  @override
  State<MealReminderScreen> createState() => MealReminderScreenState();
}

class MealReminderScreenState extends State<MealReminderScreen> {
  final Color primaryColor = const Color(0xFF14B8A6);
  final Color bgColor = const Color(0xFFF5F7FA);

  void toggleReminder(int index, bool value) {
    setState(() {
      DummyData.reminders[index].isActive = value;
    });
  }

  String formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'Meal Reminders',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 24),
        ).animate().fade(duration: 400.ms).slideX(),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: CircleAvatar(
              backgroundImage: const NetworkImage('https://randomuser.me/api/portraits/men/11.jpg'),
              backgroundColor: primaryColor.withValues(alpha: 0.1),
            ).animate().scale(duration: 400.ms),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: primaryColor.withValues(alpha: 0.3),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Stay on Track!',
                        style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'View your compliance stats',
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 14),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const ReminderStatsScreen()));
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: primaryColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Icon(Icons.bar_chart_rounded),
                  )
                ],
              ),
            ).animate().fade(duration: 500.ms).slideY(begin: -0.2, end: 0),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
              itemCount: DummyData.reminders.length,
              itemBuilder: (context, index) {
                final reminder = DummyData.reminders[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => EditReminderScreen(reminderData: reminder)),
                      ).then((_) => setState(() {}));
                    },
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
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                              color: reminder.isActive ? primaryColor.withValues(alpha: 0.1) : Colors.grey.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              reminder.icon,
                              color: reminder.isActive ? primaryColor : Colors.grey,
                              size: 30,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  reminder.title,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  formatTime(reminder.time),
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: reminder.isActive ? primaryColor : Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: reminder.isActive,
                            onChanged: (val) => toggleReminder(index, val),
                            activeThumbColor: Colors.white,
                            activeTrackColor: primaryColor,
                            inactiveTrackColor: Colors.grey.withValues(alpha: 0.2),
                            inactiveThumbColor: Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  ).animate().fade(delay: Duration(milliseconds: 100 * index)).slideX(begin: 0.1, end: 0),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primaryColor,
        onPressed: () {
          final newReminder = ReminderData(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            title: 'Custom Meal',
            time: TimeOfDay.now(),
            icon: Icons.restaurant_menu_rounded,
            isActive: true,
            category: MealCategory.custom,
            activeDays: ['M', 'T', 'W', 'T', 'F', 'S', 'S'],
          );
          DummyData.reminders.add(newReminder);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => EditReminderScreen(reminderData: newReminder)),
          ).then((_) => setState(() {}));
        },
        icon: const Icon(Icons.add_rounded, color: Colors.white),
        label: const Text("Custom Reminder", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ).animate().scale(delay: 500.ms),
    );
  }
}

// --- SCREEN 2: EDIT/CUSTOM REMINDER ---
class EditReminderScreen extends StatefulWidget {
  final ReminderData reminderData;
  const EditReminderScreen({super.key, required this.reminderData});

  @override
  State<EditReminderScreen> createState() => EditReminderScreenState();
}

class EditReminderScreenState extends State<EditReminderScreen> {
  final Color primaryColor = const Color(0xFF14B8A6);
  final Color bgColor = const Color(0xFFF5F7FA);
  late TimeOfDay selectedTime;
  final List<String> weekDays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
  late List<String> currentDays;

  @override
  void initState() {
    super.initState();
    selectedTime = widget.reminderData.time;
    currentDays = List.from(widget.reminderData.activeDays);
  }

  Future<void> pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: primaryColor,
              onPrimary: Colors.white,
              onSurface: Colors.black87,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  void toggleDay(String day) {
    setState(() {
      if (currentDays.contains(day)) {
        currentDays.remove(day);
      } else {
        currentDays.add(day);
      }
    });
  }

  void saveReminder() {
    widget.reminderData.time = selectedTime;
    widget.reminderData.activeDays = currentDays;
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
        title: Text(
          'Edit ${widget.reminderData.title}',
          style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: primaryColor.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(widget.reminderData.icon, size: 50, color: primaryColor),
            ).animate().scale(duration: 400.ms),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15, offset: const Offset(0, 5))
                ],
              ),
              child: Column(
                children: [
                  const Text('Reminder Time', style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 16),
                  InkWell(
                    onTap: pickTime,
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: primaryColor.withValues(alpha: 0.3), width: 2),
                        borderRadius: BorderRadius.circular(16),
                        color: primaryColor.withValues(alpha: 0.05),
                      ),
                      child: Text(
                        selectedTime.format(context),
                        style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: primaryColor),
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fade(delay: 100.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 30),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 15, offset: const Offset(0, 5))
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Repeat Days', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
                  const SizedBox(height: 20),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: weekDays.map((day) {
                        bool isSelected = currentDays.contains(day);
                        return GestureDetector(
                          onTap: () => toggleDay(day),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color: isSelected ? primaryColor : Colors.grey.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                day,
                                style: TextStyle(
                                  color: isSelected ? Colors.white : Colors.black54,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ).animate().fade(delay: 200.ms).slideY(begin: 0.1, end: 0),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: saveReminder,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 5,
                  shadowColor: primaryColor.withValues(alpha: 0.4),
                ),
                child: const Text(
                  'Save Reminder',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ).animate().fade(delay: 300.ms).slideY(begin: 0.1, end: 0),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 3: REMINDER STATS ---
class ReminderStatsScreen extends StatefulWidget {
  const ReminderStatsScreen({super.key});

  @override
  State<ReminderStatsScreen> createState() => ReminderStatsScreenState();
}

class ReminderStatsScreenState extends State<ReminderStatsScreen> {
  final Color primaryColor = const Color(0xFF14B8A6);
  final Color bgColor = const Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Weekly Adherence',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: buildStatCard("Meals on Time", "24", Icons.check_circle_rounded, primaryColor)
                      .animate().fade().slideX(begin: -0.1, end: 0),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: buildStatCard("Missed", "4", Icons.cancel_rounded, Colors.redAccent)
                      .animate().fade().slideX(begin: 0.1, end: 0),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 15, offset: const Offset(0, 5))
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Punctuality Overview',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    height: 250,
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 5,
                        minY: 0,
                        gridData: const FlGridData(show: false),
                        borderData: FlBorderData(show: false),
                        titlesData: FlTitlesData(
                          show: true,
                          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                                return Padding(
                                  padding: const EdgeInsets.only(top: 8.0),
                                  child: Text(
                                    days[value.toInt()],
                                    style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 12),
                                  ),
                                );
                              },
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              interval: 1,
                              getTitlesWidget: (value, meta) {
                                return Text(
                                  value.toInt().toString(),
                                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                                );
                              },
                            ),
                          ),
                        ),
                        barGroups: [
                          makeBarData(0, 4, primaryColor),
                          makeBarData(1, 3, primaryColor),
                          makeBarData(2, 5, primaryColor),
                          makeBarData(3, 4, primaryColor),
                          makeBarData(4, 2, primaryColor),
                          makeBarData(5, 5, primaryColor),
                          makeBarData(6, 4, primaryColor),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ).animate().fade(delay: 200.ms).slideY(begin: 0.1, end: 0),
          ],
        ),
      ),
    );
  }

  Widget buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))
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
          Text(value, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: color)),
          const SizedBox(height: 4),
          Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  BarChartGroupData makeBarData(int x, double y, Color color) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: color,
          width: 16,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(6),
            topRight: Radius.circular(6),
          ),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 5,
            color: color.withValues(alpha: 0.1),
          ),
        ),
      ],
    );
  }
}