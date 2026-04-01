import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fl_chart/fl_chart.dart';

// --- Constants & Colors ---

const Color textDark = Color(0xFF1C1C1E);
const Color textGrey = Color(0xFF8A8A8E);
const Color bgMint = Color(0xFFE4EFE3);
const Color cardWhite = Colors.white;
const Color buttonBlack = Color(0xFF1C1C1C);
const Color tagGreen = Color(0xFFE8F2E2);
const Color tagPink = Color(0xFFFDE8F1);
const Color tagBlue = Color(0xFFE3F3FA);
const Color primaryAccent = Color(0xFF4A8B5B);

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';
const String fallbackImageUrl =
    'https://images.unsplash.com/photo-1555507036-ab1e4006aaeb?q=80&w=400&auto=format&fit=crop';

// --- Enums ---

enum RecipeCategory { all, breakfast, lunch, dinner, snack }

enum ChartType { calories, macros }

// ============================================================================
// SCREEN 1: RECIPE LIST SCREEN
// ============================================================================

class RecipeListttttScreen extends StatefulWidget {
  const RecipeListttttScreen({super.key});

  @override
  State<RecipeListttttScreen> createState() => _RecipeListttttScreenState();
}

class _RecipeListttttScreenState extends State<RecipeListttttScreen> {
  RecipeCategory _selectedCategory = RecipeCategory.all;
  final String _searchQuery = '';

  final List<Map<String, dynamic>> _allRecipes = [
    {
      'id': 3,
      'title': 'Grilled Chicken Salad',
      'cal': 450,
      'time': '15 min',
      'cat': RecipeCategory.lunch,
      'img':
          'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?q=80&w=400&auto=format&fit=crop',
      'fav': false,
      'desc': 'Mixed greens with vinaigrette',
    },
    {
      'id': 4,
      'title': 'Avocado Toast',
      'cal': 250,
      'time': '5 min',
      'cat': RecipeCategory.breakfast,
      'img':
          'https://images.unsplash.com/photo-1607037824335-603131b17d5f?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'fav': true,
      'desc': 'Sourdough with chili flakes',
    },
    {
      'id': 1,
      'title': 'Healthy Ice Cream',
      'cal': 280,
      'time': '24 min',
      'cat': RecipeCategory.snack,
      'img':
          'https://images.unsplash.com/photo-1717336770305-b9529cbda16e?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'fav': false,
      'desc': 'Yogurt with mixed berries',
    },
    {
      'id': 2,
      'title': 'Oatmeal Bowl',
      'cal': 320,
      'time': '10 min',
      'cat': RecipeCategory.breakfast,
      'img':
          'https://plus.unsplash.com/premium_photo-1677619680812-7863678a607d?q=80&w=1470&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
      'fav': true,
      'desc': 'Oats, bananas, and honey',
    },
  ];

  List<Map<String, dynamic>> get _filteredRecipes {
    return _allRecipes.where((recipe) {
      final matchesCat =
          _selectedCategory == RecipeCategory.all ||
          recipe['cat'] == _selectedCategory;
      final matchesSearch = (recipe['title'] as String).toLowerCase().contains(
        _searchQuery.toLowerCase(),
      );
      return matchesCat && matchesSearch;
    }).toList();
  }

  void _toggleFavorite(int id) {
    setState(() {
      final index = _allRecipes.indexWhere((r) => r['id'] == id);
      if (index != -1) {
        _allRecipes[index]['fav'] = !(_allRecipes[index]['fav'] as bool);
      }
    });
  }

  void _goToStats() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RecipeStatsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: textDark, size: 18),
          onPressed: () {
            if (Navigator.canPop(context)) Navigator.pop(context);
          },
        ).animate().fadeIn(duration: 400.ms).scale(),
        title: const Text(
          'Recipes',
          style: TextStyle(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
        actions: [
          GestureDetector(
            onTap: _goToStats,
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
          padding: const EdgeInsets.all(11.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [


              // Categories
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: RecipeCategory.values.map((cat) {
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
                          color: isSelected ? buttonBlack : cardWhite,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.05),
                              blurRadius: 5,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Text(
                          cat.name.toUpperCase(),
                          style: TextStyle(
                            color: isSelected ? cardWhite : textDark,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.1),
              ),
              const SizedBox(height: 10),

              // Recipe List
              Expanded(
                child: _filteredRecipes.isEmpty
                    ? const Center(
                        child: Text(
                          'No recipes found.',
                          style: TextStyle(color: textGrey),
                        ),
                      )
                    : ListView.separated(
                        itemCount: _filteredRecipes.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          final recipe = _filteredRecipes[index];
                          return GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    RecipeDetailScreen(recipe: recipe),
                              ),
                            ).then((_) => setState(() {})),
                            child:
                                Container(
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 7.0,
                                      ),
                                      padding: const EdgeInsets.all(8.0),
                                      decoration: BoxDecoration(
                                        color: cardWhite,
                                        borderRadius: BorderRadius.circular(24),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withValues(
                                              alpha: 0.04,
                                            ),
                                            blurRadius: 10,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            flex: 3,
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                8.0,
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  GestureDetector(
                                                    onTap: () =>
                                                        _toggleFavorite(
                                                          recipe['id'] as int,
                                                        ),
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                            8,
                                                          ),
                                                      decoration: BoxDecoration(
                                                        color: bgMint
                                                            .withValues(
                                                              alpha: 0.5,
                                                            ),
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: Icon(
                                                        (recipe['fav'] as bool)
                                                            ? Icons.favorite
                                                            : Icons
                                                                  .favorite_border,
                                                        color:
                                                            (recipe['fav']
                                                                as bool)
                                                            ? Colors.redAccent
                                                            : primaryAccent,
                                                        size: 18,
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    recipe['title'] as String,
                                                    style: const TextStyle(
                                                      color: textDark,
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    '${recipe['cal']} kcal • ${recipe['desc']}',
                                                    style: const TextStyle(
                                                      color: textGrey,
                                                      fontSize: 13,
                                                    ),
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              child: Image.network(
                                                recipe['img'] as String,
                                                height: 120,
                                                fit: BoxFit.cover,
                                                errorBuilder: (_, _, _) =>
                                                    Container(
                                                      height: 120,
                                                      color: bgMint,
                                                      child: const Icon(
                                                        Icons.image,
                                                      ),
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                    .animate()
                                    .fadeIn(delay: (400 + index * 100).ms)
                                    .slideY(begin: 0.1),
                          );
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
// SCREEN 2: RECIPE DETAIL SCREEN
// ============================================================================

class RecipeDetailScreen extends StatefulWidget {
  final Map<String, dynamic> recipe;
  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  int _servings = 1;
  late bool _isFavorite;
  final List<String> _ingredients = [
    '1/2 cup Milk or Almond Milk',
    '2 tbsp Organic Honey',
    '1 cup Mixed Berries',
    '1/2 cup Greek Yogurt',
    'Pinch of Cinnamon',
  ];
  late List<bool> _checkedIngredients;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.recipe['fav'] as bool;
    _checkedIngredients = List.filled(_ingredients.length, false);
  }

  void _toggleIngredient(int index) {
    setState(() {
      _checkedIngredients[index] = !_checkedIngredients[index];
    });
  }

  void _updateServings(int delta) {
    setState(() {
      _servings = (_servings + delta).clamp(1, 10);
    });
  }

  void _startCooking() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            CookingModeScreen(recipeName: widget.recipe['title'] as String),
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
          icon: const Icon(Icons.arrow_back, color: textDark),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(duration: 400.ms),
        title: const Text(
          'Recipe Detail',
          style: TextStyle(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ).animate().fadeIn(duration: 400.ms),
        actions: [
          IconButton(
            icon: Icon(
              _isFavorite ? Icons.favorite : Icons.favorite_border,
              color: _isFavorite ? Colors.redAccent : textDark,
            ),
            onPressed: () => setState(() {
              _isFavorite = !_isFavorite;
              widget.recipe['fav'] = _isFavorite;
            }),
          ).animate().fadeIn(duration: 400.ms),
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Hero Image
                      Center(
                        child:
                            Container(
                              width: 240,
                              height: 240,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.1),
                                    blurRadius: 20,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                                image: DecorationImage(
                                  image: NetworkImage(
                                    widget.recipe['img'] as String? ??
                                        fallbackImageUrl,
                                  ),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ).animate().scale(
                              duration: 600.ms,
                              curve: Curves.easeOutBack,
                            ),
                      ),
                      const SizedBox(height: 24),

                      Center(
                        child: Text(
                          widget.recipe['title'] as String,
                          style: const TextStyle(
                            color: textDark,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
                      ),
                      const SizedBox(height: 20),

                      // Stats Card
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.all(16.0),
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
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildStatItem(
                              '${widget.recipe['cal']}',
                              'kcal',
                              300,
                            ),
                            _buildDivider(),
                            _buildStatItem('250', 'Grams', 350),
                            _buildDivider(),
                            _buildStatItem(
                              widget.recipe['time'] as String,
                              'Time',
                              400,
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),
                      const SizedBox(height: 20),

                      // Servings Adjuster
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Ingredients',
                            style: TextStyle(
                              color: textDark,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ).animate().fadeIn(delay: 450.ms),
                          Container(
                            margin: const EdgeInsets.symmetric(horizontal: 7.0),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12.0,
                              vertical: 8.0,
                            ),
                            decoration: BoxDecoration(
                              color: cardWhite,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: textGrey.withValues(alpha: 0.2),
                              ),
                            ),
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: () => _updateServings(-1),
                                  child: const Icon(
                                    Icons.remove,
                                    color: textDark,
                                    size: 20,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  '$_servings',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                GestureDetector(
                                  onTap: () => _updateServings(1),
                                  child: const Icon(
                                    Icons.add,
                                    color: textDark,
                                    size: 20,
                                  ),
                                ),
                              ],
                            ),
                          ).animate().fadeIn(delay: 500.ms),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Ingredients List
                      ...List.generate(_ingredients.length, (index) {
                        final isChecked = _checkedIngredients[index];
                        return GestureDetector(
                          onTap: () => _toggleIngredient(index),
                          child:
                              Container(
                                    margin: const EdgeInsets.symmetric(
                                      horizontal: 7.0,
                                      vertical: 6.0,
                                    ),
                                    padding: const EdgeInsets.all(16.0),
                                    decoration: BoxDecoration(
                                      color: cardWhite,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: isChecked
                                            ? primaryAccent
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
                                        Icon(
                                          isChecked
                                              ? Icons.check_circle
                                              : Icons.circle_outlined,
                                          color: isChecked
                                              ? primaryAccent
                                              : textGrey,
                                        ),
                                        const SizedBox(width: 16),
                                        Expanded(
                                          child: Text(
                                            _ingredients[index],
                                            style: TextStyle(
                                              fontSize: 16,
                                              color: isChecked
                                                  ? textGrey
                                                  : textDark,
                                              decoration: isChecked
                                                  ? TextDecoration.lineThrough
                                                  : null,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  )
                                  .animate()
                                  .fadeIn(delay: (550 + index * 50).ms)
                                  .slideX(begin: 0.05),
                        );
                      }),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),

              // Start Cooking Button
              GestureDetector(
                onTap: _startCooking,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.symmetric(vertical: 18.0),
                  decoration: BoxDecoration(
                    color: buttonBlack,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: buttonBlack.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      'Start Cooking',
                      style: TextStyle(
                        color: cardWhite,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ).animate().scale(delay: 800.ms),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatItem(String val, String label, int delay) {
    return Column(
      children: [
        Text(
          val,
          style: const TextStyle(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(delay: delay.ms),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(color: textGrey, fontSize: 13),
        ).animate().fadeIn(delay: (delay + 50).ms),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1,
      height: 30,
      color: textGrey.withValues(alpha: 0.2),
    );
  }
}

// ============================================================================
// SCREEN 3: COOKING MODE SCREEN
// ============================================================================

class CookingModeScreen extends StatefulWidget {
  final String recipeName;
  const CookingModeScreen({super.key, required this.recipeName});

  @override
  State<CookingModeScreen> createState() => _CookingModeScreenState();
}

class _CookingModeScreenState extends State<CookingModeScreen> {
  int _currentStep = 0;
  final List<String> _steps = [
    'Gather all your ingredients and ensure they are properly measured.',
    'Mix the dry ingredients in a large bowl until well combined.',
    'Slowly fold in the wet ingredients. Do not overmix!',
    'Serve immediately and enjoy your healthy meal.',
  ];

  void _nextStep() {
    if (_currentStep < _steps.length - 1) {
      setState(() => _currentStep++);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const RecipeStatsScreen()),
      );
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final progress = (_currentStep + 1) / _steps.length;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close, color: textDark),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(duration: 400.ms),
        title: Text(
          widget.recipeName,
          style: const TextStyle(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ).animate().fadeIn(duration: 400.ms),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              const SizedBox(height: 24),

              // Progress Bar
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                height: 8,
                decoration: BoxDecoration(
                  color: textGrey.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: FractionallySizedBox(
                  widthFactor: progress,
                  alignment: Alignment.centerLeft,
                  child: Container(
                    decoration: BoxDecoration(
                      color: primaryAccent,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ).animate().fadeIn(delay: 200.ms),
              const SizedBox(height: 16),
              Text(
                'Step ${_currentStep + 1} of ${_steps.length}',
                style: const TextStyle(
                  color: textGrey,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ).animate().fadeIn(delay: 300.ms),

              const Spacer(),

              // Step Instruction Card
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.all(32.0),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: cardWhite,
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: tagBlue,
                            shape: BoxShape.circle,
                          ),
                          child: const FaIcon(
                            FontAwesomeIcons.bowlRice,
                            color: Colors.blueAccent,
                            size: 40,
                          ),
                        )
                        .animate(key: ValueKey(_currentStep))
                        .scale(duration: 400.ms, curve: Curves.easeOutBack),
                    const SizedBox(height: 32),
                    Text(
                          _steps[_currentStep],
                          style: const TextStyle(
                            color: textDark,
                            fontSize: 24,
                            height: 1.4,
                            fontWeight: FontWeight.w600,
                          ),
                          textAlign: TextAlign.center,
                        )
                        .animate(key: ValueKey('text_$_currentStep'))
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: 0.1),
                  ],
                ),
              ),

              const Spacer(),

              // Navigation Controls
              Row(
                children: [
                  if (_currentStep > 0)
                    Expanded(
                      flex: 1,
                      child: GestureDetector(
                        onTap: _prevStep,
                        child: Container(
                          margin: const EdgeInsets.only(right: 7.0, left: 7.0),
                          padding: const EdgeInsets.symmetric(vertical: 18.0),
                          decoration: BoxDecoration(
                            color: cardWhite,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: textGrey.withValues(alpha: 0.3),
                            ),
                          ),
                          child: const Center(
                            child: Icon(Icons.arrow_back, color: textDark),
                          ),
                        ),
                      ).animate().fadeIn(),
                    ),
                  Expanded(
                    flex: 2,
                    child: GestureDetector(
                      onTap: _nextStep,
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 7.0),
                        padding: const EdgeInsets.symmetric(vertical: 18.0),
                        decoration: BoxDecoration(
                          color: _currentStep == _steps.length - 1
                              ? primaryAccent
                              : buttonBlack,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Center(
                          child: Text(
                            _currentStep == _steps.length - 1
                                ? 'Finish'
                                : 'Next Step',
                            style: const TextStyle(
                              color: cardWhite,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ).animate().scale(delay: 500.ms),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 4: RECIPE STATS SCREEN
// ============================================================================

class RecipeStatsScreen extends StatefulWidget {
  const RecipeStatsScreen({super.key});

  @override
  State<RecipeStatsScreen> createState() => _RecipeStatsScreenState();
}

class _RecipeStatsScreenState extends State<RecipeStatsScreen> {
  ChartType _selectedChart = ChartType.calories;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: textDark),
          onPressed: () => Navigator.pop(context),
        ).animate().fadeIn(duration: 400.ms),
        title: const Text(
          'Nutrition Stats',
          style: TextStyle(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ).animate().fadeIn(duration: 400.ms),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Summary Cards
              Row(
                children: [
                  _buildSummaryCard(
                    'Recipes Made',
                    '12',
                    Icons.restaurant_menu,
                    tagGreen,
                    primaryAccent,
                    100,
                  ),
                  _buildSummaryCard(
                    'Streak',
                    '5 Days',
                    Icons.local_fire_department,
                    tagPink,
                    Colors.redAccent,
                    200,
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Chart Toggle
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 7.0),
                padding: const EdgeInsets.all(6.0),
                decoration: BoxDecoration(
                  color: cardWhite,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: ChartType.values.map((type) {
                    final isSelected = _selectedChart == type;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedChart = type),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            color: isSelected ? textDark : Colors.transparent,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Center(
                            child: Text(
                              type.name.toUpperCase(),
                              style: TextStyle(
                                color: isSelected ? cardWhite : textGrey,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),

              const SizedBox(height: 24),

              // Chart Container
              Expanded(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 7.0),
                  padding: const EdgeInsets.all(20.0),
                  decoration: BoxDecoration(
                    color: cardWhite,
                    borderRadius: BorderRadius.circular(32),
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
                      Text(
                        _selectedChart == ChartType.calories
                            ? 'Weekly Calories'
                            : 'Macro Breakdown',
                        style: const TextStyle(
                          color: textDark,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Expanded(
                        child: _selectedChart == ChartType.calories
                            ? _buildLineChart()
                            : _buildBarChart(),
                      ),
                    ],
                  ),
                ).animate().scale(duration: 500.ms, curve: Curves.easeOutBack),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryCard(
    String title,
    String value,
    IconData icon,
    Color bgCol,
    Color iconCol,
    int delay,
  ) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 7.0),
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: cardWhite,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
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
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: bgCol, shape: BoxShape.circle),
              child: Icon(icon, color: iconCol, size: 24),
            ),
            const SizedBox(height: 16),
            Text(
              value,
              style: const TextStyle(
                color: textDark,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(title, style: const TextStyle(color: textGrey, fontSize: 13)),
          ],
        ),
      ).animate().fadeIn(delay: delay.ms).slideY(begin: 0.1),
    );
  }

  Widget _buildLineChart() {
    return LineChart(
      LineChartData(
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                if (value >= 0 && value < days.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Text(
                      days[value.toInt()],
                      style: const TextStyle(color: textGrey, fontSize: 12),
                    ),
                  );
                }
                return const SizedBox();
              },
            ),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: const [
              FlSpot(0, 1800),
              FlSpot(1, 2100),
              FlSpot(2, 1950),
              FlSpot(3, 2300),
              FlSpot(4, 2000),
              FlSpot(5, 2500),
              FlSpot(6, 2200),
            ],
            isCurved: true,
            color: primaryAccent,
            barWidth: 4,
            isStrokeCapRound: true,
            belowBarData: BarAreaData(
              show: true,
              color: primaryAccent.withValues(alpha: 0.2),
            ),
            dotData: FlDotData(show: true),
          ),
        ],
      ),
    );
  }

  Widget _buildBarChart() {
    return BarChart(
      BarChartData(
        gridData: FlGridData(show: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        barGroups: [
          _makeBarGroup(0, 40, 60, 80),
          _makeBarGroup(1, 50, 70, 90),
          _makeBarGroup(2, 30, 50, 60),
          _makeBarGroup(3, 45, 65, 85),
          _makeBarGroup(4, 60, 80, 100),
        ],
      ),
    );
  }

  BarChartGroupData _makeBarGroup(int x, double y1, double y2, double y3) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y1,
          color: Colors.blueAccent,
          width: 10,
          borderRadius: BorderRadius.circular(4),
        ),
        BarChartRodData(
          toY: y2,
          color: Colors.orangeAccent,
          width: 10,
          borderRadius: BorderRadius.circular(4),
        ),
        BarChartRodData(
          toY: y3,
          color: primaryAccent,
          width: 10,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }
}
