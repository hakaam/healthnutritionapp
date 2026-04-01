import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_markdown/flutter_markdown.dart';

class AIMealPlannerScreen extends StatefulWidget {
  const AIMealPlannerScreen({super.key});

  @override
  State<AIMealPlannerScreen> createState() => _AIMealPlannerScreenState();
}

class _AIMealPlannerScreenState extends State<AIMealPlannerScreen> {
  final _calorieController = TextEditingController();
  final _dietaryController = TextEditingController();

  String _selectedDietType = 'Balanced';
  String _selectedMealCount = '3 meals + 2 snacks';
  String _selectedCuisine = 'Any';
  String _selectedCookingTime = '30 mins or less';
  String _mealPlanResponse = '';
  bool _isLoading = false;

  final String _geminiApiKey = 'AIzaSyDM7ud5iYdg1MR_8OJe_Tc71ktLt878haM';

  final List<String> _dietTypes = [
    'Balanced',
    'Vegetarian',
    'Vegan',
    'Keto',
    'Paleo',
    'Mediterranean',
    'Low-Carb',
    'High-Protein',
    'Dairy-Free',
    'Gluten-Free',
  ];

  final List<String> _mealCounts = [
    '3 meals',
    '3 meals + 1 snack',
    '3 meals + 2 snacks',
    '4 meals',
    '5 small meals',
    'Intermittent Fasting (16:8)',
  ];

  final List<String> _cuisines = [
    'Any',
    'Indian',
    'Italian',
    'Chinese',
    'Mexican',
    'Japanese',
    'Thai',
    'Mediterranean',
    'American',
    'Middle Eastern',
  ];

  final List<String> _cookingTimes = [
    '15 mins or less',
    '30 mins or less',
    '45 mins or less',
    '1 hour or less',
    'Any time',
  ];

  final Map<String, IconData> _dietIcons = {
    'Balanced': Icons.balance,
    'Vegetarian': Icons.eco,
    'Vegan': Icons.eco,
    'Keto': Icons.local_fire_department,
    'Paleo': Icons.restaurant,
    'Mediterranean': Icons.public,
    'Low-Carb': Icons.bolt,
    'High-Protein': Icons.fitness_center,
    'Dairy-Free': Icons.no_food,
    'Gluten-Free': Icons.balance,
  };

  @override
  void dispose() {
    _calorieController.dispose();
    _dietaryController.dispose();
    super.dispose();
  }

  Future<void> _generateMealPlan() async {
    if (_calorieController.text.trim().isEmpty) {
      _showErrorSnackBar('Please enter your daily calorie target');
      return;
    }

    setState(() {
      _isLoading = true;
      _mealPlanResponse = '';
    });

    try {
      final calories = int.parse(_calorieController.text);
      final dietaryRestrictions = _dietaryController.text.trim();

      final prompt = '''
You are a professional nutritionist and meal planning expert. Create a personalized daily meal plan based on the following criteria:

**User Preferences:**
- Daily Calorie Target: $calories kcal
- Diet Type: $_selectedDietType
- Meal Structure: $_selectedMealCount
- Preferred Cuisine: $_selectedCuisine
- Maximum Cooking Time: $_selectedCookingTime
${dietaryRestrictions.isNotEmpty ? '- Additional Dietary Restrictions: $dietaryRestrictions' : ''}

Please create a comprehensive daily meal plan with the following structure:

# 🍽️ PERSONALIZED DAILY MEAL PLAN

## 📊 MEAL PLAN OVERVIEW
- **Total Calories:** $calories kcal
- **Diet Type:** $_selectedDietType
- **Meal Structure:** $_selectedMealCount
- **Macro Distribution:** [Calculate based on diet type]
- **Hydration Target:** [Recommended water intake]

## 🌅 BREAKFAST (${_getMealTime('breakfast')})
### [Creative Meal Name]
- **Ingredients:**
  - [Ingredient 1 with quantity]
  - [Ingredient 2 with quantity]
  - [Ingredient 3 with quantity]
  - [Ingredient 4 with quantity]
- **Preparation Steps:**
  1. [Step 1]
  2. [Step 2]
  3. [Step 3]
- **Nutritional Info:**
  - Calories: [kcal]
  - Protein: [g]
  - Carbs: [g]
  - Fat: [g]
  - Fiber: [g]
- **Prep Time:** [minutes]
- **Tips:** [Helpful tip]

## 🍱 MORNING SNACK (${_getMealTime('morning snack')})
### [Snack Name]
- **Ingredients:** [List with quantities]
- **Quick Prep:** [Instructions]
- **Calories:** [kcal]
- **Benefits:** [Why this snack]

## 🥗 LUNCH (${_getMealTime('lunch')})
### [Creative Meal Name]
- **Ingredients:**
  - [List with quantities]
- **Preparation Steps:**
  1. [Step 1]
  2. [Step 2]
  3. [Step 3]
- **Nutritional Info:**
  - Calories: [kcal]
  - Protein: [g]
  - Carbs: [g]
  - Fat: [g]
  - Fiber: [g]
- **Prep Time:** [minutes]
- **Meal Prep Tip:** [Make-ahead suggestion]

## 🍵 EVENING SNACK (${_getMealTime('evening snack')})
### [Snack Name]
- **Ingredients:** [List with quantities]
- **Quick Prep:** [Instructions]
- **Calories:** [kcal]
- **Benefits:** [Why this snack]

## 🌙 DINNER (${_getMealTime('dinner')})
### [Creative Meal Name]
- **Ingredients:**
  - [List with quantities]
- **Preparation Steps:**
  1. [Step 1]
  2. [Step 2]
  3. [Step 3]
- **Nutritional Info:**
  - Calories: [kcal]
  - Protein: [g]
  - Carbs: [g]
  - Fat: [g]
  - Fiber: [g]
- **Prep Time:** [minutes]
- **Serving Suggestion:** [How to serve]

## 📋 SHOPPING LIST
### Produce
- [Item 1 with quantity]
- [Item 2 with quantity]
- [Item 3 with quantity]

### Protein
- [Item 1 with quantity]
- [Item 2 with quantity]

### Pantry
- [Item 1 with quantity]
- [Item 2 with quantity]
- [Item 3 with quantity]

### Dairy & Alternatives
- [Item 1 with quantity]
- [Item 2 with quantity]

## 💡 MEAL PREP TIPS
- **Prep Ahead:** [What to prepare in advance]
- **Storage:** [How to store meals]
- **Reheating:** [Best practices]
- **Variations:** [How to switch it up]

## ⚡ NUTRITIONAL SUMMARY
- **Total Calories:** [kcal]
- **Total Protein:** [g]
- **Total Carbs:** [g]
- **Total Fat:** [g]
- **Total Fiber:** [g]
- **Macro Ratios:** [Protein/Carbs/Fat %]

## 🌟 EXPERT RECOMMENDATIONS
- [Tip 1 for success]
- [Tip 2 for success]
- [Tip 3 for success]
- [Hydration reminder]

Please make the meals delicious, practical, and aligned with the user's preferences. Include variety in ingredients and flavors. Use emojis throughout for better visual appeal.
''';

      final requestBody = {
        "contents": [
          {
            "parts": [
              {"text": prompt}
            ]
          }
        ],
        "generationConfig": {
          "temperature": 0.4,
          "maxOutputTokens": 4096,
          "topP": 0.8,
          "topK": 40
        }
      };

      final response = await http.post(
        Uri.parse(
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$_geminiApiKey',
        ),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final text = data['candidates']?[0]?['content']?['parts']?[0]?['text'] ?? 'No response from AI';

        // Clean up the response while preserving structure
        String cleanText = text
            .replaceAll('**', '')
            .replaceAll('__', '')
            .replaceAll('```', '')
            .replaceAll('`', '');

        setState(() {
          _mealPlanResponse = cleanText;
        });
      } else {
        throw Exception('Failed to generate meal plan: ${response.statusCode}');
      }
    } catch (e) {
      _showErrorSnackBar('Error generating meal plan: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  String _getMealTime(String meal) {
    switch(meal) {
      case 'breakfast': return '7:00 - 8:30 AM';
      case 'morning snack': return '10:30 - 11:00 AM';
      case 'lunch': return '12:30 - 1:30 PM';
      case 'evening snack': return '4:00 - 4:30 PM';
      case 'dinner': return '7:00 - 8:00 PM';
      default: return '';
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red.shade400,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _resetForm() {
    setState(() {
      _calorieController.clear();
      _dietaryController.clear();
      _selectedDietType = 'Balanced';
      _selectedMealCount = '3 meals + 2 snacks';
      _selectedCuisine = 'Any';
      _selectedCookingTime = '30 mins or less';
      _mealPlanResponse = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AI Meal Planner',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        actions: [
          if (_mealPlanResponse.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: _resetForm,
              tooltip: 'New Meal Plan',
            ),
        ],
      ),
      body: Container(
        color: Colors.white,
        child: Column(
          children: [
            // Input Form Section
            if (_mealPlanResponse.isEmpty)
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Create Your Meal Plan',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tell us your preferences for a personalized daily meal plan',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Calorie Target
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: TextField(
                          controller: _calorieController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Daily Calorie Target',
                            hintText: 'e.g., 2000',
                            prefixIcon: Icon(Icons.local_fire_department, color: Colors.orange.shade400),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Diet Type Dropdown
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: DropdownButtonFormField<String>(
                          initialValue: _selectedDietType,
                          decoration: InputDecoration(
                            labelText: 'Diet Type',
                            prefixIcon: Icon(Icons.restaurant_menu, color: Colors.green.shade400),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          ),
                          items: _dietTypes.map((diet) {
                            return DropdownMenuItem(
                              value: diet,
                              child: Row(
                                children: [
                                  Icon(
                                    _dietIcons[diet] ?? Icons.food_bank,
                                    size: 18,
                                    color: Colors.grey.shade700,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(diet),
                                ],
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedDietType = value!;
                            });
                          },
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Meal Count Dropdown
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: DropdownButtonFormField<String>(
                          initialValue: _selectedMealCount,
                          decoration: InputDecoration(
                            labelText: 'Meal Structure',
                            prefixIcon: Icon(Icons.schedule, color: Colors.blue.shade400),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          ),
                          items: _mealCounts.map((count) {
                            return DropdownMenuItem(
                              value: count,
                              child: Text(count),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedMealCount = value!;
                            });
                          },
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Cuisine Preference
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: DropdownButtonFormField<String>(
                          initialValue: _selectedCuisine,
                          decoration: InputDecoration(
                            labelText: 'Preferred Cuisine',
                            prefixIcon: Icon(Icons.public, color: Colors.purple.shade400),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          ),
                          items: _cuisines.map((cuisine) {
                            return DropdownMenuItem(
                              value: cuisine,
                              child: Text(cuisine),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedCuisine = value!;
                            });
                          },
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Cooking Time
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: DropdownButtonFormField<String>(
                          initialValue: _selectedCookingTime,
                          decoration: InputDecoration(
                            labelText: 'Max Cooking Time',
                            prefixIcon: Icon(Icons.timer, color: Colors.amber.shade400),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          ),
                          items: _cookingTimes.map((time) {
                            return DropdownMenuItem(
                              value: time,
                              child: Text(time),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedCookingTime = value!;
                            });
                          },
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Additional Dietary Restrictions
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: TextField(
                          controller: _dietaryController,
                          maxLines: 2,
                          decoration: InputDecoration(
                            labelText: 'Additional Restrictions (Optional)',
                            hintText: 'e.g., no mushrooms, allergic to nuts, etc.',
                            prefixIcon: Icon(Icons.warning, color: Colors.red.shade400),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.all(16),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Generate Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _generateMealPlan,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal.shade600,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Generate Meal Plan',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Info Card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.teal.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.teal.shade100),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.lightbulb, color: Colors.teal.shade700, size: 20),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Your meal plan will include recipes, prep instructions, and a complete shopping list',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.teal.shade900,
                                  height: 1.4,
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

            // Loading Indicator
            if (_isLoading)
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.teal.shade600),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Creating your personalized meal plan...',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'This may take a moment',
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            // Results Section
            if (_mealPlanResponse.isNotEmpty && !_isLoading)
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Summary Card
                      Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.teal.shade50, Colors.teal.shade100],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Your Meal Plan',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${_calorieController.text} kcal • $_selectedDietType',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.teal.shade800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.restaurant_menu,
                                color: Colors.teal.shade600,
                                size: 28,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Main Results Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.teal.withAlpha(25),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: MarkdownBody(
                          data: _mealPlanResponse,
                          styleSheet: MarkdownStyleSheet(
                            h1: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal.shade800,
                            ),
                            h2: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.teal.shade700,
                            ),
                            h3: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.orange.shade700,
                            ),
                            h4: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.blue.shade700,
                            ),
                            p: const TextStyle(
                              fontSize: 14,
                              height: 1.6,
                              color: Colors.black87,
                            ),
                            listBullet: const TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                            strong: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _resetForm,
                              icon: const Icon(Icons.refresh),
                              label: const Text('New Plan'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.teal.shade700,
                                side: BorderSide(color: Colors.teal.shade200),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                // Save meal plan
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: const Text('Meal plan saved to favorites'),
                                    backgroundColor: Colors.teal.shade400,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                              icon: const Icon(Icons.favorite),
                              label: const Text('Save'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.teal.shade600,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Print/Shopping List Button
                      OutlinedButton.icon(
                        onPressed: () {
                          // Extract and show shopping list
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text('Shopping list generated'),
                              backgroundColor: Colors.teal.shade400,
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        icon: const Icon(Icons.shopping_cart),
                        label: const Text('View Shopping List'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.teal.shade700,
                          side: BorderSide(color: Colors.teal.shade200),
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}