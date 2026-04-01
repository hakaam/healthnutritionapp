import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:healthnutritionapp/widgets/w.dart';

// =============================================================================
// COLORS
// =============================================================================
const Color bgLight = Color(0xFFF2F5FF);
const Color cardWhite = Colors.white;
const Color textDark = Color(0xFF0F172A);
const Color textGrey = Color(0xFF64748B);
const Color borderColor = Color(0x11000000);

const Color heroBg1 = Color(0xFFEEF2FF);
const Color heroBg2 = Color(0xFFE0E7FF);
const Color heroBg3 = Color(0xFFEDE9FE);
const Color heroBorder = Color(0xFFC7D2FE);
const Color heroTitle = Color(0xFF312E81);
const Color heroAccent = Color(0xFF6366F1);
const Color heroAccentBg = Color(0xFFE0E7FF);
const Color heroAccentMid = Color(0xFFA5B4FC);
const Color heroBadgeTxt = Color(0xFF3730A3);

const Color proteinColor = Color(0xFFF97316);
const Color proteinLight = Color(0xFFFB923C);
const Color proteinBg = Color(0xFFFFF7ED);
const Color carbsColor = Color(0xFF0EA5E9);
const Color carbsLight = Color(0xFF38BDF8);
const Color carbsBg = Color(0xFFF0F9FF);
const Color fatColor = Color(0xFFA855F7);
const Color fatLight = Color(0xFFC084FC);
const Color fatBg = Color(0xFFFAF5FF);

const Color colorWater = Color(0xFF0EA5E9);
const Color colorWaterBg = Color(0xFFE0F2FE);
const Color colorSteps = Color(0xFFD97706);
const Color colorStepsBg = Color(0xFFFEF3C7);
const Color colorHeart = Color(0xFFE11D48);
const Color colorHeartBg = Color(0xFFFFE4E6);
const Color colorSleep = Color(0xFF7C3AED);
const Color colorSleepBg = Color(0xFFEDE9FE);
const Color colorGreen = Color(0xFF16A34A);
const Color colorGreenBg = Color(0xFFDCFCE7);

const String _avatarUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// =============================================================================
// SLIDE PAGE ROUTE HELPER
// =============================================================================
PageRoute<T> _slideRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    pageBuilder: (_, a, _) => page,
    transitionsBuilder: (_, a, _, child) => SlideTransition(
      position: Tween(
        begin: const Offset(1, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
      child: child,
    ),
    transitionDuration: const Duration(milliseconds: 350),
  );
}

// =============================================================================
// HOME SCREEN
// =============================================================================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _push(Widget screen) => Navigator.of(context).push(_slideRoute(screen));

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    return Scaffold(
      drawer: const DrawerWidget(),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              _buildHeader(context),
              const SizedBox(height: 10),
              _buildHeroCard(),
              const SizedBox(height: 5),
              _buildSectionHeader(
                'Health Metrics',
                'View All',
                () => _push(const HealthMetricsScreen()),
              ),
              const SizedBox(height: 6),
              _buildBentoGrid(),
              const SizedBox(height: 6
              ),
              _buildSectionHeader(
                "Today's Meals",
                'View All',
                () => _push(const MealsScreen()),
              ),
              const SizedBox(height: 5),
              _buildMeals(),
            ],
          ),
        ),
      ),
    );
  }

  // ── HEADER ──────────────────────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          Builder(
            builder: (ctx) {
              return _Tap(
                onTap: () => Scaffold.of(ctx).openDrawer(),
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: cardWhite,
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(color: borderColor),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.menu_rounded,
                    size: 19,
                    color: textDark,
                  ),
                ),
              );
            },
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TUESDAY, MAR 17',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: textGrey,
                    letterSpacing: 1.0,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Hi, Jacob 👋',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: textDark,
                    letterSpacing: -.5,
                    height: 1.1,
                  ),
                ),
              ],
            ),
          ),
          _Tap(
            onTap: () => _push(const ProfileScreen()),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: heroBorder, width: 2.5),
              ),
              child: const CircleAvatar(
                radius: 21,
                backgroundImage: NetworkImage(_avatarUrl),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── HERO CARD ────────────────────────────────────────────────────────────────
  Widget _buildHeroCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: _Tap(
        onTap: () => _push(const DailySummaryScreen()),
        child: Container(
          padding: const EdgeInsets.fromLTRB(15, 14, 15, 14),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [heroBg1, heroBg2, heroBg3],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              stops: [0.0, 0.55, 1.0],
            ),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(color: heroBorder, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: heroAccent.withValues(alpha: 0.14),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Daily Summary',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: heroTitle,
                      letterSpacing: -.3,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: heroAccentBg,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: heroAccentMid, width: 1),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: heroAccent,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 5),
                            const Text(
                              'On Track',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: heroBadgeTxt,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 13,
                        color: heroAccent.withValues(alpha: 0.6),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  SizedBox(
                    width: 108,
                    height: 108,
                    child: AnimatedBuilder(
                      animation: _anim,
                      builder: (_, _) => Stack(
                        alignment: Alignment.center,
                        children: [
                          CustomPaint(
                            size: const Size(108, 108),
                            painter: _RingPainter(
                              progress: _anim.value * (1214 / 2500),
                              trackColor: heroAccent.withValues(alpha: 0.13),
                              fillColor: heroAccent,
                              strokeWidth: 9,
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                '1214',
                                style: TextStyle(
                                  fontSize: 25,
                                  fontWeight: FontWeight.w800,
                                  color: heroTitle,
                                  letterSpacing: -1,
                                  height: 1,
                                ),
                              ),
                              const SizedBox(height: 2),
                              const Text(
                                'kcal left',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: heroAccent,
                                ),
                              ),
                              const SizedBox(height: 1),
                              Text(
                                'of 2500',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                  color: textGrey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      children: [
                        _buildMacroBar(
                          'Protein',
                          '75 / 150g',
                          0.50,
                          proteinColor,
                          proteinBg,
                          [proteinLight, proteinColor],
                        ),
                        const SizedBox(height: 11),
                        _buildMacroBar(
                          'Carbs',
                          '105 / 250g',
                          0.42,
                          carbsColor,
                          carbsBg,
                          [carbsLight, carbsColor],
                        ),
                        const SizedBox(height: 11),
                        _buildMacroBar(
                          'Fat',
                          '50 / 80g',
                          0.62,
                          fatColor,
                          fatBg,
                          [fatLight, fatColor],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _legendDot('Protein', proteinColor),
                            const SizedBox(width: 12),
                            _legendDot('Carbs', carbsColor),
                            const SizedBox(width: 12),
                            _legendDot('Fat', fatColor),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMacroBar(
    String name,
    String value,
    double progress,
    Color nameColor,
    Color iconBg,
    List<Color> grad,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    color: iconBg,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Center(
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: nameColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: nameColor,
                  ),
                ),
              ],
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: heroTitle,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          height: 7,
          decoration: BoxDecoration(
            color: nameColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(4),
          ),
          child: LayoutBuilder(
            builder: (_, c) {
              return AnimatedBuilder(
                animation: _anim,
                builder: (_, _) => Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: c.maxWidth * progress * _anim.value,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      gradient: LinearGradient(colors: grad),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _legendDot(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: textGrey,
          ),
        ),
      ],
    );
  }

  // ── SECTION HEADER ───────────────────────────────────────────────────────────
  Widget _buildSectionHeader(String title, String action, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: textDark,
              letterSpacing: -.3,
            ),
          ),
          _Tap(
            onTap: onTap,
            child: Text(
              action,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: heroAccent,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── BENTO GRID ───────────────────────────────────────────────────────────────
  Widget _buildBentoGrid() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _Tap(
                  onTap: () => _push(const WaterDetailScreen()),
                  child: _BentoCard(
                    label: 'Water',
                    value: '2.1',
                    unit: 'L',
                    trend: '+0.3L today',
                    icon: Icons.water_drop_rounded,
                    accent: colorWater,
                    bg: colorWaterBg,
                  ),
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: _Tap(
                  onTap: () => _push(const StepsDetailScreen()),
                  child: _BentoCard(
                    label: 'Steps',
                    value: '6.4k',
                    unit: '',
                    trend: '64% of goal',
                    icon: Icons.directions_walk_rounded,
                    accent: colorSteps,
                    bg: colorStepsBg,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Row(
            children: [
              Expanded(
                child: _Tap(
                  onTap: () => _push(const HeartDetailScreen()),
                  child: _BentoCard(
                    label: 'Heart Rate',
                    value: '109',
                    unit: 'bpm',
                    trend: 'Normal range',
                    trendColor: colorGreen,
                    icon: Icons.favorite_rounded,
                    accent: colorHeart,
                    bg: colorHeartBg,
                  ),
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: _Tap(
                  onTap: () => _push(const SleepDetailScreen()),
                  child: _BentoCard(
                    label: 'Sleep',
                    value: '7.5',
                    unit: 'hrs',
                    trend: 'Deep: 2.1h',
                    icon: Icons.nightlight_round,
                    accent: colorSleep,
                    bg: colorSleepBg,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── MEALS ─────────────────────────────────────────────────────────────────────
  Widget _buildMeals() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        children: [
          _Tap(
            onTap: () => _push(
              MealDetailScreen(
                tag: 'Breakfast',
                title: 'Avocado Toast & Eggs',
                time: '8:30 AM',
                kcal: 420,
                protein: 22,
                carbs: 38,
                fat: 18,
                imageUrl:
                'https://images.unsplash.com/photo-1490645935967-10de6ba17061?q=80&w=800',
                tagColor: const Color(0xFFF59E0B),
              ),
            ),
            child: _MealCard(
              tag: 'Breakfast',
              title: 'Avocado Toast & Eggs',
              time: '8:30 AM',
              kcal: '420',
              imageUrl:
                  'https://images.unsplash.com/photo-1541519227354-08fa5d50c44d?q=80&w=800',
            ),
          ),
          const SizedBox(height: 12),
          _Tap(
            onTap: () => _push(
              MealDetailScreen(
                tag: 'Lunch',
                title: 'Grilled Salmon Salad',
                time: '1:15 PM',
                kcal: 550,
                protein: 42,
                carbs: 28,
                fat: 22,
                imageUrl:
                    'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?q=80&w=800',
                tagColor: const Color(0xFF10B981),
              ),
            ),
            child: _MealCard(
              tag: 'Lunch',
              title: 'Grilled Salmon Salad',
              time: '1:15 PM',
              kcal: '550',
              imageUrl:
                  'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?q=80&w=800',
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// ── DAILY SUMMARY SCREEN ──────────────────────────────────────────────────────
// =============================================================================
class DailySummaryScreen extends StatelessWidget {
  const DailySummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _DetailAppBar(title: 'Daily Summary', accent: heroAccent),
              // Calorie ring card
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Calories Today'),
                    const SizedBox(height: 10),
                    Center(
                      child: SizedBox(
                        width: 160,
                        height: 160,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            CustomPaint(
                              size: const Size(160, 160),
                              painter: _RingPainter(
                                progress: 1286 / 2500,
                                trackColor: heroAccent.withValues(alpha: 0.10),
                                fillColor: heroAccent,
                                strokeWidth: 14,
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  '1286',
                                  style: TextStyle(
                                    fontSize: 36,
                                    fontWeight: FontWeight.w800,
                                    color: heroTitle,
                                    letterSpacing: -1.5,
                                  ),
                                ),
                                Text(
                                  'consumed',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: textGrey,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: heroAccentBg,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Text(
                                    '1214 left',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: heroBadgeTxt,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    const _DetailCardTitle('Macronutrients'),
                    const SizedBox(height: 5),
                    _MacroDetailRow('Protein', 75, 150, proteinColor, [
                      proteinLight,
                      proteinColor,
                    ]),
                    const SizedBox(height: 5),
                    _MacroDetailRow('Carbohydrates', 105, 250, carbsColor, [
                      carbsLight,
                      carbsColor,
                    ]),
                    const SizedBox(height: 5),
                    _MacroDetailRow('Fat', 50, 80, fatColor, [
                      fatLight,
                      fatColor,
                    ]),
                  ],
                ),
              ),
              // Goals card
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Today\'s Goals'),
                    const SizedBox(height: 7),
                    _GoalRow(
                      icon: Icons.local_fire_department_rounded,
                      color: const Color(0xFFF97316),
                      bg: const Color(0xFFFFF7ED),
                      label: 'Calorie Goal',
                      value: '2500 kcal',
                      progress: 1286 / 2500,
                    ),
                    const SizedBox(height: 8),
                    _GoalRow(
                      icon: Icons.water_drop_rounded,
                      color: colorWater,
                      bg: colorWaterBg,
                      label: 'Water Goal',
                      value: '3.0 L',
                      progress: 2.1 / 3.0,
                    ),
                    const SizedBox(height: 12),
                    _GoalRow(
                      icon: Icons.directions_walk_rounded,
                      color: colorSteps,
                      bg: colorStepsBg,
                      label: 'Steps Goal',
                      value: '10,000',
                      progress: 6400 / 10000,
                    ),
                  ],
                ),
              ),
              // Weekly summary card
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('This Week'),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: ['M', 'T', 'W', 'T', 'F', 'S', 'S']
                          .asMap()
                          .entries
                          .map((e) {
                            final List<double> heights = [
                              0.7,
                              0.9,
                              0.5,
                              0.8,
                              0.48,
                              0.0,
                              0.0,
                            ];
                            final bool isToday = e.key == 1;
                            return Column(
                              children: [
                                Container(
                                  width: 32,
                                  height: 72,
                                  decoration: BoxDecoration(
                                    color: isToday
                                        ? heroAccent.withValues(alpha: 0.12)
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  alignment: Alignment.bottomCenter,
                                  padding: const EdgeInsets.all(4),
                                  child: Container(
                                    width: 20,
                                    height: 64 * heights[e.key],
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: isToday
                                            ? [heroAccentMid, heroAccent]
                                            : [
                                                heroAccent.withValues(
                                                  alpha: 0.25,
                                                ),
                                                heroAccent.withValues(
                                                  alpha: 0.45,
                                                ),
                                              ],
                                        begin: Alignment.bottomCenter,
                                        end: Alignment.topCenter,
                                      ),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  e.value,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: isToday ? heroAccent : textGrey,
                                  ),
                                ),
                              ],
                            );
                          })
                          .toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// ── HEALTH METRICS SCREEN ─────────────────────────────────────────────────────
// =============================================================================
class HealthMetricsScreen extends StatelessWidget {
  const HealthMetricsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _DetailAppBar(title: 'Health Metrics', accent: colorHeart),
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Overview'),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _MetricStat(
                            'Water',
                            '2.1 L',
                            Icons.water_drop_rounded,
                            colorWater,
                            colorWaterBg,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _MetricStat(
                            'Steps',
                            '6,400',
                            Icons.directions_walk_rounded,
                            colorSteps,
                            colorStepsBg,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _MetricStat(
                            'Heart Rate',
                            '109 bpm',
                            Icons.favorite_rounded,
                            colorHeart,
                            colorHeartBg,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _MetricStat(
                            'Sleep',
                            '7.5 hrs',
                            Icons.nightlight_round,
                            colorSleep,
                            colorSleepBg,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Heart Rate Today'),
                    const SizedBox(height: 16),
                    _HeartRateChart(),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _StatPill(
                            'Resting',
                            '62 bpm',
                            colorGreen,
                            colorGreenBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatPill(
                            'Average',
                            '109 bpm',
                            colorHeart,
                            colorHeartBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatPill(
                            'Peak',
                            '142 bpm',
                            const Color(0xFFDC2626),
                            const Color(0xFFFEE2E2),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Sleep Quality'),
                    const SizedBox(height: 16),
                    _SleepBreakdown(),
                  ],
                ),
              ),
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Weekly Activity'),
                    const SizedBox(height: 16),
                    _WeeklyStepsChart(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// ── MEALS SCREEN ──────────────────────────────────────────────────────────────
// =============================================================================
class MealsScreen extends StatelessWidget {
  const MealsScreen({super.key});

  static const _meals = [
    (
      'Breakfast',
      'Avocado Toast & Eggs',
      '8:30 AM',
      420,
      22,
      38,
      18,
      'https://images.unsplash.com/photo-1541519227354-08fa5d50c44d?q=80&w=800',
      Color(0xFFF59E0B),
    ),
    (
      'Lunch',
      'Grilled Salmon Salad',
      '1:15 PM',
      550,
      42,
      28,
      22,
      'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?q=80&w=800',
      Color(0xFF10B981),
    ),
    (
      'Snack',
      'Greek Yogurt & Berries',
      '3:45 PM',
      180,
      12,
      24,
      5,
      'https://images.unsplash.com/photo-1488477181946-6428a0291777?q=80&w=800',
      Color(0xFF8B5CF6),
    ),
    (
      'Dinner',
      'Chicken Rice Bowl',
      '7:30 PM',
      620,
      48,
      65,
      14,
      'https://images.unsplash.com/photo-1490645935967-10de6ba17061?q=80&w=800',
      Color(0xFF6366F1),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final int totalKcal = _meals.fold(0, (s, m) => s + m.$4);
    return Scaffold(
      backgroundColor: bgLight,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _DetailAppBar(
                title: "Today's Meals",
                accent: const Color(0xFF10B981),
              ),
              _DetailCard(
                child: Row(
                  children: [
                    Expanded(
                      child: _StatPill(
                        'Total',
                        '$totalKcal kcal',
                        heroAccent,
                        heroAccentBg,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _StatPill(
                        'Remaining',
                        '344 kcal',
                        colorGreen,
                        colorGreenBg,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _StatPill(
                        'Meals',
                        '${_meals.length}',
                        colorSteps,
                        colorStepsBg,
                      ),
                    ),
                  ],
                ),
              ),
              ...(_meals.map(
                (m) => Padding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 14),
                  child: _Tap(
                    onTap: () => Navigator.of(context).push(
                      _slideRoute(
                        MealDetailScreen(
                          tag: m.$1,
                          title: m.$2,
                          time: m.$3,
                          kcal: m.$4,
                          protein: m.$5,
                          carbs: m.$6,
                          fat: m.$7,
                          imageUrl: m.$8,
                          tagColor: m.$9,
                        ),
                      ),
                    ),
                    child: _MealCard(
                      tag: m.$1,
                      title: m.$2,
                      time: m.$3,
                      kcal: '${m.$4}',
                      imageUrl: m.$8,
                    ),
                  ),
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// ── MEAL DETAIL SCREEN ────────────────────────────────────────────────────────
// =============================================================================
class MealDetailScreen extends StatelessWidget {
  final String tag, title, time, imageUrl;
  final int kcal, protein, carbs, fat;
  final Color tagColor;

  const MealDetailScreen({
    super.key,
    required this.tag,
    required this.title,
    required this.time,
    required this.kcal,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.imageUrl,
    required this.tagColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // Hero image
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(28),
                      bottomRight: Radius.circular(28),
                    ),
                    child: SizedBox(
                      height: 240,
                      width: double.infinity,
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) =>
                            Container(color: const Color(0xFFE5E7EB)),
                      ),
                    ),
                  ),
                  Container(
                    height: 240,
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(28),
                        bottomRight: Radius.circular(28),
                      ),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.25),
                          Colors.black.withValues(alpha: 0.60),
                        ],
                      ),
                    ),
                  ),
                  Positioned(top: 12, left: 16, child: _BackButton()),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: tagColor.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            tag,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: .4,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          time,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.7),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Nutrition stats
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Nutrition Info'),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _NutritionStat(
                            '$kcal',
                            'kcal',
                            heroAccent,
                            heroAccentBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _NutritionStat(
                            '${protein}g',
                            'Protein',
                            proteinColor,
                            proteinBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _NutritionStat(
                            '${carbs}g',
                            'Carbs',
                            carbsColor,
                            carbsBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _NutritionStat(
                            '${fat}g',
                            'Fat',
                            fatColor,
                            fatBg,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _MacroDetailRow(
                      'Protein',
                      protein.toDouble(),
                      150,
                      proteinColor,
                      [proteinLight, proteinColor],
                    ),
                    const SizedBox(height: 12),
                    _MacroDetailRow(
                      'Carbs',
                      carbs.toDouble(),
                      250,
                      carbsColor,
                      [carbsLight, carbsColor],
                    ),
                    const SizedBox(height: 12),
                    _MacroDetailRow('Fat', fat.toDouble(), 80, fatColor, [
                      fatLight,
                      fatColor,
                    ]),
                  ],
                ),
              ),
              // Ingredients card
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Ingredients'),
                    const SizedBox(height: 14),
                    ..._ingredientsFor(tag).map(
                      (ing) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: tagColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                ing.$1,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: textDark,
                                ),
                              ),
                            ),
                            Text(
                              ing.$2,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: textGrey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  List<(String, String)> _ingredientsFor(String mealTag) {
    if (mealTag == 'Breakfast') {
      return [
        ('Whole grain bread', '2 slices'),
        ('Ripe avocado', '½ medium'),
        ('Eggs', '2 large'),
        ('Cherry tomatoes', '5 pieces'),
        ('Olive oil', '1 tsp'),
        ('Sea salt & pepper', 'to taste'),
      ];
    } else if (mealTag == 'Lunch') {
      return [
        ('Atlantic salmon', '150g'),
        ('Mixed greens', '100g'),
        ('Cherry tomatoes', '8 pieces'),
        ('Cucumber', '½ medium'),
        ('Lemon vinaigrette', '2 tbsp'),
        ('Capers', '1 tbsp'),
      ];
    }
    return [
      ('Main ingredient', '1 serving'),
      ('Secondary ingredient', '50g'),
      ('Seasoning', 'to taste'),
    ];
  }
}

// =============================================================================
// ── WATER DETAIL SCREEN ───────────────────────────────────────────────────────
// =============================================================================
class WaterDetailScreen extends StatelessWidget {
  const WaterDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _DetailAppBar(title: 'Water Intake', accent: colorWater),
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Today\'s Progress'),
                    const SizedBox(height: 11),
                    Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 160,
                            height: 160,
                            child: CustomPaint(
                              painter: _RingPainter(
                                progress: 2.1 / 3.0,
                                trackColor: colorWater.withValues(alpha: 0.10),
                                fillColor: colorWater,
                                strokeWidth: 14,
                              ),
                            ),
                          ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '2.1',
                                style: TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.w800,
                                  color: colorWater,
                                  letterSpacing: -1.5,
                                ),
                              ),
                              Text(
                                'of 3.0 L',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: textGrey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _StatPill(
                            'Consumed',
                            '2.1 L',
                            colorWater,
                            colorWaterBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatPill(
                            'Remaining',
                            '0.9 L',
                            colorSteps,
                            colorStepsBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatPill(
                            'Goal',
                            '3.0 L',
                            colorGreen,
                            colorGreenBg,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Intake Log'),
                    const SizedBox(height: 8),
                    ...[
                      ('8:00 AM', '250 ml', Icons.coffee_rounded),
                      ('10:30 AM', '350 ml', Icons.local_drink_rounded),
                      ('12:00 PM', '400 ml', Icons.water_drop_rounded),
                      ('2:00 PM', '300 ml', Icons.local_drink_rounded),
                      ('4:30 PM', '400 ml', Icons.water_drop_rounded),
                      ('6:00 PM', '400 ml', Icons.local_drink_rounded),
                    ].map(
                      (e) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: colorWaterBg,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(e.$3, color: colorWater, size: 18),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                e.$1,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: textDark,
                                ),
                              ),
                            ),
                            Text(
                              e.$2,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: colorWater,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// ── STEPS DETAIL SCREEN ───────────────────────────────────────────────────────
// =============================================================================
class StepsDetailScreen extends StatelessWidget {
  const StepsDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _DetailAppBar(title: 'Steps', accent: colorSteps),
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Today'),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '6,400',
                          style: TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.w800,
                            color: colorSteps,
                            letterSpacing: -2,
                          ),
                        ),
                      ],
                    ),
                    Center(
                      child: Text(
                        'of 10,000 steps',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: textGrey,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      height: 12,
                      decoration: BoxDecoration(
                        color: colorSteps.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: FractionallySizedBox(
                        widthFactor: 0.64,
                        alignment: Alignment.centerLeft,
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFBBF24), colorSteps],
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: _StatPill(
                            'Distance',
                            '4.8 km',
                            colorSteps,
                            colorStepsBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatPill(
                            'Calories',
                            '312 kcal',
                            colorHeart,
                            colorHeartBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatPill(
                            'Time',
                            '58 min',
                            colorSleep,
                            colorSleepBg,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Hourly Steps'),
                    const SizedBox(height: 16),
                    _HourlyStepsChart(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// ── HEART DETAIL SCREEN ───────────────────────────────────────────────────────
// =============================================================================
class HeartDetailScreen extends StatelessWidget {
  const HeartDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _DetailAppBar(title: 'Heart Rate', accent: colorHeart),
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Current'),
                    const SizedBox(height: 12),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '109',
                          style: TextStyle(
                            fontSize: 60,
                            fontWeight: FontWeight.w800,
                            color: colorHeart,
                            letterSpacing: -2,
                            height: 1,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            'bpm',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: textGrey,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: colorGreenBg,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: colorGreen,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                'Normal',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: colorGreen,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: _StatPill(
                            'Resting',
                            '62 bpm',
                            colorGreen,
                            colorGreenBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatPill(
                            'Average',
                            '109 bpm',
                            colorHeart,
                            colorHeartBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatPill(
                            'Peak',
                            '142 bpm',
                            const Color(0xFFDC2626),
                            const Color(0xFFFEE2E2),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Today\'s Activity'),
                    const SizedBox(height: 16),
                    _HeartRateChart(),
                  ],
                ),
              ),
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Heart Zones'),
                    const SizedBox(height: 14),
                    ...[
                      (
                        'Fat Burn',
                        '94–131 bpm',
                        0.55,
                        colorSteps,
                        colorStepsBg,
                      ),
                      ('Cardio', '131–160 bpm', 0.15, colorHeart, colorHeartBg),
                      (
                        'Peak',
                        '160+ bpm',
                        0.05,
                        const Color(0xFFDC2626),
                        const Color(0xFFFEE2E2),
                      ),
                    ].map(
                      (z) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  z.$1,
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: z.$4,
                                  ),
                                ),
                                Text(
                                  z.$2,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: textGrey,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Container(
                              height: 8,
                              decoration: BoxDecoration(
                                color: z.$4.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: FractionallySizedBox(
                                widthFactor: z.$3,
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: z.$4,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// ── SLEEP DETAIL SCREEN ───────────────────────────────────────────────────────
// =============================================================================
class SleepDetailScreen extends StatelessWidget {
  const SleepDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _DetailAppBar(title: 'Sleep', accent: colorSleep),
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Last Night'),
                    const SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '7.5',
                          style: TextStyle(
                            fontSize: 60,
                            fontWeight: FontWeight.w800,
                            color: colorSleep,
                            letterSpacing: -2,
                            height: 1,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Text(
                            'hours',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: textGrey,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: colorGreenBg,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'Good',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: colorGreen,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '10:45 PM — 6:15 AM',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: textGrey,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: _StatPill(
                            'Deep',
                            '2.1 hrs',
                            colorSleep,
                            colorSleepBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatPill(
                            'REM',
                            '1.8 hrs',
                            colorHeart,
                            colorHeartBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatPill(
                            'Light',
                            '3.6 hrs',
                            colorWater,
                            colorWaterBg,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Sleep Stages'),
                    const SizedBox(height: 16),
                    _SleepBreakdown(),
                  ],
                ),
              ),
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Weekly Sleep'),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: ['M', 'T', 'W', 'T', 'F', 'S', 'S']
                          .asMap()
                          .entries
                          .map((e) {
                            final vals = [7.2, 7.5, 6.8, 8.1, 5.9, 8.5, 0.0];
                            final bool isToday = e.key == 1;
                            return Column(
                              children: [
                                Text(
                                  '${vals[e.key] > 0 ? vals[e.key] : '—'}',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: isToday ? colorSleep : textGrey,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  width: 30,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: isToday
                                        ? colorSleep.withValues(alpha: 0.12)
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  alignment: Alignment.bottomCenter,
                                  padding: const EdgeInsets.all(4),
                                  child: Container(
                                    height: vals[e.key] > 0
                                        ? 50 * (vals[e.key] / 9.0)
                                        : 0,
                                    decoration: BoxDecoration(
                                      color: isToday
                                          ? colorSleep
                                          : colorSleep.withValues(alpha: 0.35),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  e.value,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: isToday ? colorSleep : textGrey,
                                  ),
                                ),
                              ],
                            );
                          })
                          .toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// ── PROFILE SCREEN ────────────────────────────────────────────────────────────
// =============================================================================
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgLight,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 32),
          child: Column(
            children: [
              _DetailAppBar(title: 'Profile', accent: heroAccent),
              // Avatar card
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 0, 18, 16),
                child: Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [heroBg1, heroBg2],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: heroBorder, width: 1.5),
                  ),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: heroBorder, width: 3),
                        ),
                        child: const CircleAvatar(
                          radius: 34,
                          backgroundImage: NetworkImage(_avatarUrl),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Jacob Miller',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: heroTitle,
                                letterSpacing: -.4,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'jacob@example.com',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: textGrey,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: heroAccentBg,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text(
                                'Premium Member',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: heroBadgeTxt,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Stats
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('Body Stats'),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _StatPill(
                            'Age',
                            '28 yrs',
                            heroAccent,
                            heroAccentBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatPill(
                            'Height',
                            '5\'11"',
                            colorWater,
                            colorWaterBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatPill(
                            'Weight',
                            '74 kg',
                            colorSteps,
                            colorStepsBg,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _StatPill(
                            'BMI',
                            '22.8',
                            colorGreen,
                            colorGreenBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatPill(
                            'Body Fat',
                            '14%',
                            colorSleep,
                            colorSleepBg,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _StatPill(
                            'TDEE',
                            '2500 kcal',
                            colorHeart,
                            colorHeartBg,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Goals card
              _DetailCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _DetailCardTitle('My Goals'),
                    const SizedBox(height: 14),
                    ...[
                      (
                        'Daily Calories',
                        '2500 kcal',
                        Icons.local_fire_department_rounded,
                        heroAccent,
                        heroAccentBg,
                      ),
                      (
                        'Daily Water',
                        '3.0 L',
                        Icons.water_drop_rounded,
                        colorWater,
                        colorWaterBg,
                      ),
                      (
                        'Daily Steps',
                        '10,000',
                        Icons.directions_walk_rounded,
                        colorSteps,
                        colorStepsBg,
                      ),
                      (
                        'Sleep',
                        '8.0 hrs',
                        Icons.nightlight_round,
                        colorSleep,
                        colorSleepBg,
                      ),
                      (
                        'Protein',
                        '150g / day',
                        Icons.fitness_center_rounded,
                        proteinColor,
                        proteinBg,
                      ),
                    ].map(
                      (g) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: g.$5,
                                borderRadius: BorderRadius.circular(11),
                              ),
                              child: Icon(g.$3, color: g.$4, size: 17),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                g.$1,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: textDark,
                                ),
                              ),
                            ),
                            Text(
                              g.$2,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: g.$4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// ── SHARED WIDGETS ────────────────────────────────────────────────────────────
// =============================================================================

class _DetailAppBar extends StatelessWidget {
  final String title;
  final Color accent;
  const _DetailAppBar({required this.title, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
      child: Row(
        children: [
          _BackButton(),
          const SizedBox(width: 14),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: textDark,
              letterSpacing: -.4,
            ),
          ),
          const Spacer(),
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
          ),
        ],
      ),
    );
  }
}

class _BackButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _Tap(
      onTap: () => Navigator.of(context).pop(),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: cardWhite,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: const Icon(
          Icons.arrow_back_ios_new_rounded,
          size: 16,
          color: textDark,
        ),
      ),
    );
  }
}

class _DetailCard extends StatelessWidget {
  final Widget child;
  const _DetailCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 0, 10, 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _DetailCardTitle extends StatelessWidget {
  final String text;
  const _DetailCardTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w800,
        color: textDark,
        letterSpacing: -.3,
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final String label, value;
  final Color accent, bg;
  const _StatPill(this.label, this.value, this.accent, this.bg);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: accent.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: accent,
            ),
          ),
        ],
      ),
    );
  }
}

class _MacroDetailRow extends StatelessWidget {
  final String name;
  final double current, target;
  final Color color;
  final List<Color> grad;
  const _MacroDetailRow(
    this.name,
    this.current,
    this.target,
    this.color,
    this.grad,
  );

  @override
  Widget build(BuildContext context) {
    final pct = (current / target).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              name,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
            Text(
              '${current.toInt()}g / ${target.toInt()}g',
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: textGrey,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          height: 8,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(4),
          ),
          child: FractionallySizedBox(
            widthFactor: pct,
            alignment: Alignment.centerLeft,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: grad),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _MetricStat extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final Color accent, bg;
  const _MetricStat(this.label, this.value, this.icon, this.accent, this.bg);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: accent, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: accent.withValues(alpha: 0.8),
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: accent,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NutritionStat extends StatelessWidget {
  final String value, label;
  final Color accent, bg;
  const _NutritionStat(this.value, this.label, this.accent, this.bg);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: accent,
              letterSpacing: -.3,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: accent.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}

class _GoalRow extends StatelessWidget {
  final IconData icon;
  final Color color, bg;
  final String label, value;
  final double progress;
  const _GoalRow({
    required this.icon,
    required this.color,
    required this.bg,
    required this.label,
    required this.value,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 17),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        label,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: textDark,
                        ),
                      ),
                      Text(
                        value,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Container(
                    height: 6,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: FractionallySizedBox(
                      widthFactor: progress.clamp(0.0, 1.0),
                      alignment: Alignment.centerLeft,
                      child: Container(
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ── Chart Widgets ──────────────────────────────────────────────────────────────

class _HeartRateChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const data = [72, 68, 95, 110, 125, 109, 88, 75, 82, 109, 95, 78];
    final max = data.reduce(math.max).toDouble();
    return SizedBox(
      height: 80,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: data.asMap().entries.map((e) {
          final h = (e.value / max) * 72;
          final isHigh = e.value > 100;
          return Container(
            width: 18,
            height: h,
            decoration: BoxDecoration(
              color: isHigh
                  ? colorHeart.withValues(alpha: 0.8)
                  : colorHeart.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(6),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _WeeklyStepsChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const data = [8200, 6400, 9100, 7500, 5600, 11000, 0];
    final labels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final max = data.reduce(math.max).toDouble();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: data.asMap().entries.map((e) {
        final isToday = e.key == 1;
        return Column(
          children: [
            Container(
              width: 32,
              height: 80,
              alignment: Alignment.bottomCenter,
              child: Container(
                width: 22,
                height: e.value > 0 ? (e.value / max) * 72 : 0,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: isToday
                        ? [colorSteps.withValues(alpha: 0.7), colorSteps]
                        : [
                            colorSteps.withValues(alpha: 0.2),
                            colorSteps.withValues(alpha: 0.4),
                          ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              labels[e.key],
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: isToday ? colorSteps : textGrey,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}

class _HourlyStepsChart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const data = [200, 450, 380, 120, 600, 850, 700, 920, 600, 300, 180, 100];
    const labels = [
      '6',
      '7',
      '8',
      '9',
      '10',
      '11',
      '12',
      '1',
      '2',
      '3',
      '4',
      '5',
    ];
    final max = data.reduce(math.max).toDouble();
    return SizedBox(
      height: 80,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: data.asMap().entries.map((e) {
          final h = (e.value / max) * 70;
          return SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  width: 20,
                  height: h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [colorSteps.withValues(alpha: 0.5), colorSteps],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  labels[e.key],
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w600,
                    color: textGrey,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _SleepBreakdown extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const stages = [
      ('Deep Sleep', 2.1, colorSleep, 7.5),
      ('REM Sleep', 1.8, colorHeart, 7.5),
      ('Light Sleep', 3.6, colorWater, 7.5),
    ];
    return Column(
      children: [
        ...stages.map(
          (s) => Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      s.$1,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: s.$3,
                      ),
                    ),
                    Text(
                      '${s.$2} hrs',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: textDark,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Container(
                  height: 10,
                  decoration: BoxDecoration(
                    color: s.$3.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: FractionallySizedBox(
                    widthFactor: s.$2 / s.$4,
                    alignment: Alignment.centerLeft,
                    child: Container(
                      decoration: BoxDecoration(
                        color: s.$3,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// =============================================================================
// ── REUSABLE CARD WIDGETS ─────────────────────────────────────────────────────
// =============================================================================

class _BentoCard extends StatelessWidget {
  final String label, value, unit, trend;
  final IconData icon;
  final Color accent, bg;
  final Color? trendColor;

  const _BentoCard({
    required this.label,
    required this.value,
    required this.unit,
    required this.trend,
    required this.icon,
    required this.accent,
    required this.bg,
    this.trendColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: cardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: textGrey,
                ),
              ),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, color: accent, size: 17),
              ),
            ],
          ),
          const SizedBox(height: 1),

          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w800,
                  color: accent,
                  letterSpacing: -1,
                  height: 1,
                ),
              ),
              if (unit.isNotEmpty) ...[
                const SizedBox(width: 3),
                Text(
                  unit,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: textGrey,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 7),
          Row(
            children: [
              Container(
                width: 5,
                height: 5,
                decoration: BoxDecoration(
                  color: trendColor ?? accent,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  trend,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: textGrey,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MealCard extends StatelessWidget {
  final String tag, title, time, kcal, imageUrl;
  const _MealCard({
    required this.tag,
    required this.title,
    required this.time,
    required this.kcal,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        height: 128,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) =>
                  Container(color: const Color(0xFFE5E7EB)),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Colors.black.withValues(alpha: 0.82),
                    Colors.black.withValues(alpha: 0.06),
                  ],
                  stops: const [0.0, 0.65],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.17),
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.28),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      tag,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: .4,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -.3,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    time,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.65),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 16,
              top: 0,
              bottom: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.25),
                      width: 1,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        kcal,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          height: 1,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'kcal',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.7),
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================================================
// ── RING PAINTER ──────────────────────────────────────────────────────────────
// =============================================================================
class _RingPainter extends CustomPainter {
  final double progress, strokeWidth;
  final Color trackColor, fillColor;

  const _RingPainter({
    required this.progress,
    required this.trackColor,
    required this.fillColor,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = (size.width - strokeWidth) / 2;
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..color = trackColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );
    canvas.drawArc(
      Rect.fromCircle(center: c, radius: r),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.progress != progress;
}

// =============================================================================
// ── TAP WRAPPER ───────────────────────────────────────────────────────────────
// =============================================================================
class _Tap extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;
  const _Tap({required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    behavior: HitTestBehavior.opaque,
    child: child,
  );
}
