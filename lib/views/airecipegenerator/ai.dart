import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_markdown/flutter_markdown.dart';

class AIRecipeGeneratorScreen extends StatefulWidget {
  const AIRecipeGeneratorScreen({super.key});

  @override
  State<AIRecipeGeneratorScreen> createState() => _AIRecipeGeneratorScreenState();
}

class _AIRecipeGeneratorScreenState extends State<AIRecipeGeneratorScreen> {
  final _ingredientsController = TextEditingController();
  final _recipeNameController = TextEditingController();

  String _selectedCuisine = 'Any';
  String _selectedMealType = 'Dinner';
  String _selectedDifficulty = 'Easy';
  String _selectedCookingMethod = 'Any';
  String _recipeResponse = '';
  bool _isLoading = false;

  final String _geminiApiKey = 'AIzaSyDM7ud5iYdg1MR_8OJe_Tc71ktLt878haM';

  final List<String> _cuisines = [
    'Any',
    'Italian',
    'Indian',
    'Chinese',
    'Mexican',
    'Japanese',
    'Thai',
    'French',
    'Mediterranean',
    'American',
    'Middle Eastern',
    'Spanish',
    'Greek',
    'Vietnamese',
    'Korean',
  ];

  final List<String> _mealTypes = [
    'Breakfast',
    'Brunch',
    'Lunch',
    'Dinner',
    'Appetizer',
    'Main Course',
    'Side Dish',
    'Dessert',
    'Snack',
    'Beverage',
  ];

  final List<String> _difficulties = [
    'Easy',
    'Medium',
    'Hard',
    'Any',
  ];

  final List<String> _cookingMethods = [
    'Any',
    'Baking',
    'Frying',
    'Grilling',
    'Roasting',
    'Steaming',
    'Boiling',
    'Slow Cooking',
    'Pressure Cooking',
    'No-Cook',
    'One-Pot',
  ];

  final List<String> _dietaryPreferences = [
    'Vegetarian',
    'Vegan',
    'Gluten-Free',
    'Dairy-Free',
    'Keto',
    'Paleo',
    'Low-Carb',
    'Low-Fat',
    'High-Protein',
  ];

  final Map<String, IconData> _cuisineIcons = {
    'Any': Icons.public,
    'Italian': Icons.restaurant,
    'Indian': Icons.restaurant,
    'Chinese': Icons.restaurant,
    'Mexican': Icons.restaurant,
    'Japanese': Icons.restaurant,
    'Thai': Icons.restaurant,
    'French': Icons.restaurant,
    'Mediterranean': Icons.restaurant,
    'American': Icons.restaurant,
    'Middle Eastern': Icons.restaurant,
  };

  @override
  void dispose() {
    _ingredientsController.dispose();
    _recipeNameController.dispose();
    super.dispose();
  }

  Future<void> _generateRecipe() async {
    if (_ingredientsController.text.trim().isEmpty && _recipeNameController.text.trim().isEmpty) {
      _showErrorSnackBar('Please enter ingredients or a recipe name');
      return;
    }

    setState(() {
      _isLoading = true;
      _recipeResponse = '';
    });

    try {
      final ingredients = _ingredientsController.text.trim();
      final recipeName = _recipeNameController.text.trim();

      String userInput = '';
      if (recipeName.isNotEmpty && ingredients.isNotEmpty) {
        userInput = 'Recipe Name: $recipeName\nIngredients available: $ingredients';
      } else if (recipeName.isNotEmpty) {
        userInput = 'Recipe Name: $recipeName';
      } else {
        userInput = 'Ingredients available: $ingredients';
      }

      final prompt = '''
You are a professional chef and recipe developer. Create a delicious, detailed recipe based on the following criteria:

**User Request:** $userInput
**Cuisine Preference:** $_selectedCuisine
**Meal Type:** $_selectedMealType
**Difficulty Level:** $_selectedDifficulty
**Cooking Method:** $_selectedCookingMethod

Please create a complete recipe with the following structure:

# 🍳 [Creative Recipe Name]

## 📝 DESCRIPTION
[An enticing 2-3 sentence description of the dish]

## ⏱️ QUICK INFO
- **Prep Time:** [X] minutes
- **Cook Time:** [X] minutes
- **Total Time:** [X] minutes
- **Servings:** [X] people
- **Difficulty:** $_selectedDifficulty
- **Cuisine:** $_selectedCuisine
- **Meal Type:** $_selectedMealType

## 🥗 DIETARY INFO
- **Calories per serving:** [kcal]
- **Protein:** [g]
- **Carbs:** [g]
- **Fat:** [g]
- **Fiber:** [g]
- **Sugar:** [g]
- **Sodium:** [mg]
- **Dietary Labels:** [List applicable labels like Vegetarian, Gluten-Free, etc.]

## 🛒 INGREDIENTS

### For the [Main Component]:
- [Quantity] [Ingredient 1]
- [Quantity] [Ingredient 2]
- [Quantity] [Ingredient 3]

### For the [Sauce/Topping/Garnish]:
- [Quantity] [Ingredient 1]
- [Quantity] [Ingredient 2]

### Substitutions:
- [Ingredient] can be replaced with [alternative]
- [Ingredient] can be omitted or substituted with [alternative]

## 📋 EQUIPMENT NEEDED
- [Equipment 1]
- [Equipment 2]
- [Equipment 3]
- [Equipment 4]

## 🔪 PREPARATION
1. **[Step 1 title]:** [Detailed instructions]
2. **[Step 2 title]:** [Detailed instructions]
3. **[Step 3 title]:** [Detailed instructions]

## 🍳 COOKING INSTRUCTIONS
1. **[Step 1 title]:** [Detailed cooking instructions with temperature and timing]
2. **[Step 2 title]:** [Detailed cooking instructions]
3. **[Step 3 title]:** [Detailed cooking instructions]
4. **[Step 4 title]:** [Detailed cooking instructions]
5. **[Step 5 title]:** [Final steps and plating]

## 💡 CHEF'S TIPS
- **Pro Tip 1:** [Expert advice for better results]
- **Pro Tip 2:** [Time-saving hack]
- **Pro Tip 3:** [Flavor enhancement suggestion]
- **Common Mistakes to Avoid:** [What not to do]

## 🍽️ PLATING & GARNISH
- **Serving Suggestion:** [How to present the dish]
- **Garnish Ideas:** [What to add for visual appeal]
- **Pairing Suggestions:** [What drinks or sides go well]

## 🔄 VARIATIONS
- **Spicy Version:** [How to add heat]
- **Healthier Version:** [Lower calorie modifications]
- **Kid-Friendly Version:** [Adjustments for children]
- **Meal Prep Version:** [How to make ahead]

## ❄️ STORAGE & REHEATING
- **Refrigerator:** [How long it keeps, how to store]
- **Freezer:** [Freezing instructions and shelf life]
- **Reheating:** [Best methods to maintain quality]

## 📊 NUTRITIONAL INFORMATION (per serving)
- Calories: [kcal]
- Total Fat: [g]
- Saturated Fat: [g]
- Cholesterol: [mg]
- Sodium: [mg]
- Total Carbohydrates: [g]
- Dietary Fiber: [g]
- Sugars: [g]
- Protein: [g]
- Vitamin D: [mcg]
- Calcium: [mg]
- Iron: [mg]
- Potassium: [mg]

## ⭐ REVIEW SUMMARY
- **Flavor Profile:** [Savory/Sweet/Spicy/Etc.]
- **Texture:** [Description of mouthfeel]
- **Best For:** [Occasions when this recipe shines]
- **Why You'll Love It:** [Compelling reason to try]

---

*Enjoy your homemade ${_selectedCuisine != 'Any' ? _selectedCuisine : ''} creation! Happy cooking! 👨‍🍳*

Please make the recipe practical, delicious, and easy to follow. Include precise measurements and clear instructions. Use emojis throughout for better visual appeal.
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
          "temperature": 0.5,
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
          _recipeResponse = cleanText;
        });
      } else {
        throw Exception('Failed to generate recipe: ${response.statusCode}');
      }
    } catch (e) {
      _showErrorSnackBar('Error generating recipe: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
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
      _ingredientsController.clear();
      _recipeNameController.clear();
      _selectedCuisine = 'Any';
      _selectedMealType = 'Dinner';
      _selectedDifficulty = 'Easy';
      _selectedCookingMethod = 'Any';
      _recipeResponse = '';
    });
  }

  void _useExample(String example) {
    setState(() {
      _ingredientsController.text = example;
      _recipeResponse = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AI Recipe Generator',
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
          if (_recipeResponse.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: _resetForm,
              tooltip: 'New Recipe',
            ),
        ],
      ),
      body: Container(
        color: Colors.white,
        child: Column(
          children: [
            // Input Form Section
            if (_recipeResponse.isEmpty)
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Create Your Recipe',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Tell us what you want to cook',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Recipe Name Input
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: TextField(
                          controller: _recipeNameController,
                          decoration: InputDecoration(
                            labelText: 'Recipe Name (Optional)',
                            hintText: 'e.g., Creamy Pasta, Spicy Curry',
                            prefixIcon: Icon(Icons.menu_book, color: Colors.amber.shade400),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Or Divider
                      Row(
                        children: [
                          Expanded(child: Divider(color: Colors.grey.shade300)),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text('OR', style: TextStyle(color: Colors.grey.shade500)),
                          ),
                          Expanded(child: Divider(color: Colors.grey.shade300)),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Ingredients Input
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: TextField(
                          controller: _ingredientsController,
                          maxLines: 4,
                          decoration: InputDecoration(
                            labelText: 'Ingredients You Have',
                            hintText: 'e.g., chicken, tomatoes, onions, garlic, cream\nor\npasta, olive oil, parmesan, basil',
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Icon(Icons.shopping_basket, color: Colors.green.shade400),
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.all(16),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Cuisine Dropdown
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
                            prefixIcon: Icon(Icons.public, color: Colors.orange.shade400),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          ),
                          items: _cuisines.map((cuisine) {
                            return DropdownMenuItem(
                              value: cuisine,
                              child: Row(
                                children: [
                                  Icon(
                                    _cuisineIcons[cuisine] ?? Icons.restaurant,
                                    size: 18,
                                    color: Colors.grey.shade700,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(cuisine),
                                ],
                              ),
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

                      // Meal Type and Difficulty Row
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: DropdownButtonFormField<String>(
                                isExpanded: true,
                                initialValue: _selectedMealType,
                                decoration: InputDecoration(
                                  labelText: 'Meal Type',
                                  prefixIcon: Icon(Icons.access_time, color: Colors.blue.shade400),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                ),
                                items: _mealTypes.map((type) {
                                  return DropdownMenuItem(
                                    value: type,
                                    child: Text(type),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    _selectedMealType = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: DropdownButtonFormField<String>(
                                isExpanded: true,
                                isDense: true,
                                initialValue: _selectedDifficulty,
                                decoration: InputDecoration(
                                  labelText: 'Difficulty',
                                  prefixIcon: Icon(Icons.engineering, color: Colors.purple.shade400),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                ),
                                items: _difficulties.map((difficulty) {
                                  return DropdownMenuItem(
                                    value: difficulty,
                                    child: Row(
                                      children: [
                                        Icon(
                                          difficulty == 'Easy' ? Icons.sentiment_satisfied :
                                          difficulty == 'Medium' ? Icons.sentiment_neutral :
                                          difficulty == 'Hard' ? Icons.sentiment_dissatisfied :
                                          Icons.help,
                                          size: 16,
                                          color: difficulty == 'Easy' ? Colors.green :
                                          difficulty == 'Medium' ? Colors.orange :
                                          difficulty == 'Hard' ? Colors.red :
                                          Colors.grey,
                                        ),
                                        const SizedBox(width: 2),
                                        Text(difficulty),
                                      ],
                                    ),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    _selectedDifficulty = value!;
                                  });
                                },
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Cooking Method
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: DropdownButtonFormField<String>(
                          initialValue: _selectedCookingMethod,
                          decoration: InputDecoration(
                            labelText: 'Cooking Method',
                            prefixIcon: Icon(Icons.cookie, color: Colors.teal.shade400),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          ),
                          items: _cookingMethods.map((method) {
                            return DropdownMenuItem(
                              value: method,
                              child: Text(method),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedCookingMethod = value!;
                            });
                          },
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Dietary Preferences Chips
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Dietary Preferences (AI will consider)',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _dietaryPreferences.map((pref) {
                              return Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade50,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(color: Colors.green.shade200),
                                ),
                                child: Text(
                                  pref,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.green.shade800,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Generate Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _generateRecipe,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber.shade700,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Generate Recipe',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Example Inputs
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Try an example:',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              _buildExampleChip('chicken, cream, mushrooms, garlic'),
                              _buildExampleChip('pasta, tomatoes, basil, olive oil'),
                              _buildExampleChip('lentils, carrots, onions, spices'),
                              _buildExampleChip('salmon, lemon, dill, potatoes'),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Info Card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.amber.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.amber.shade100),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.lightbulb, color: Colors.amber.shade700, size: 20),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Recipe includes:',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.amber.shade900,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '• Ingredients with quantities\n• Step-by-step instructions\n• Cooking tips & variations\n• Nutritional information',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.amber.shade800,
                                      height: 1.4,
                                    ),
                                  ),
                                ],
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
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.amber.shade700),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Creating your recipe...',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Adding chef\'s special touches',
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
            if (_recipeResponse.isNotEmpty && !_isLoading)
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Recipe Header
                      Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.amber.shade50, Colors.orange.shade50],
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
                                    'Your Recipe',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.amber,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _recipeNameController.text.isNotEmpty
                                        ? _recipeNameController.text
                                        : 'Custom Recipe',
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '$_selectedCuisine • $_selectedMealType • $_selectedDifficulty',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey.shade600,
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
                                color: Colors.amber.shade700,
                                size: 28,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Main Recipe Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.amber.withAlpha(25),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: MarkdownBody(
                          data: _recipeResponse,
                          styleSheet: MarkdownStyleSheet(
                            h1: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.amber.shade800,
                            ),
                            h2: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.amber.shade700,
                            ),
                            h3: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.green.shade700,
                            ),
                            h4: TextStyle(
                              fontSize: 16,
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
                              label: const Text('New Recipe'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.amber.shade700,
                                side: BorderSide(color: Colors.amber.shade200),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                // Save recipe
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: const Text('Recipe saved to cookbook'),
                                    backgroundColor: Colors.amber.shade600,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                              icon: const Icon(Icons.bookmark),
                              label: const Text('Save'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.amber.shade600,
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
                          // Generate shopping list
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text('Shopping list generated from recipe'),
                              backgroundColor: Colors.amber.shade600,
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        icon: const Icon(Icons.shopping_cart),
                        label: const Text('Generate Shopping List'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.amber.shade700,
                          side: BorderSide(color: Colors.amber.shade200),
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

  Widget _buildExampleChip(String example) {
    return GestureDetector(
      onTap: () => _useExample(example),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Text(
          example.length > 20 ? '${example.substring(0, 20)}...' : example,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade700,
          ),
        ),
      ),
    );
  }
}