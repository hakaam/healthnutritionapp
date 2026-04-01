import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fl_chart/fl_chart.dart';

// --- ENUMS & DATA MODELS ---

enum PlanType { weightloss, musclegain, balanced }

enum MealTimeType { breakfast, lunch, dinner, snack }

class MealSuggestion {
  final String mealName;
  final String description;
  final int calories;
  final String time;
  final MealTimeType type;

  MealSuggestion({
    required this.mealName,
    required this.description,
    required this.calories,
    required this.time,
    required this.type,
  });
}

class DietPlanModel {
  final String id;
  final String title;
  final String subtitle;
  final String description;
  final int durationWeeks;
  final int dailyCalories;
  final PlanType type;
  final double proteinPercent;
  final double carbsPercent;
  final double fatPercent;
  final Color themeColor;
  final IconData icon;
  final List<MealSuggestion> dailyMeals;

  DietPlanModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.durationWeeks,
    required this.dailyCalories,
    required this.type,
    required this.proteinPercent,
    required this.carbsPercent,
    required this.fatPercent,
    required this.themeColor,
    required this.icon,
    required this.dailyMeals,
  });
}

// --- MAIN DIET PLANS DASHBOARD ---

class DietPlansDashboard extends StatefulWidget {
  const DietPlansDashboard({super.key});

  @override
  State<DietPlansDashboard> createState() => DietPlansDashboardState();
}

class DietPlansDashboardState extends State<DietPlansDashboard> {
  String activePlanId = 'plan_balanced'; // Dummy active plan state

  final List<DietPlanModel> availablePlans = [
    DietPlanModel(
      id: 'plan_weightloss',
      title: 'Shred & Tone',
      subtitle: 'Weight Loss Plan',
      description:
          'A calorie-deficit plan focused on high protein and low carbs to help you lose fat while maintaining lean muscle mass.',
      durationWeeks: 8,
      dailyCalories: 1600,
      type: PlanType.weightloss,
      proteinPercent: 40.0,
      carbsPercent: 25.0,
      fatPercent: 35.0,
      themeColor: Colors.deepOrangeAccent,
      icon: Icons.local_fire_department_rounded,
      dailyMeals: [
        MealSuggestion(
          mealName: 'Egg White Omelette & Spinach',
          description:
              '4 egg whites, 1 cup spinach, 1 slice whole-wheat toast.',
          calories: 300,
          time: '08:00 AM',
          type: MealTimeType.breakfast,
        ),
        MealSuggestion(
          mealName: 'Grilled Chicken Salad',
          description: '150g chicken breast, mixed greens, olive oil dressing.',
          calories: 400,
          time: '01:00 PM',
          type: MealTimeType.lunch,
        ),
        MealSuggestion(
          mealName: 'Greek Yogurt & Almonds',
          description: '1 cup zero-fat yogurt, 10 almonds.',
          calories: 200,
          time: '04:00 PM',
          type: MealTimeType.snack,
        ),
        MealSuggestion(
          mealName: 'Baked Salmon & Asparagus',
          description: '150g wild salmon, steamed asparagus, lemon.',
          calories: 450,
          time: '07:30 PM',
          type: MealTimeType.dinner,
        ),
        MealSuggestion(
          mealName: 'Protein Shake',
          description: '1 scoop whey protein in water.',
          calories: 120,
          time: '09:00 PM',
          type: MealTimeType.snack,
        ),
      ],
    ),
    DietPlanModel(
      id: 'plan_musclegain',
      title: 'Bulking Blueprint',
      subtitle: 'Muscle Gain Plan',
      description:
          'A calorie-surplus diet loaded with complex carbohydrates and heavy protein to fuel intense workouts and muscle hypertrophy.',
      durationWeeks: 12,
      dailyCalories: 3200,
      type: PlanType.musclegain,
      proteinPercent: 30.0,
      carbsPercent: 50.0,
      fatPercent: 20.0,
      themeColor: Colors.indigoAccent,
      icon: Icons.fitness_center_rounded,
      dailyMeals: [
        MealSuggestion(
          mealName: 'Oatmeal & Peanut Butter',
          description:
              '1.5 cups oats, 2 tbsp peanut butter, 1 banana, 2 whole eggs.',
          calories: 700,
          time: '07:30 AM',
          type: MealTimeType.breakfast,
        ),
        MealSuggestion(
          mealName: 'Beef & Sweet Potato',
          description:
              '200g lean ground beef, 2 large sweet potatoes, broccoli.',
          calories: 850,
          time: '01:00 PM',
          type: MealTimeType.lunch,
        ),
        MealSuggestion(
          mealName: 'Mass Gainer Shake',
          description: '2 scoops protein, whole milk, oats, banana blended.',
          calories: 600,
          time: '04:30 PM',
          type: MealTimeType.snack,
        ),
        MealSuggestion(
          mealName: 'Chicken Pasta',
          description:
              '200g chicken breast, 2 cups whole wheat pasta, marinara sauce.',
          calories: 800,
          time: '08:00 PM',
          type: MealTimeType.dinner,
        ),
        MealSuggestion(
          mealName: 'Cottage Cheese',
          description: '1 cup full-fat cottage cheese.',
          calories: 250,
          time: '10:00 PM',
          type: MealTimeType.snack,
        ),
      ],
    ),
    DietPlanModel(
      id: 'plan_balanced',
      title: 'Healthy Maintenance',
      subtitle: 'Balanced Diet Plan',
      description:
          'A sustainable, well-rounded eating lifestyle providing all essential nutrients to maintain your current weight and boost daily energy.',
      durationWeeks: 4,
      dailyCalories: 2200,
      type: PlanType.balanced,
      proteinPercent: 25.0,
      carbsPercent: 45.0,
      fatPercent: 30.0,
      themeColor: Colors.teal,
      icon: Icons.spa_rounded,
      dailyMeals: [
        MealSuggestion(
          mealName: 'Avocado Toast & Eggs',
          description:
              '2 slices whole grain toast, half avocado, 2 poached eggs.',
          calories: 450,
          time: '08:00 AM',
          type: MealTimeType.breakfast,
        ),
        MealSuggestion(
          mealName: 'Turkey Wrap & Fruit',
          description:
              'Whole wheat wrap, turkey slices, hummus, apple on the side.',
          calories: 550,
          time: '12:30 PM',
          type: MealTimeType.lunch,
        ),
        MealSuggestion(
          mealName: 'Mixed Nuts & Berries',
          description: 'Handful of walnuts, 1 cup blueberries.',
          calories: 300,
          time: '03:30 PM',
          type: MealTimeType.snack,
        ),
        MealSuggestion(
          mealName: 'Grilled Shrimp Quinoa',
          description:
              '150g shrimp, 1 cup quinoa, roasted zucchini & bell peppers.',
          calories: 650,
          time: '07:00 PM',
          type: MealTimeType.dinner,
        ),
        MealSuggestion(
          mealName: 'Dark Chocolate',
          description: '2 squares 80% dark chocolate.',
          calories: 150,
          time: '09:00 PM',
          type: MealTimeType.snack,
        ),
      ],
    ),
  ];

  void navigateToPlanDetail(DietPlanModel plan) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DietPlanDetailScreen(plan: plan)),
    ).then((selectedId) {
      if (selectedId != null && selectedId is String) {
        setState(() {
          activePlanId = selectedId;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Diet Plans',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        actions: [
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
          children: [
            // Hero Intro
            const Text(
              'Choose Your Path',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
                fontWeight: FontWeight.w600,
              ),
            ).animate().fade().slideY(begin: -0.2),
            const SizedBox(height: 5),
            const Text(
              'Find the perfect nutrition plan to achieve your health and fitness goals.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.black45,
                height: 1.5,
              ),
            ).animate().fade(delay: 200.ms).slideY(begin: -0.2),
            const SizedBox(height: 10),

            // Generate List of Plans
            ...List.generate(availablePlans.length, (index) {
              final plan = availablePlans[index];
              final bool isActive = plan.id == activePlanId;

              return GestureDetector(
                    onTap: () => navigateToPlanDetail(plan),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        border: isActive
                            ? Border.all(color: plan.themeColor, width: 2)
                            : null,
                        boxShadow: [
                          BoxShadow(
                            color: isActive
                                ? plan.themeColor.withValues(alpha: 0.15)
                                : Colors.black.withValues(alpha: 0.04),
                            blurRadius: 20,
                            spreadRadius: 2,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SingleChildScrollView(
                            scrollDirection:Axis.horizontal,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: plan.themeColor.withValues(
                                          alpha: 0.1,
                                        ),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Icon(
                                        plan.icon,
                                        color: plan.themeColor,
                                        size: 28,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          plan.subtitle,
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: plan.themeColor,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          plan.title,
                                          style: const TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                if (isActive)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: plan.themeColor,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Text(
                                      'ACTIVE',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  )
                                else
                                  Icon(
                                    Icons.arrow_forward_ios_rounded,
                                    color: Colors.grey.shade400,
                                    size: 18,
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            plan.description,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade600,
                              height: 1.4,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              buildPlanStatItem(
                                Icons.local_fire_department_rounded,
                                '${plan.dailyCalories} kcal',
                                plan.themeColor,
                              ),
                              Container(
                                width: 1,
                                height: 24,
                                color: Colors.grey.shade300,
                              ),
                              buildPlanStatItem(
                                Icons.calendar_month_rounded,
                                '${plan.durationWeeks} Weeks',
                                plan.themeColor,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  )
                  .animate()
                  .fade(delay: (200 + (index * 150)).ms)
                  .slideY(begin: 0.1);
            }),
          ],
        ),
      ),
    );
  }

  Widget buildPlanStatItem(IconData icon, String value, Color color) {
    return Row(
      children: [
        Icon(icon, color: color.withValues(alpha: 0.7), size: 18),
        const SizedBox(width: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}

// --- SCREEN 2: DIET PLAN DETAILED VIEW ---

class DietPlanDetailScreen extends StatefulWidget {
  final DietPlanModel plan;

  const DietPlanDetailScreen({super.key, required this.plan});

  @override
  State<DietPlanDetailScreen> createState() => DietPlanDetailScreenState();
}

class DietPlanDetailScreenState extends State<DietPlanDetailScreen> {
  Color getMealColor(MealTimeType type) {
    switch (type) {
      case MealTimeType.breakfast:
        return Colors.orangeAccent;
      case MealTimeType.lunch:
        return Colors.teal;
      case MealTimeType.dinner:
        return Colors.indigoAccent;
      case MealTimeType.snack:
        return Colors.pinkAccent;
    }
  }

  IconData getMealIcon(MealTimeType type) {
    switch (type) {
      case MealTimeType.breakfast:
        return Icons.wb_sunny_rounded;
      case MealTimeType.lunch:
        return Icons.restaurant_rounded;
      case MealTimeType.dinner:
        return Icons.nights_stay_rounded;
      case MealTimeType.snack:
        return Icons.apple_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Header Area
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 70, 20, 30),
              decoration: BoxDecoration(
                color: widget.plan.themeColor,
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.plan.themeColor.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      widget.plan.icon,
                      color: Colors.white,
                      size: 40,
                    ),
                  ).animate().scale(
                    duration: 500.ms,
                    curve: Curves.easeOutBack,
                  ),
                  const SizedBox(height: 9),
                  Text(
                    widget.plan.subtitle.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.white70,
                      letterSpacing: 1.2,
                    ),
                  ).animate().fade(delay: 200.ms).slideX(begin: -0.1),
                  const SizedBox(height: 6),
                  Text(
                    widget.plan.title,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ).animate().fade(delay: 300.ms).slideX(begin: -0.1),
                  const SizedBox(height: 10),
                  Text(
                    widget.plan.description,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.white,
                      height: 1.5,
                    ),
                  ).animate().fade(delay: 400.ms).slideX(begin: -0.1),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Daily Macro Split Chart
                  const Text(
                    'Daily Macro Target',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ).animate().fade(delay: 500.ms).slideY(begin: 0.1),
                  const SizedBox(height: 9),

                  Container(
                    padding: const EdgeInsets.all(12),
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
                    child: Row(
                      children: [
                        SizedBox(
                          height: 140,
                          width: 140,
                          child: PieChart(
                            PieChartData(
                              sectionsSpace: 4,
                              centerSpaceRadius: 40,
                              sections: [
                                PieChartSectionData(
                                  value: widget.plan.proteinPercent,
                                  color: Colors.blueAccent,
                                  title:
                                      '${widget.plan.proteinPercent.toInt()}%',
                                  radius: 20,
                                  titleStyle: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                PieChartSectionData(
                                  value: widget.plan.carbsPercent,
                                  color: Colors.green,
                                  title: '${widget.plan.carbsPercent.toInt()}%',
                                  radius: 20,
                                  titleStyle: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                PieChartSectionData(
                                  value: widget.plan.fatPercent,
                                  color: Colors.amber,
                                  title: '${widget.plan.fatPercent.toInt()}%',
                                  radius: 20,
                                  titleStyle: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              buildMacroLegend(
                                'Protein',
                                Colors.blueAccent,
                                widget.plan.proteinPercent,
                              ),
                              const SizedBox(height: 12),
                              buildMacroLegend(
                                'Carbs',
                                Colors.green,
                                widget.plan.carbsPercent,
                              ),
                              const SizedBox(height: 12),
                              buildMacroLegend(
                                'Fat',
                                Colors.amber,
                                widget.plan.fatPercent,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Goal: ${widget.plan.dailyCalories} kcal',
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: widget.plan.themeColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ).animate().fade(delay: 600.ms).scale(curve: Curves.easeOutBack),
                  const SizedBox(height: 8),

                  const Text(
                    'Sample Daily Menu',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ).animate().fade(delay: 700.ms).slideY(begin: 0.1),
                  const SizedBox(height: 8),

                  // Meals List
                  ...List.generate(widget.plan.dailyMeals.length, (index) {
                    final meal = widget.plan.dailyMeals[index];
                    return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: getMealColor(
                                    meal.type,
                                  ).withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Icon(
                                  getMealIcon(meal.type),
                                  color: getMealColor(meal.type),
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          meal.time,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: getMealColor(meal.type),
                                          ),
                                        ),
                                        Text(
                                          '${meal.calories} kcal',
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      meal.mealName,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      meal.description,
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
                        )
                        .animate()
                        .fade(delay: (800 + (index * 100)).ms)
                        .slideX(begin: 0.1);
                  }),
                  const SizedBox(height: 100), // Padding for FAB
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: () {
              // Return the plan ID to active it
              Navigator.pop(context, widget.plan.id);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: widget.plan.themeColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              elevation: 8,
              shadowColor: widget.plan.themeColor.withValues(alpha: 0.5),
            ),
            child: const Text(
              'Activate This Plan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1.0,
              ),
            ),
          ),
        ).animate().fade(delay: 1200.ms).slideY(begin: 0.5),
      ),
    );
  }

  Widget buildMacroLegend(String label, Color color, double percentage) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Text(
            '$label (${percentage.toInt()}%)',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
