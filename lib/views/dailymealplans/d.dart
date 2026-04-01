import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

import '../dailynutrition/d.dart';

// --- Constants & Colors ---

const Color textDark = Color(0xFF1E1E1E);
const Color textGrey = Color(0xFF8A8A8E);
const Color cardWhite = Colors.white;
const Color primaryBlue = Color(0xFF2196F3);
const Color deepBlue = Color(0xFF1E5BB5);
const Color bgBlue = Color(0xFF2B83F6);

const Color carbColor = Color(0xFFE53935);
const Color proteinColor = Color(0xFF00ACC1);
const Color fatColor = Color(0xFF8E24AA);

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums ---

enum MealCategory { planned, tracked }

enum TabSelection { recently, favorites, tracked }

enum MealType { breakfast, lunch, dinner, snack }

// ============================================================================
// SCREEN 1: DAILY MEAL PLAN SCREEN
// ============================================================================

class DailyMealPlanScreen extends StatefulWidget {
  const DailyMealPlanScreen({super.key});

  @override
  State<DailyMealPlanScreen> createState() => _DailyMealPlanScreenState();
}

class _DailyMealPlanScreenState extends State<DailyMealPlanScreen> {
  int _selectedDate = 18;

  final List<Map<String, dynamic>> _dates = [
    {'day': 'S', 'date': 15, 'hasDot': false},
    {'day': 'M', 'date': 16, 'hasDot': true},
    {'day': 'T', 'date': 17, 'hasDot': false},
    {'day': 'W', 'date': 18, 'hasDot': false},
    {'day': 'T', 'date': 19, 'hasDot': false},
    {'day': 'F', 'date': 20, 'hasDot': false},
    {'day': 'S', 'date': 21, 'hasDot': false},
  ];

  int _kcalsLeft = 1247;

  void _navigateToMealDetails(MealType type) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => MealDetailScreen(mealType: type)),
    ).then((_) {
      // Simulate updating kcals when returning
      setState(() {
        _kcalsLeft = (_kcalsLeft - 150).clamp(0, 3000);
      });
    });
  }

  void _navigateToAnalytics() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ProgressAnalyticsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ).animate().fadeIn(duration: 400.ms),
        title: const Text(
          'Daily Meal Plan',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
        actions: [
          IconButton(
            icon: const Icon(
              FontAwesomeIcons.crown,
              color: Color(0xFFFFCA28),
              size: 20,
            ),
            onPressed: _navigateToAnalytics,
          ).animate().fadeIn(duration: 400.ms).scale(),
          const Padding(
            padding: EdgeInsets.only(right: 14.0, left: 8.0),
            child: CircleAvatar(
              radius: 16,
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Dates Strip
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
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: _dates.map((d) {
                      final bool isSelected = d['date'] == _selectedDate;
                      return GestureDetector(
                        onTap: () =>
                            setState(() => _selectedDate = d['date'] as int),
                        child: DateItem(
                          day: d['day'] as String,
                          date: '${d['date']}',
                          isSelected: isSelected,
                          hasDot: d['hasDot'] as bool,
                        ),
                      );
                    }).toList(),
                  ),
                ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.1),
                const SizedBox(height: 10),

                // Chart and Macros Area
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(10.0),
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
                  child: Row(
                    children: [
                      // Gauge Chart
                      Expanded(
                        flex: 5,
                        child: SizedBox(
                          height: 150,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              PieChart(
                                    PieChartData(
                                      startDegreeOffset: 180,
                                      sectionsSpace: 0,
                                      centerSpaceRadius: 50,
                                      sections: [
                                        PieChartSectionData(
                                          value: 35,
                                          color: primaryBlue,
                                          radius: 12,
                                          showTitle: false,
                                        ),
                                        PieChartSectionData(
                                          value: 15,
                                          color: textGrey.withValues(
                                            alpha: 0.15,
                                          ),
                                          radius: 12,
                                          showTitle: false,
                                        ),
                                        PieChartSectionData(
                                          value: 50,
                                          color: Colors.transparent,
                                          radius: 12,
                                          showTitle: false,
                                        ),
                                      ],
                                    ),
                                  )
                                  .animate(key: ValueKey(_kcalsLeft))
                                  .scale(
                                    duration: 800.ms,
                                    curve: Curves.easeOutBack,
                                  ),
                              Positioned(
                                bottom: 20,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      FontAwesomeIcons.bolt,
                                      size: 14,
                                      color: textGrey,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                          '$_kcalsLeft',
                                          style: const TextStyle(
                                            fontSize: 28,
                                            fontWeight: FontWeight.w900,
                                            color: textDark,
                                          ),
                                        )
                                        .animate(key: ValueKey(_kcalsLeft))
                                        .fadeIn()
                                        .slideY(begin: 0.2),
                                    const Text(
                                      'KCALS LEFT',
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: textGrey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Macros
                      Expanded(
                        flex: 4,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            MacroRow(
                              label: 'CARBS',
                              value: '122g left',
                              color: carbColor,
                              progress: 0.3,
                            ),
                            const SizedBox(height: 12),
                            MacroRow(
                              label: 'PROTEIN',
                              value: '44g left',
                              color: proteinColor,
                              progress: 0.6,
                            ),
                            const SizedBox(height: 12),
                            MacroRow(
                              label: 'FAT',
                              value: '203g left',
                              color: fatColor,
                              progress: 0.8,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ).animate().slideY(delay: 200.ms, begin: 0.1).fadeIn(),
                const SizedBox(height: 6),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 7.0),
                  child: const Text(
                    'Planned Meals',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: textDark,
                    ),
                  ),
                ).animate().fadeIn(delay: 300.ms),
                const SizedBox(height: 1),

                // Meal Cards
                GestureDetector(
                  onTap: () => _navigateToMealDetails(MealType.breakfast),
                  child: MealSummaryCard(
                    title: 'Breakfast',
                    cals: '170 kcal',
                    subtitle: 'C: 29g P: 20g F: 17g',
                    imageUrl:
                        'https://images.unsplash.com/photo-1533089860892-a7c6f0a88666?w=100&q=80',
                    isExpanded: true,
                    delay: 400,
                  ),
                ),
                GestureDetector(
                  onTap: () => _navigateToMealDetails(MealType.lunch),
                  child: MealSummaryCard(
                    title: 'Lunch',
                    cals: '750-890 kcals',
                    subtitle: 'Not logged yet',
                    imageUrl:
                        'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=100&q=80',
                    isExpanded: false,
                    delay: 500,
                  ),
                ),
                GestureDetector(
                  onTap: () => _navigateToMealDetails(MealType.dinner),
                  child: MealSummaryCard(
                    title: 'Dinner',
                    cals: '452-567 kcals',
                    subtitle: 'Not logged yet',
                    imageUrl:
                        'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=100&q=80',
                    isExpanded: false,
                    delay: 600,
                  ),
                ),
                GestureDetector(
                  onTap: () => _navigateToMealDetails(MealType.lunch),
                  child: MealSummaryCard(
                    title: 'Lunch',
                    cals: '750-890 kcals',
                    subtitle: 'Not logged yet',
                    imageUrl:
                    'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=100&q=80',
                    isExpanded: false,
                    delay: 500,
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DateItem extends StatelessWidget {
  final String day;
  final String date;
  final bool isSelected;
  final bool hasDot;

  const DateItem({
    super.key,
    required this.day,
    required this.date,
    required this.isSelected,
    this.hasDot = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          day,
          style: TextStyle(
            fontSize: 12,
            color: isSelected ? textDark : textGrey,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 36,
          height: 46,
          decoration: BoxDecoration(
            color: isSelected ? primaryBlue : Colors.transparent,
            borderRadius: BorderRadius.circular(18),
          ),
          alignment: Alignment.center,
          child: Text(
            date,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isSelected ? cardWhite : textDark,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: 4,
          height: 4,
          decoration: BoxDecoration(
            color: hasDot ? primaryBlue : Colors.transparent,
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }
}

class MacroRow extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final double progress;

  const MacroRow({
    super.key,
    required this.label,
    required this.value,
    required this.color,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
            Text(value, style: const TextStyle(fontSize: 10, color: textGrey)),
          ],
        ),
        const SizedBox(height: 4),
        Container(
          height: 4,
          decoration: BoxDecoration(
            color: textGrey.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(2),
          ),
          child:
              FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: progress,
                    child: Container(
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  )
                  .animate(key: ValueKey(value))
                  .scaleX(alignment: Alignment.centerLeft, duration: 600.ms),
        ),
      ],
    );
  }
}

class MealSummaryCard extends StatelessWidget {
  final String title;
  final String cals;
  final String subtitle;
  final String imageUrl;
  final bool isExpanded;
  final int delay;

  const MealSummaryCard({
    super.key,
    required this.title,
    required this.cals,
    required this.subtitle,
    required this.imageUrl,
    this.isExpanded = false,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7.0, vertical: 4.0),
      padding: const EdgeInsets.all(10.0),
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
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  imageUrl,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: textDark,
                          ),
                        ),
                        if (isExpanded) ...[
                          const SizedBox(width: 8),
                          const Icon(
                            FontAwesomeIcons.solidFaceSmile,
                            size: 14,
                            color: Color(0xFF81C784),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isExpanded ? subtitle : cals,
                      style: const TextStyle(fontSize: 12, color: textGrey),
                    ),
                  ],
                ),
              ),
              Icon(
                isExpanded ? FontAwesomeIcons.chevronUp : FontAwesomeIcons.plus,
                size: 16,
                color: isExpanded ? textGrey : primaryBlue,
              ),
            ],
          ),
          if (isExpanded) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.only(top: 12.0),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: textGrey.withValues(alpha: 0.1)),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text(
                              'Meat Lasagna (Kirkland)',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: textDark,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Icon(
                              FontAwesomeIcons.solidCircleCheck,
                              size: 12,
                              color: primaryBlue,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          '340kcal · 1x portion (85g)',
                          style: TextStyle(fontSize: 11, color: textGrey),
                        ),
                      ],
                    ),
                  ),
                  const Icon(FontAwesomeIcons.xmark, size: 16, color: textGrey),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
          ],
        ],
      ),
    ).animate().slideY(delay: delay.ms, begin: 0.1).fadeIn();
  }
}

// ============================================================================
// SCREEN 2: MEAL DETAIL / LOGGING SCREEN
// ============================================================================

class MealDetailScreen extends StatefulWidget {
  final MealType mealType;
  const MealDetailScreen({super.key, required this.mealType});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  TabSelection _selectedTab = TabSelection.tracked;
  bool _isMenuExpanded = false;

  void _toggleMenu() {
    setState(() => _isMenuExpanded = !_isMenuExpanded);
  }

  void _logFood() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Food logged successfully!'),
        backgroundColor: primaryBlue,
      ),
    );
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && Navigator.canPop(context)) Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cardWhite,
      body: Stack(
        children: [
          // Blue Header Background
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 240,
            child: Container(color: bgBlue),
          ),
          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(14.0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios_new,
                          color: cardWhite,
                          size: 20,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                                  widget.mealType.name[0].toUpperCase() +
                                      widget.mealType.name.substring(1),
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: cardWhite,
                                  ),
                                )
                                .animate()
                                .fadeIn(delay: 100.ms)
                                .slideY(begin: -0.2),
                            const SizedBox(height: 4),
                            Text(
                              'Wed, 18 Mar',
                              style: TextStyle(
                                fontSize: 13,
                                color: cardWhite.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 48), // Balance for back button
                    ],
                  ),
                ),

                // Tabs
                Container(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 14.0,
                    vertical: 8.0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: TabSelection.values.map((tab) {
                      final isSelected = _selectedTab == tab;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedTab = tab),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected ? deepBlue : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            tab.name[0].toUpperCase() + tab.name.substring(1),
                            style: TextStyle(
                              color: isSelected
                                  ? cardWhite
                                  : cardWhite.withValues(alpha: 0.7),
                              fontSize: 14,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ).animate().fadeIn(delay: 200.ms),
                const SizedBox(height: 16),

                // Main Content Body
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      color: cardWhite,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(32),
                        topRight: Radius.circular(32),
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(32),
                        topRight: Radius.circular(32),
                      ),
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: Column(
                            children: [
                              // Search Bar
                              Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 7.0,
                                      vertical: 8.0,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16.0,
                                      vertical: 4.0,
                                    ),
                                    decoration: BoxDecoration(
                                      color: bgLight,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: textGrey.withValues(alpha: 0.2),
                                      ),
                                    ),
                                    child: const TextField(
                                      decoration: InputDecoration(
                                        hintText: 'Search food or meals',
                                        hintStyle: TextStyle(
                                          color: textGrey,
                                          fontSize: 14,
                                        ),
                                        border: InputBorder.none,
                                        icon: Icon(
                                          FontAwesomeIcons.magnifyingGlass,
                                          color: textGrey,
                                          size: 16,
                                        ),
                                        suffixIcon: Icon(
                                          FontAwesomeIcons.barcode,
                                          color: textGrey,
                                          size: 18,
                                        ),
                                      ),
                                    ),
                                  )
                                  .animate()
                                  .slideY(delay: 300.ms, begin: 0.1)
                                  .fadeIn(),
                              const SizedBox(height: 16),

                              // Food Items List
                              _buildFoodItemCard(
                                'Meat Lasagna (Kirkland)',
                                '340kcal · 1x portion (340g)',
                                true,
                                const Color(0xFF81C784),
                                FontAwesomeIcons.solidFaceSmile,
                                400,
                              ),
                              _buildFoodItemCard(
                                'Spaghetti with meat sauce',
                                '255 kcal · 1x portion (280g)',
                                false,
                                const Color(0xFFFFB74D),
                                FontAwesomeIcons.solidFaceFrown,
                                500,
                              ),
                              _buildFoodItemCard(
                                'Grilled Chicken Salad',
                                '420kcal · 1x portion (250g)',
                                true,
                                const Color(0xFF81C784),
                                FontAwesomeIcons.solidFaceSmile,
                                600,
                              ),

                              const SizedBox(height: 80),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Floating Action Menu
          Positioned(
            bottom: 24,
            right: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (_isMenuExpanded) ...[
                  _buildFloatingMenuPill(
                    FontAwesomeIcons.bellConcierge,
                    'New Meals',
                    () {},
                  ),
                  const SizedBox(height: 12),
                  _buildFloatingMenuPill(
                    FontAwesomeIcons.bookOpen,
                    'New Recipes',
                    () {},
                  ),
                  const SizedBox(height: 12),
                  _buildFloatingMenuPill(
                    FontAwesomeIcons.utensils,
                    'New Foods',
                    _logFood,
                  ),
                  const SizedBox(height: 16),
                ],
                GestureDetector(
                  onTap: _toggleMenu,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: _isMenuExpanded ? textDark : bgBlue,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      _isMenuExpanded
                          ? FontAwesomeIcons.xmark
                          : FontAwesomeIcons.plus,
                      color: cardWhite,
                      size: 24,
                    ),
                  ),
                ).animate().scale(delay: 700.ms, curve: Curves.easeOutBack),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFoodItemCard(
    String title,
    String cals,
    bool isVerified,
    Color moodColor,
    IconData moodIcon,
    int delay,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7.0, vertical: 6.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: textGrey.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            moodIcon,
            color: moodColor,
            size: 28,
          ).animate().scale(delay: delay.ms, curve: Curves.bounceOut),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: textDark,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (isVerified) ...[
                      const SizedBox(width: 4),
                      const Icon(
                        FontAwesomeIcons.solidCircleCheck,
                        size: 14,
                        color: primaryBlue,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  cals,
                  style: const TextStyle(fontSize: 12, color: textGrey),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.all(6),
            decoration: const BoxDecoration(
              color: Color(0xFF4CAF50),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              FontAwesomeIcons.check,
              size: 12,
              color: cardWhite,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms).slideX(begin: 0.05);
  }

  Widget _buildFloatingMenuPill(
    IconData icon,
    String text,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: () {
        _toggleMenu();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: cardWhite,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: textGrey),
            const SizedBox(width: 12),
            Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: textDark,
              ),
            ),
          ],
        ),
      ).animate().slideX(begin: 0.5).fadeIn(),
    );
  }
}

// ============================================================================
// SCREEN 3: PROGRESS ANALYTICS SCREEN
// ============================================================================

class ProgressAnalyticsScreen extends StatefulWidget {
  const ProgressAnalyticsScreen({super.key});

  @override
  State<ProgressAnalyticsScreen> createState() =>
      _ProgressAnalyticsScreenState();
}

class _ProgressAnalyticsScreenState extends State<ProgressAnalyticsScreen> {
  bool _isWeekly = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(duration: 400.ms),
        title: const Text(
          'Progress Analytics',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textDark,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              // Toggle
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.all(6.0),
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
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _isWeekly = true),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: _isWeekly ? textDark : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Weekly',
                            style: TextStyle(
                              color: _isWeekly ? cardWhite : textGrey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _isWeekly = false),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: !_isWeekly ? textDark : Colors.transparent,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            'Monthly',
                            style: TextStyle(
                              color: !_isWeekly ? cardWhite : textGrey,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 100.ms).slideY(begin: 0.1),
              const SizedBox(height: 32),

              // Chart Container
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
                      const Text(
                        'Calorie Deficit',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: textDark,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _isWeekly ? 'Avg: -300 kcal/day' : 'Avg: -250 kcal/day',
                        style: const TextStyle(fontSize: 14, color: textGrey),
                      ),
                      const SizedBox(height: 32),
                      Expanded(
                        child:
                            BarChart(
                                  key: ValueKey(_isWeekly),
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
                                              color: textGrey,
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                            );
                                            String text = _isWeekly
                                                ? [
                                                    'Mon',
                                                    'Tue',
                                                    'Wed',
                                                    'Thu',
                                                    'Fri',
                                                    'Sat',
                                                    'Sun',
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
                                    barGroups: _isWeekly
                                        ? _getWeeklyData()
                                        : _getMonthlyData(),
                                  ),
                                )
                                .animate(key: ValueKey(_isWeekly))
                                .scaleY(
                                  alignment: Alignment.bottomCenter,
                                  duration: 600.ms,
                                  curve: Curves.easeOutBack,
                                ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Highlight Card
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: primaryBlue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: primaryBlue,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        FontAwesomeIcons.fireFlameCurved,
                        color: cardWhite,
                        size: 24,
                      ),
                    ).animate().scale(delay: 400.ms, curve: Curves.bounceOut),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'On Fire!',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: textDark,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'You stayed under your limit 5 days this week.',
                            style: TextStyle(
                              fontSize: 13,
                              color: textGrey,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  List<BarChartGroupData> _getWeeklyData() {
    return [
      _buildBar(0, 300),
      _buildBar(1, 450),
      _buildBar(2, 200),
      _buildBar(3, 350),
      _buildBar(4, 150),
      _buildBar(5, 400),
      _buildBar(6, 250),
    ];
  }

  List<BarChartGroupData> _getMonthlyData() {
    return [
      _buildBar(0, 350),
      _buildBar(1, 280),
      _buildBar(2, 400),
      _buildBar(3, 320),
    ];
  }

  BarChartGroupData _buildBar(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: primaryBlue,
          width: 20,
          borderRadius: BorderRadius.circular(6),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: 500,
            color: bgLight,
          ),
        ),
      ],
    );
  }
}
