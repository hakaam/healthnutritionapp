import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// --- Theme Constants ---
const Color textDark = Color(0xFF1F2024);
const Color textGrey = Color(0xFF8E8E93);
const Color greenHeader = Color(0xFF529B48);
const Color greenLightCircle = Color(0xFF63AB58);
const Color greenText = Color(0xFF338A2A);
const Color cardWhite = Colors.white;

const Color chartPurple = Color(0xFFDB94D6);
const Color chartBlue = Color(0xFF9ABAF1);
const Color chartYellow = Color(0xFFC9D04B);
const Color chartGrey = Color(0xFFE0E0E0);

const String profileImageUrl = 'https://randomuser.me/api/portraits/men/11.jpg';

// --- Enums & Models ---
enum MealCategory { breakfast, lunch, night, evening }

class FoodItem {
  final String id;
  final String name;
  final String imageUrl;
  final double baseCalories;
  final double baseCarbs;
  final double baseProtein;
  final double baseFat;
  double servings;

  FoodItem({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.baseCalories,
    required this.baseCarbs,
    required this.baseProtein,
    required this.baseFat,
    this.servings = 1.0,
  });

  double get calories => baseCalories * servings;
  double get carbs => baseCarbs * servings;
  double get protein => baseProtein * servings;
  double get fat => baseFat * servings;

  FoodItem copyWith({double? servings}) {
    return FoodItem(
      id: id,
      name: name,
      imageUrl: imageUrl,
      baseCalories: baseCalories,
      baseCarbs: baseCarbs,
      baseProtein: baseProtein,
      baseFat: baseFat,
      servings: servings ?? this.servings,
    );
  }
}

class MacroGoals {
  double carbs;
  double protein;
  double fat;

  MacroGoals({required this.carbs, required this.protein, required this.fat});
}

// Global Mock Database
final List<FoodItem> availableFoods = [
  FoodItem(
    id: '1',
    name: 'Cooked Rice & Fruits',
    imageUrl:
        'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?q=80&w=200&auto=format&fit=crop',
    baseCalories: 78,
    baseCarbs: 15,
    baseProtein: 2,
    baseFat: 1,
  ),
  FoodItem(
    id: '2',
    name: 'Boiled Potato',
    imageUrl:
        'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?q=80&w=200&auto=format&fit=crop',
    baseCalories: 112,
    baseCarbs: 26,
    baseProtein: 3,
    baseFat: 0,
  ),
  FoodItem(
    id: '3',
    name: 'Vegan Avocado Toast',
    imageUrl:
        'https://images.unsplash.com/photo-1541519227354-08fa5d50c44d?q=80&w=200&auto=format&fit=crop',
    baseCalories: 250,
    baseCarbs: 20,
    baseProtein: 8,
    baseFat: 15,
  ),
  FoodItem(
    id: '4',
    name: 'Grilled Chicken',
    imageUrl:
        'https://images.unsplash.com/photo-1532550907401-a500c9a57435?q=80&w=200&auto=format&fit=crop',
    baseCalories: 165,
    baseCarbs: 0,
    baseProtein: 31,
    baseFat: 3,
  ),
  FoodItem(
    id: '5',
    name: 'Almond Milk',
    imageUrl:
        'https://images.unsplash.com/photo-1563636619-e9143da7973b?q=80&w=200&auto=format&fit=crop',
    baseCalories: 60,
    baseCarbs: 8,
    baseProtein: 1,
    baseFat: 2.5,
  ),
];

// ============================================================================
// SCREEN 1: MY MEALS (MAIN)
// ============================================================================

class MyMealsScreen extends StatefulWidget {
  const MyMealsScreen({super.key});

  @override
  State<MyMealsScreen> createState() => MyMealsScreenState();
}

class MyMealsScreenState extends State<MyMealsScreen> {
  MealCategory _selectedCategory = MealCategory.breakfast;
  final MacroGoals _dailyGoals = MacroGoals(carbs: 250, protein: 120, fat: 60);

  final Map<MealCategory, List<FoodItem>> _meals = {
    MealCategory.breakfast: [
      availableFoods[0].copyWith(),
      availableFoods[4].copyWith(),
    ],
    MealCategory.lunch: [
      availableFoods[3].copyWith(),
      availableFoods[1].copyWith(),
    ],
    MealCategory.night: [],
    MealCategory.evening: [availableFoods[2].copyWith()],
  };

  void _addFood(FoodItem food) {
    setState(() {
      _meals[_selectedCategory]?.add(food);
    });
  }

  void _updateOrRemoveFood(int index, FoodItem? updatedFood) {
    setState(() {
      if (updatedFood == null) {
        _meals[_selectedCategory]?.removeAt(index);
      } else {
        _meals[_selectedCategory]![index] = updatedFood;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentFoods = _meals[_selectedCategory] ?? [];
    double totalCals = currentFoods.fold(0, (sum, f) => sum + f.calories);
    double totalCarbs = currentFoods.fold(0, (sum, f) => sum + f.carbs);
    double totalProtein = currentFoods.fold(0, (sum, f) => sum + f.protein);
    double totalFat = currentFoods.fold(0, (sum, f) => sum + f.fat);

    bool hasData = totalCals > 0;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: Container(
          margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: InkWell(
            onTap: () => Navigator.maybePop(context),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              decoration: const BoxDecoration(
                color: greenLightCircle,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                color: cardWhite,
                size: 16,
              ),
            ),
          ),
        ).animate().fadeIn(duration: 400.ms).scale(),
        title: const Text(
          'My Meals',
          style: TextStyle(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ).animate().fadeIn(duration: 400.ms).slideY(begin: -0.2),
        actions: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 14),
            child: const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(profileImageUrl),
            ),
          ).animate().fadeIn(delay: 200.ms),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            // Tabs Row
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(bottom: 10.0),
              child: Row(
                children: MealCategory.values.map((cat) {
                  bool isSelected = _selectedCategory == cat;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedCategory = cat),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8.0),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18.0,
                        vertical: 12.0,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? greenHeader : cardWhite,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: isSelected
                            ? [
                                BoxShadow(
                                  color: greenHeader.withValues(alpha: 0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ]
                            : [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.04),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                      ),
                      child: Text(
                        cat.name[0].toUpperCase() + cat.name.substring(1),
                        style: TextStyle(
                          color: isSelected ? cardWhite : textGrey,
                          fontSize: 14,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ).animate().slideX(begin: -0.1),

            // Chart Card
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 9.0,
              ),
              padding: const EdgeInsets.all(12.0),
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
                  Expanded(
                    flex: 3,
                    child: SizedBox(
                      height: 160,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          PieChart(
                                PieChartData(
                                  sectionsSpace: 2,
                                  centerSpaceRadius: 45,
                                  startDegreeOffset: -90,
                                  sections: hasData
                                      ? [
                                          if (totalCarbs > 0)
                                            PieChartSectionData(
                                              color: chartPurple,
                                              value: totalCarbs,
                                              title: '',
                                              radius: 35,
                                            ),
                                          if (totalProtein > 0)
                                            PieChartSectionData(
                                              color: chartBlue,
                                              value: totalProtein,
                                              title: '',
                                              radius: 35,
                                            ),
                                          if (totalFat > 0)
                                            PieChartSectionData(
                                              color: chartYellow,
                                              value: totalFat,
                                              title: '',
                                              radius: 35,
                                            ),
                                        ]
                                      : [
                                          PieChartSectionData(
                                            color: chartGrey,
                                            value: 1,
                                            title: '',
                                            radius: 35,
                                          ),
                                        ],
                                ),
                              )
                              .animate(key: ValueKey(_selectedCategory))
                              .scale(
                                duration: 600.ms,
                                curve: Curves.easeOutBack,
                              ),
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                    totalCals.toInt().toString(),
                                    style: const TextStyle(
                                      color: textDark,
                                      fontSize: 32,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  )
                                  .animate(key: ValueKey(totalCals))
                                  .fadeIn(duration: 400.ms),
                              const Text(
                                'kcal',
                                style: TextStyle(color: textGrey, fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLegendItem(
                          'Carbs',
                          '${totalCarbs.toInt()} / ${_dailyGoals.carbs.toInt()}g',
                          chartPurple,
                          200,
                        ),
                        const SizedBox(height: 12),
                        _buildLegendItem(
                          'Protein',
                          '${totalProtein.toInt()} / ${_dailyGoals.protein.toInt()}g',
                          chartBlue,
                          300,
                        ),
                        const SizedBox(height: 12),
                        _buildLegendItem(
                          'Fat',
                          '${totalFat.toInt()} / ${_dailyGoals.fat.toInt()}g',
                          chartYellow,
                          400,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1),

            // Foods List Card
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 9.0,
              ),
              padding: const EdgeInsets.all(12.0),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'List Foods',
                        style: TextStyle(
                          color: textDark,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        icon: FaIcon(
                          FontAwesomeIcons.penToSquare,
                          color: textDark.withValues(alpha: 0.8),
                          size: 20,
                        ),
                        onPressed: () async {
                          final updatedGoals = await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MacroSettingsScreen(
                                currentGoals: _dailyGoals,
                              ),
                            ),
                          );
                          if (updatedGoals != null &&
                              updatedGoals is MacroGoals) {
                            setState(() {
                              _dailyGoals.carbs = updatedGoals.carbs;
                              _dailyGoals.protein = updatedGoals.protein;
                              _dailyGoals.fat = updatedGoals.fat;
                            });
                          }
                        },
                      ),
                    ],
                  ),
                  if (hasData)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: const Text(
                        'Great menu! You are closer to the goal',
                        style: TextStyle(
                          color: greenText,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  if (!hasData)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24.0),
                      child: Center(
                        child: Text(
                          'No foods logged yet.',
                          style: TextStyle(color: textGrey),
                        ),
                      ),
                    ),
                  ...currentFoods.asMap().entries.map((entry) {
                    final index = entry.key;
                    final food = entry.value;
                    return InkWell(
                      onTap: () async {
                        final updated = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FoodDetailScreen(food: food),
                          ),
                        );
                        if (updated != null) {
                          if (updated == 'DELETE') {
                            _updateOrRemoveFood(index, null);
                          } else if (updated is FoodItem) {
                            _updateOrRemoveFood(index, updated);
                          }
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.network(
                                food.imageUrl,
                                width: 55,
                                height: 55,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    food.name,
                                    style: const TextStyle(
                                      color: textDark,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${food.servings.toStringAsFixed(1)} servings',
                                    style: const TextStyle(
                                      color: textGrey,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              '${food.calories.toInt()} kcal',
                              style: const TextStyle(
                                color: textDark,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ).animate().fadeIn(delay: (200 + index * 100).ms).slideX();
                  }),
                ],
              ),
            ).animate().fadeIn(duration: 600.ms).slideY(begin: 0.1),

            const SizedBox(height: 80),
          ],
        ),
      ),
      floatingActionButton:
          FloatingActionButton.extended(
            backgroundColor: greenHeader,
            elevation: 4,
            onPressed: () async {
              final selectedFood = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      AddFoodScreen(category: _selectedCategory),
                ),
              );
              if (selectedFood != null && selectedFood is FoodItem) {
                _addFood(selectedFood);
              }
            },
            icon: const Icon(Icons.add, color: cardWhite, size: 20),
            label: const Text(
              'Add Food',
              style: TextStyle(
                color: cardWhite,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ).animate().scale(
            delay: 500.ms,
            duration: 400.ms,
            curve: Curves.easeOutBack,
          ),
    );
  }

  Widget _buildLegendItem(String title, String value, Color color, int delay) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 24,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ).animate().scaleY(delay: delay.ms, alignment: Alignment.bottomCenter),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(color: textGrey, fontSize: 12),
            ).animate().fadeIn(delay: (delay + 50).ms),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(
                color: textDark,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ).animate().fadeIn(delay: (delay + 100).ms),
          ],
        ),
      ],
    );
  }
}

// ============================================================================
// SCREEN 2: ADD FOOD SCREEN
// ============================================================================

class AddFoodScreen extends StatefulWidget {
  final MealCategory category;
  const AddFoodScreen({super.key, required this.category});

  @override
  State<AddFoodScreen> createState() => AddFoodScreenState();
}

class AddFoodScreenState extends State<AddFoodScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final filteredFoods = availableFoods
        .where((f) => f.name.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: Container(
          margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: InkWell(
            onTap: () => Navigator.pop(context),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              decoration: const BoxDecoration(
                color: greenLightCircle,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                color: cardWhite,
                size: 16,
              ),
            ),
          ),
        ),
        title: Text(
          'Add to ${widget.category.name[0].toUpperCase()}${widget.category.name.substring(1)}',
          style: const TextStyle(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(11.0),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 8.0,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 6.0,
              ),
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
              child: TextField(
                onChanged: (val) => setState(() => _searchQuery = val),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Search food...',
                  hintStyle: TextStyle(color: textGrey),
                  icon: Icon(Icons.search, color: textGrey),
                ),
              ),
            ).animate().slideY(begin: -0.1),

            ...filteredFoods.asMap().entries.map((entry) {
              final index = entry.key;
              final food = entry.value;
              return Container(
                    margin: const EdgeInsets.only(
                      left: 7.0,
                      right: 7.0,
                      bottom: 8.0,
                    ),
                    padding: const EdgeInsets.all(8.0),
                    decoration: BoxDecoration(
                      color: cardWhite,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          food.imageUrl,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(
                        food.name,
                        style: const TextStyle(
                          color: textDark,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        '${food.baseCalories.toInt()} kcal per serving',
                        style: const TextStyle(color: textGrey, fontSize: 12),
                      ),
                      trailing: Container(
                        decoration: const BoxDecoration(
                          color: greenHeader,
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: const Icon(
                            Icons.add,
                            color: cardWhite,
                            size: 18,
                          ),
                          onPressed: () {
                            Navigator.pop(context, food.copyWith());
                          },
                        ),
                      ),
                    ),
                  )
                  .animate()
                  .fadeIn(delay: (100 + index * 50).ms)
                  .slideX(begin: 0.1);
            }),

            if (filteredFoods.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24.0),
                child: Text(
                  'No food found.',
                  style: TextStyle(color: textGrey),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// SCREEN 3: FOOD DETAIL SCREEN
// ============================================================================

class FoodDetailScreen extends StatefulWidget {
  final FoodItem food;
  const FoodDetailScreen({super.key, required this.food});

  @override
  State<FoodDetailScreen> createState() => FoodDetailScreenState();
}

class FoodDetailScreenState extends State<FoodDetailScreen> {
  late FoodItem _food;

  @override
  void initState() {
    super.initState();
    _food = widget.food.copyWith();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: Container(
          margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: InkWell(
            onTap: () => Navigator.pop(context),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              decoration: const BoxDecoration(
                color: greenLightCircle,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                color: cardWhite,
                size: 16,
              ),
            ),
          ),
        ),
        title: const Text(
          'Food Details',
          style: TextStyle(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () => Navigator.pop(context, 'DELETE'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.network(
                  _food.imageUrl,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ).animate().fadeIn().scale(),

            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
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
                  Text(
                    _food.name,
                    style: const TextStyle(
                      color: textDark,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_food.calories.toInt()} kcal total',
                    style: const TextStyle(
                      color: greenText,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildMacroStat('Carbs', _food.carbs, chartPurple),
                      _buildMacroStat('Protein', _food.protein, chartBlue),
                      _buildMacroStat('Fat', _food.fat, chartYellow),
                    ],
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),

            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
              ),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Servings',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        _food.servings.toStringAsFixed(1),
                        style: const TextStyle(
                          color: greenText,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: greenHeader,
                      inactiveTrackColor: chartGrey,
                      thumbColor: greenHeader,
                    ),
                    child: Slider(
                      value: _food.servings,
                      min: 0.5,
                      max: 5.0,
                      divisions: 9,
                      onChanged: (val) {
                        setState(() {
                          _food.servings = val;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.1),

            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
                top: 20.0,
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: greenHeader,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                ),
                onPressed: () => Navigator.pop(context, _food),
                child: const Text(
                  'Save Changes',
                  style: TextStyle(
                    color: cardWhite,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ).animate().scale(delay: 400.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildMacroStat(String label, double value, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            shape: BoxShape.circle,
          ),
          child: Text(
            '${value.toInt()}g',
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: textGrey, fontSize: 12)),
      ],
    );
  }
}

// ============================================================================
// SCREEN 4: MACRO SETTINGS SCREEN
// ============================================================================

class MacroSettingsScreen extends StatefulWidget {
  final MacroGoals currentGoals;
  const MacroSettingsScreen({super.key, required this.currentGoals});

  @override
  State<MacroSettingsScreen> createState() => MacroSettingsScreenState();
}

class MacroSettingsScreenState extends State<MacroSettingsScreen> {
  late double _carbs;
  late double _protein;
  late double _fat;

  @override
  void initState() {
    super.initState();
    _carbs = widget.currentGoals.carbs;
    _protein = widget.currentGoals.protein;
    _fat = widget.currentGoals.fat;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: Container(
          margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: InkWell(
            onTap: () => Navigator.pop(context),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              decoration: const BoxDecoration(
                color: greenLightCircle,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_back_ios_new,
                color: cardWhite,
                size: 16,
              ),
            ),
          ),
        ),
        title: const Text(
          'Edit Macros',
          style: TextStyle(
            color: textDark,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildGoalEditor(
              'Carbs Target',
              _carbs,
              chartPurple,
              50,
              500,
              (val) => setState(() => _carbs = val),
              100,
            ),
            _buildGoalEditor(
              'Protein Target',
              _protein,
              chartBlue,
              30,
              300,
              (val) => setState(() => _protein = val),
              200,
            ),
            _buildGoalEditor(
              'Fat Target',
              _fat,
              chartYellow,
              20,
              200,
              (val) => setState(() => _fat = val),
              300,
            ),

            Container(
              margin: const EdgeInsets.only(
                left: 7.0,
                right: 7.0,
                bottom: 14.0,
                top: 40.0,
              ),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: textDark,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 2,
                ),
                onPressed: () {
                  Navigator.pop(
                    context,
                    MacroGoals(carbs: _carbs, protein: _protein, fat: _fat),
                  );
                },
                child: const Text(
                  'Save Goals',
                  style: TextStyle(
                    color: cardWhite,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ).animate().scale(delay: 400.ms),
          ],
        ),
      ),
    );
  }

  Widget _buildGoalEditor(
    String title,
    double value,
    Color color,
    double min,
    double max,
    ValueChanged<double> onChanged,
    int delay,
  ) {
    return Container(
      margin: const EdgeInsets.only(left: 7.0, right: 7.0, bottom: 14.0),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${value.toInt()}g',
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: color,
              inactiveTrackColor: chartGrey,
              thumbColor: color,
            ),
            child: Slider(
              value: value,
              min: min,
              max: max,
              divisions: ((max - min) / 5).toInt(),
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: delay.ms).slideX();
  }
}
