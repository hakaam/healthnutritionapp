import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Constants & Light Theme Colors ---

const Color textDark = Color(0xFF2E2C2A);
const Color textGrey = Color(0xFF8C8A88);
const Color cardBg = Colors.white;

const Color accentOrange = Color(0xFFF27A41);
const Color accentOrangeLight = Color(0xFFF9E7DF);

// Macro Colors
const Color colorFat = Color(0xFF7AA2F9);
const Color colorProtein = Color(0xFFFBC23B);
const Color colorCarbs = Color(0xFF90D163);

// Score Colors
const Color colorHealth = Color(0xFFF28B9F);
const Color colorEnergy = Color(0xFFF9B040);
const Color colorMood = Color(0xFFA585F9);
const Color colorBrain = Color(0xFF6E91F9);
const Color colorSkin = Color(0xFFF47B78);
const Color colorSleep = Color(0xFF6A8AF7);

const String drinkImageUrl =
    'https://plus.unsplash.com/premium_photo-1687975124401-a8722ec2069a?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';
const String profileImageUrl =
    'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums ---
enum MacroType { fat, protein, carbs }
enum ScoreType { health, energy, mood, brain, skin, sleep }
enum DetailTab { nutrition, benefits }
enum LogCategory { all, drinks, snacks, meals }
enum AnalyticsTab { macros, scores }

// ============================================================================
// SCREEN 1: SCANNING SCREEN
// ============================================================================

class ScanningScreen extends StatefulWidget {
  const ScanningScreen({super.key});

  @override
  State<ScanningScreen> createState() => _ScanningScreenState();
}

class _ScanningScreenState extends State<ScanningScreen> {
  bool _isScanning = false;

  void _startScan() {
    setState(() => _isScanning = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() => _isScanning = false);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DetailsScreen()),
        );
      }
    });
  }

  void _goToProfile() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const UserProfileScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ).animate().fadeIn(duration: 400.ms).scale(),
        title: const Text(
          'Smart Scanner',
          style: TextStyle(
              color: textDark, fontSize: 22, fontWeight: FontWeight.w600),
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.1),
        actions: [
          GestureDetector(
            onTap: _goToProfile,
            child: const Padding(
              padding: EdgeInsets.only(right: 14.0),
              child: CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(profileImageUrl),
              ),
            ),
          ).animate().fadeIn(duration: 400.ms).scale(),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              const SizedBox(height: 16),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(12.0),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      )
                    ],
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: Image.network(drinkImageUrl, fit: BoxFit.cover),
                      ).animate().fadeIn(duration: 800.ms).scale(
                          begin: const Offset(0.95, 0.95)),
                      if (_isScanning)
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: const Center(
                            child: CircularProgressIndicator(
                                color: accentOrange),
                          ),
                        ).animate().fadeIn(),
                      Positioned(
                        top: 40,
                        right: 40,
                        child: Icon(Icons.auto_awesome,
                            color: accentOrange.withValues(alpha: 0.8),
                            size: 24)
                            .animate(
                            onPlay: (controller) =>
                                controller.repeat(reverse: true))
                            .scale(
                            begin: const Offset(0.8, 0.8),
                            end: const Offset(1.2, 1.2),
                            duration: 1000.ms),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        height: 120,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(24),
                              bottomRight: Radius.circular(24),
                            ),
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.6),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 24,
                        left: 24,
                        child: const Text(
                          'Align item in frame',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500),
                        ).animate().fadeIn(delay: 500.ms),
                      )
                    ],
                  ),
                ).animate().slideY(
                    begin: 0.1, duration: 600.ms, curve: Curves.easeOutCubic),
              ),
              const SizedBox(height: 32),
              GestureDetector(
                onTap: _isScanning ? null : _startScan,
                child: SizedBox(
                  width: 100,
                  height: 100,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          color: accentOrange.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                      )
                          .animate(
                          onPlay: (controller) =>
                              controller.repeat(reverse: true))
                          .scale(
                          begin: const Offset(0.8, 0.8),
                          end: const Offset(1.1, 1.1),
                          duration: 1200.ms),
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          color: cardBg,
                          shape: BoxShape.circle,
                          border: Border.all(color: accentOrange, width: 4),
                          boxShadow: [
                            BoxShadow(
                              color: accentOrange.withValues(alpha: 0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            )
                          ],
                        ),
                        child: Center(
                          child: Icon(
                              _isScanning ? Icons.hourglass_empty : Icons.camera_alt,
                              color: accentOrange,
                              size: 32),
                        ),
                      ).animate().scale(
                          delay: 600.ms, curve: Curves.easeOutBack),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 2: DETAILS SCREEN
// ============================================================================

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  DetailTab _activeTab = DetailTab.nutrition;
  bool _isFavorite = false;

  void _toggleFavorite() {
    setState(() => _isFavorite = !_isFavorite);
  }

  void _logItem() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const NutritionLogScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(duration: 400.ms).scale(),
        title: const Text(
          'Analysis Results',
          style: TextStyle(
              color: textDark, fontSize: 20, fontWeight: FontWeight.w600),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
        actions: [
          IconButton(
            icon: Icon(
                _isFavorite ? Icons.favorite : Icons.favorite_border,
                color: _isFavorite ? accentOrange : textDark),
            onPressed: _toggleFavorite,
          ).animate().fadeIn(duration: 400.ms).scale(),
        ],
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
                      const SizedBox(height: 16),
                      Center(
                        child: Container(
                          height: 160,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 15,
                                offset: const Offset(0, 8),
                              )
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.network(drinkImageUrl,
                                fit: BoxFit.cover),
                          ),
                        ).animate().fadeIn(duration: 600.ms).slideY(
                            begin: -0.1).scale(begin: const Offset(0.9, 0.9)),
                      ),
                      const SizedBox(height: 12),

                      // Tabs
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(12.0),
                        decoration: BoxDecoration(
                          color: cardBg,
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            )
                          ],
                        ),
                        child: Row(
                          children: DetailTab.values.map((tab) {
                            final isSelected = _activeTab == tab;
                            return Expanded(
                              child: GestureDetector(
                                onTap: () => setState(() => _activeTab = tab),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 10),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? accentOrange
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Center(
                                    child: Text(
                                      tab.name.toUpperCase(),
                                      style: TextStyle(
                                        color: isSelected
                                            ? cardBg
                                            : textGrey,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ).animate().fadeIn(delay: 200.ms),

                      const SizedBox(height: 8),

                      // Tab Content
                      if (_activeTab == DetailTab.nutrition)
                        _buildNutritionContent()
                      else
                        _buildBenefitsContent(),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Action Button
              GestureDetector(
                onTap: _logItem,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  decoration: BoxDecoration(
                    color: accentOrange,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: accentOrange.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      )
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      'Log Item to Journal',
                      style: TextStyle(
                          color: cardBg,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ).animate().scale(delay: 300.ms),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNutritionContent() {
    return Column(
      key: const ValueKey('nutrition'),
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 7.0),
          padding: const EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: accentOrangeLight.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Text('🍹', style: TextStyle(fontSize: 28)),
                  ).animate().scale(delay: 100.ms, curve: Curves.easeOutBack),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Watermelon Juice',
                          style: TextStyle(
                              color: textDark,
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ).animate().fadeIn(delay: 200.ms).slideX(),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            const Text('Calories: ',
                                style: TextStyle(
                                    color: textGrey, fontSize: 14))
                                .animate()
                                .fadeIn(delay: 250.ms),
                            const Text('75 kcal',
                                style: TextStyle(
                                    color: accentOrange,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold))
                                .animate()
                                .fadeIn(delay: 300.ms),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Divider(
                  color: textGrey.withValues(alpha: 0.15),
                  height: 1,
                  thickness: 1),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildMacroItem(
                      MacroType.fat, 'Fat', '0.4g', colorFat, 0.1, 400),
                  _buildMacroItem(MacroType.protein, 'Protein', '1.5g',
                      colorProtein, 0.3, 500),
                  _buildMacroItem(MacroType.carbs, 'Carbs', '18.9g',
                      colorCarbs, 0.8, 600),
                ],
              ),
            ],
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1),
        const SizedBox(height: 8),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 7.0),
          padding: const EdgeInsets.all(10.0),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Impact Scores',
                style: TextStyle(
                    color: textDark,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ).animate().fadeIn(delay: 700.ms),
              const SizedBox(height: 5),
              Row(
                children: [
                  _buildScoreItem(ScoreType.health, 'Health', 8.5,
                      colorHealth, FontAwesomeIcons.solidHeart, 800),
                  _buildScoreItem(ScoreType.energy, 'Energy', 9.0,
                      colorEnergy, Icons.bolt, 850),
                  _buildScoreItem(ScoreType.mood, 'Mood', 7.5, colorMood,
                      Icons.sentiment_satisfied_alt, 900),
                ],
              ),
              const SizedBox(height: 5),
              Row(
                children: [
                  _buildScoreItem(ScoreType.brain, 'Brain', 6.0, colorBrain,
                      FontAwesomeIcons.brain, 950),
                  _buildScoreItem(ScoreType.skin, 'Skin', 9.5, colorSkin,
                      Icons.auto_awesome, 1000),
                  _buildScoreItem(ScoreType.sleep, 'Sleep', 5.0, colorSleep,
                      FontAwesomeIcons.moon, 1050),
                ],
              ),
            ],
          ),
        ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.1),
      ],
    );
  }

  Widget _buildBenefitsContent() {
    return Column(
      key: const ValueKey('benefits'),
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 7.0),
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.water_drop, color: colorFat, size: 28)
                  .animate()
                  .scale(delay: 100.ms),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Hydration Boost',
                        style: TextStyle(
                            color: textDark,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text(
                        'Watermelon is 92% water, making it a perfect choice for staying hydrated during hot weather.',
                        style:
                        TextStyle(color: textGrey, fontSize: 14, height: 1.5)),
                  ],
                ),
              ),
            ],
          ),
        ).animate().fadeIn(duration: 400.ms).slideX(begin: 0.1),
        const SizedBox(height: 16),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 7.0),
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.wb_sunny, color: colorProtein, size: 28)
                  .animate()
                  .scale(delay: 200.ms),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Vitamin Rich',
                        style: TextStyle(
                            color: textDark,
                            fontSize: 18,
                            fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text(
                        'Packed with Vitamin C and Vitamin A which promote healthy skin and immune function.',
                        style:
                        TextStyle(color: textGrey, fontSize: 14, height: 1.5)),
                  ],
                ),
              ),
            ],
          ),
        ).animate().fadeIn(delay: 200.ms).slideX(begin: 0.1),
      ],
    );
  }

  Widget _buildMacroItem(MacroType type, String title, String value,
      Color color, double progress, int delay) {
    IconData iconData;
    switch (type) {
      case MacroType.fat:
        iconData = Icons.blur_on;
        break;
      case MacroType.protein:
        iconData = Icons.fitness_center;
        break;
      case MacroType.carbs:
        iconData = Icons.eco;
        break;
    }
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(iconData, color: color, size: 16)
                  .animate()
                  .scale(delay: delay.ms),
              const SizedBox(width: 6),
              Text(title,
                  style: const TextStyle(
                      color: textDark,
                      fontSize: 14,
                      fontWeight: FontWeight.w600))
                  .animate()
                  .fadeIn(delay: (delay + 50).ms),
            ],
          ),
          const SizedBox(height: 10),
          Stack(
            children: [
              Container(
                height: 6,
                width: double.infinity,
                decoration: BoxDecoration(
                    color: textGrey.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(3)),
              ),
              FractionallySizedBox(
                widthFactor: progress,
                child: Container(
                  height: 6,
                  decoration: BoxDecoration(
                      color: color, borderRadius: BorderRadius.circular(3)),
                ),
              ).animate().scaleX(
                  alignment: Alignment.centerLeft,
                  delay: (delay + 100).ms,
                  duration: 600.ms,
                  curve: Curves.easeOut),
            ],
          ),
          const SizedBox(height: 10),
          Text(value,
              style: const TextStyle(
                  color: textDark,
                  fontSize: 14,
                  fontWeight: FontWeight.w500))
              .animate()
              .fadeIn(delay: (delay + 150).ms),
        ],
      ),
    );
  }

  Widget _buildScoreItem(ScoreType type, String title, double score,
      Color color, IconData icon, int delay) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4.0),
        padding: const EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: textGrey.withValues(alpha: 0.1), width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 14)
                    .animate()
                    .scale(delay: delay.ms),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(title,
                      style: const TextStyle(
                          color: textDark,
                          fontSize: 12,
                          fontWeight: FontWeight.w600),
                      overflow: TextOverflow.ellipsis)
                      .animate()
                      .fadeIn(delay: (delay + 50).ms),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Stack(
              children: [
                Container(
                  height: 4,
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: textGrey.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(2)),
                ),
                FractionallySizedBox(
                  widthFactor: score / 10.0,
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                        color: color, borderRadius: BorderRadius.circular(2)),
                  ),
                ).animate().scaleX(
                    alignment: Alignment.centerLeft,
                    delay: (delay + 100).ms,
                    duration: 600.ms,
                    curve: Curves.easeOut),
              ],
            ),
            const SizedBox(height: 8),
            Text('${score.toStringAsFixed(1)} / 10',
                style: const TextStyle(color: textGrey, fontSize: 11))
                .animate()
                .fadeIn(delay: (delay + 150).ms),
          ],
        ),
      ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.1),
    );
  }
}

// ============================================================================
// SCREEN 3: NUTRITION LOG SCREEN
// ============================================================================

class NutritionLogScreen extends StatefulWidget {
  const NutritionLogScreen({super.key});

  @override
  State<NutritionLogScreen> createState() => _NutritionLogScreenState();
}

class _NutritionLogScreenState extends State<NutritionLogScreen> {
  LogCategory _selectedCategory = LogCategory.all;

  final List<Map<String, dynamic>> _logItems = [
    {
      'name': 'Watermelon Juice',
      'category': LogCategory.drinks,
      'kcal': 75,
      'time': '10:30 AM',
      'icon': Icons.local_drink
    },
    {
      'name': 'Avocado Toast',
      'category': LogCategory.snacks,
      'kcal': 250,
      'time': '1:15 PM',
      'icon': Icons.bakery_dining
    },
    {
      'name': 'Grilled Salmon',
      'category': LogCategory.meals,
      'kcal': 450,
      'time': '7:00 PM',
      'icon': Icons.set_meal
    },
    {
      'name': 'Matcha Latte',
      'category': LogCategory.drinks,
      'kcal': 120,
      'time': '9:00 AM',
      'icon': Icons.coffee
    },
  ];

  List<Map<String, dynamic>> get _filteredItems {
    if (_selectedCategory == LogCategory.all) return _logItems;
    return _logItems.where((item) => item['category'] == _selectedCategory).toList();
  }

  void _goToAnalytics() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const WeeklyAnalyticsScreen()),
    );
  }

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
          'Daily Journal',
          style: TextStyle(
              color: textDark, fontSize: 20, fontWeight: FontWeight.w600),
        ).animate().fadeIn(duration: 400.ms),
        actions: [
          IconButton(
            icon: const Icon(Icons.analytics, color: textDark),
            onPressed: _goToAnalytics,
          ).animate().fadeIn(duration: 400.ms),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: LogCategory.values.map((cat) {
                    final isSelected = _selectedCategory == cat;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedCategory = cat),
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20.0, vertical: 12.0),
                        decoration: BoxDecoration(
                          color: isSelected ? textDark : cardBg,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                              color: isSelected ? textDark : textGrey.withValues(alpha: 0.2)),
                          boxShadow: isSelected
                              ? [
                            BoxShadow(
                                color: textDark.withValues(alpha: 0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 4))
                          ]
                              : [],
                        ),
                        child: Text(
                          cat.name.toUpperCase(),
                          style: TextStyle(
                              color: isSelected ? cardBg : textGrey,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    );
                  }).toList(),
                ).animate().fadeIn(duration: 400.ms).slideX(begin: 0.1),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.separated(
                  itemCount: _filteredItems.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final item = _filteredItems[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 7.0),
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: cardBg,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: accentOrangeLight.withValues(alpha: 0.5),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(item['icon'] as IconData,
                                color: accentOrange, size: 24),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['name'] as String,
                                  style: const TextStyle(
                                      color: textDark,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item['time'] as String,
                                  style: const TextStyle(
                                      color: textGrey, fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '${item['kcal']} kcal',
                            style: const TextStyle(
                                color: textDark,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ).animate().fadeIn(delay: (index * 100).ms).slideY(
                        begin: 0.1);
                  },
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
// SCREEN 4: WEEKLY ANALYTICS SCREEN
// ============================================================================

class WeeklyAnalyticsScreen extends StatefulWidget {
  const WeeklyAnalyticsScreen({super.key});

  @override
  State<WeeklyAnalyticsScreen> createState() => _WeeklyAnalyticsScreenState();
}

class _WeeklyAnalyticsScreenState extends State<WeeklyAnalyticsScreen> {
  AnalyticsTab _activeTab = AnalyticsTab.macros;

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
          'Analytics',
          style: TextStyle(
              color: textDark, fontSize: 20, fontWeight: FontWeight.w600),
        ).animate().fadeIn(duration: 400.ms),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    )
                  ],
                ),
                child: Row(
                  children: AnalyticsTab.values.map((tab) {
                    final isSelected = _activeTab == tab;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _activeTab = tab),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? textDark
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                            child: Text(
                              tab.name.toUpperCase(),
                              style: TextStyle(
                                color: isSelected ? cardBg : textGrey,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ).animate().fadeIn(duration: 400.ms),
              const SizedBox(height: 24),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(32),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _activeTab == AnalyticsTab.macros
                            ? 'Weekly Macros'
                            : 'Health Score Trends',
                        style: const TextStyle(
                            color: textDark,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ).animate().fadeIn(),
                      const SizedBox(height: 24),
                      Expanded(
                        child: _activeTab == AnalyticsTab.macros
                            ? _buildMacrosChart()
                            : _buildScoresChart(),
                      ),
                    ],
                  ),
                ).animate().scale(
                    duration: 500.ms, curve: Curves.easeOutBack),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMacrosChart() {
    return BarChart(
      BarChartData(
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
                if (value >= 0 && value < days.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(days[value.toInt()],
                        style: const TextStyle(
                            color: textGrey, fontWeight: FontWeight.w600)),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ),
        barGroups: [
          _makeBarGroup(0, 40, 60, 80),
          _makeBarGroup(1, 50, 70, 90),
          _makeBarGroup(2, 30, 50, 60),
          _makeBarGroup(3, 45, 65, 85),
          _makeBarGroup(4, 60, 80, 100),
          _makeBarGroup(5, 55, 75, 95),
          _makeBarGroup(6, 40, 60, 80),
        ],
      ),
    );
  }

  BarChartGroupData _makeBarGroup(
      int x, double y1, double y2, double y3) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
            toY: y1,
            color: colorFat,
            width: 8,
            borderRadius: BorderRadius.circular(4)),
        BarChartRodData(
            toY: y2,
            color: colorProtein,
            width: 8,
            borderRadius: BorderRadius.circular(4)),
        BarChartRodData(
            toY: y3,
            color: colorCarbs,
            width: 8,
            borderRadius: BorderRadius.circular(4)),
      ],
    );
  }

  Widget _buildScoresChart() {
    return LineChart(
      LineChartData(
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: const [
              FlSpot(0, 6),
              FlSpot(1, 7),
              FlSpot(2, 8),
              FlSpot(3, 7.5),
              FlSpot(4, 9),
              FlSpot(5, 8.5),
              FlSpot(6, 9.5),
            ],
            isCurved: true,
            color: accentOrange,
            barWidth: 4,
            isStrokeCapRound: true,
            belowBarData: BarAreaData(
              show: true,
              color: accentOrange.withValues(alpha: 0.2),
            ),
            dotData: FlDotData(show: true),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// SCREEN 5: USER PROFILE SCREEN
// ============================================================================

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  bool _goalsExpanded = true;
  bool _badgesExpanded = false;

  void _toggleGoals() => setState(() => _goalsExpanded = !_goalsExpanded);
  void _toggleBadges() => setState(() => _badgesExpanded = !_badgesExpanded);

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
          'Profile',
          style: TextStyle(
              color: textDark, fontSize: 20, fontWeight: FontWeight.w600),
        ).animate().fadeIn(duration: 400.ms),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: accentOrange, width: 3),
                    ),
                    child: const CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage(profileImageUrl),
                    ),
                  ).animate().scale(duration: 500.ms, curve: Curves.easeOutBack),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Alex Johnson',
                  style: TextStyle(
                      color: textDark, fontSize: 24, fontWeight: FontWeight.bold),
                ).animate().fadeIn(delay: 200.ms),
                const SizedBox(height: 8),
                const Text(
                  'Nutrition Enthusiast',
                  style: TextStyle(color: textGrey, fontSize: 16),
                ).animate().fadeIn(delay: 300.ms),
                const SizedBox(height: 24),
                Row(
                  children: [
                    _buildStatCard('Scanned', '142', Icons.qr_code_scanner, 400),
                    _buildStatCard('Avg Score', '8.4', Icons.auto_awesome, 500),
                  ],
                ),
                const SizedBox(height: 24),

                // Expandable Goals
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: _toggleGoals,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Weekly Goals',
                              style: TextStyle(
                                  color: textDark,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                            Icon(
                                _goalsExpanded
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                                color: textDark),
                          ],
                        ),
                      ),
                      if (_goalsExpanded) ...[
                        const SizedBox(height: 16),
                        _buildGoalItem('Hydration', 0.8, colorFat),
                        const SizedBox(height: 12),
                        _buildGoalItem('Protein Intake', 0.6, colorProtein),
                        const SizedBox(height: 12),
                        _buildGoalItem('Balanced Meals', 0.9, colorCarbs),
                      ]
                    ],
                  ),
                ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.1),
                const SizedBox(height: 16),

                // Expandable Badges
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: Column(
                    children: [
                      GestureDetector(
                        onTap: _toggleBadges,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Achievements',
                              style: TextStyle(
                                  color: textDark,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                            Icon(
                                _badgesExpanded
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                                color: textDark),
                          ],
                        ),
                      ),
                      if (_badgesExpanded) ...[
                        const SizedBox(height: 16),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildBadgeIcon(Icons.local_fire_department, colorHealth, '7-Day'),
                            _buildBadgeIcon(Icons.emoji_events, colorProtein, 'Top 10%'),
                            _buildBadgeIcon(Icons.spa, colorCarbs, 'Zen'),
                          ],
                        )
                      ]
                    ],
                  ),
                ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.1),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, int delay) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: accentOrange, size: 28),
            const SizedBox(height: 12),
            Text(value,
                style: const TextStyle(
                    color: textDark,
                    fontSize: 24,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(title,
                style: const TextStyle(color: textGrey, fontSize: 14)),
          ],
        ),
      ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.1),
    );
  }

  Widget _buildGoalItem(String title, double progress, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title,
                style: const TextStyle(
                    color: textDark, fontWeight: FontWeight.w600)),
            Text('${(progress * 100).toInt()}%',
                style: const TextStyle(
                    color: textGrey, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: 8),
        Stack(
          children: [
            Container(
              height: 8,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: textGrey.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4)),
            ),
            FractionallySizedBox(
              widthFactor: progress,
              child: Container(
                height: 8,
                decoration: BoxDecoration(
                    color: color, borderRadius: BorderRadius.circular(4)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBadgeIcon(IconData icon, Color color, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 32),
        ),
        const SizedBox(height: 8),
        Text(label,
            style: const TextStyle(
                color: textDark, fontSize: 14, fontWeight: FontWeight.w600)),
      ],
    );
  }
}