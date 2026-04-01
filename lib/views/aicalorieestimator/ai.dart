import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_markdown/flutter_markdown.dart';

class AICalorieEstimatorScreen extends StatefulWidget {
  const AICalorieEstimatorScreen({super.key});

  @override
  State<AICalorieEstimatorScreen> createState() => _AICalorieEstimatorScreenState();
}

class _AICalorieEstimatorScreenState extends State<AICalorieEstimatorScreen> {
  final _foodInputController = TextEditingController();
  bool _isLoading = false;
  String _calorieResponse = '';

  final String _geminiApiKey = 'AIzaSyDM7ud5iYdg1MR_8OJe_Tc71ktLt878haM';

  final List<String> _suggestions = [
    '2 eggs + bread + tea',
    'chicken rice bowl with vegetables',
    'oatmeal with banana and honey',
    'grilled salmon with quinoa',
    'vegetable stir-fry with tofu',
    'peanut butter sandwich with milk',
  ];

  @override
  void dispose() {
    _foodInputController.dispose();
    super.dispose();
  }

  Future<void> _estimateCalories() async {
    if (_foodInputController.text.trim().isEmpty) {
      _showErrorSnackBar('Please enter the food items');
      return;
    }

    setState(() {
      _isLoading = true;
      _calorieResponse = '';
    });

    try {
      final foodText = _foodInputController.text.trim();

      final prompt = '''
You are a professional nutritionist and calorie estimation expert. Analyze the following food items and provide a detailed calorie breakdown:

**Food Items:** $foodText

Please provide a comprehensive analysis with the following structure:

# 🍽️ CALORIE ESTIMATION SUMMARY

## 📊 TOTAL CALORIES
**Overall Estimate:** [Total calories for the entire meal]

## 📋 ITEMIZED BREAKDOWN

For each food item, provide:

### [Food Item Name]
- **Serving Size:** [Estimated standard serving]
- **Calories:** [kcal]
- **Protein:** [g]
- **Carbohydrates:** [g]
- **Fat:** [g]
- **Fiber:** [g] (if applicable)
- **Sugar:** [g] (if applicable)

### [Next Food Item Name]
[Repeat for each item]

## 📈 MACRONUTRIENT DISTRIBUTION
- **Total Protein:** [g] ([%] of total calories)
- **Total Carbs:** [g] ([%] of total calories)
- **Total Fat:** [g] ([%] of total calories)
- **Fiber:** [g]
- **Net Carbs:** [g] (Total Carbs - Fiber)

## 🏷️ MEAL CLASSIFICATION
- **Meal Type:** [Breakfast/Lunch/Dinner/Snack]
- **Calorie Density:** [Low/Medium/High]
- **Nutritional Balance:** [Poor/Good/Excellent]

## 💡 NUTRITIONAL INSIGHTS
- **Strengths:** [What's good about this meal]
- **Considerations:** [What could be improved]
- **Health Tips:** [Suggestions for healthier alternatives or additions]

## 🔄 VARIATIONS
- **Lower Calorie Option:** [How to reduce calories]
- **Higher Protein Option:** [How to increase protein]
- **Vegetarian/Vegan Alternative:** [If applicable]

## ⚡ QUICK NUTRITION SCORE
- **Protein Quality:** ⭐[X]/5
- **Healthy Fats:** ⭐[X]/5
- **Complex Carbs:** ⭐[X]/5
- **Fiber Content:** ⭐[X]/5
- **Vitamin Density:** ⭐[X]/5
- **Overall Score:** ⭐[X]/5

## 📝 ADDITIONAL NOTES
- [Any relevant information about portion sizes, cooking methods, etc.]
- [Suggestions for completing the meal if it seems incomplete]

Please ensure all estimates are based on standard nutritional databases. Use emojis throughout for better visual appeal. If any item is unclear, make reasonable assumptions based on common preparations.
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
          "temperature": 0.3,
          "maxOutputTokens": 2048,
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
          _calorieResponse = cleanText;
        });
      } else {
        throw Exception('Failed to estimate calories: ${response.statusCode}');
      }
    } catch (e) {
      _showErrorSnackBar('Error estimating calories: $e');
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

  void _useSuggestion(String suggestion) {
    setState(() {
      _foodInputController.text = suggestion;
      _calorieResponse = '';
    });
  }

  void _clearInput() {
    setState(() {
      _foodInputController.clear();
      _calorieResponse = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AI Calorie Estimator',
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
          if (_calorieResponse.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: _clearInput,
              tooltip: 'New Estimation',
            ),
        ],
      ),
      body: Container(
        color: Colors.white,
        child: Column(
          children: [
            // Input Section
            if (_calorieResponse.isEmpty)
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'What did you eat?',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Enter the food items with quantities',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Food Input Field
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: TextField(
                          controller: _foodInputController,
                          maxLines: 3,
                          decoration: InputDecoration(
                            hintText: 'e.g., 2 eggs + bread + tea\nor\nchicken rice with vegetables',
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Icon(Icons.fastfood, color: Colors.orange.shade400),
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.all(16),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _estimateCalories,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange.shade600,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 0,
                              ),
                              child: const Text(
                                'Estimate Calories',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: IconButton(
                              onPressed: _clearInput,
                              icon: const Icon(Icons.clear),
                              color: Colors.grey.shade700,
                              iconSize: 20,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Suggestions Section
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.lightbulb, size: 18, color: Colors.amber.shade700),
                              const SizedBox(width: 8),
                              Text(
                                'Quick Suggestions',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.grey.shade800,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _suggestions.map((suggestion) {
                              return GestureDetector(
                                onTap: () => _useSuggestion(suggestion),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.orange.shade50,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: Colors.orange.shade200),
                                  ),
                                  child: Text(
                                    suggestion,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.orange.shade800,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Info Card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.blue.shade100),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.info_outline, color: Colors.blue.shade700, size: 20),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Include quantities for more accurate estimates (e.g., "2 eggs", "1 cup rice", "100g chicken")',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.blue.shade900,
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
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.orange.shade600),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Calculating calories...',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            // Results Section
            if (_calorieResponse.isNotEmpty && !_isLoading)
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header with input summary
                      Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.orange.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.orange.shade200),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.restaurant,
                                color: Colors.orange.shade700,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Your Input:',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                  Text(
                                    _foodInputController.text,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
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
                              color: Colors.orange.withAlpha(25),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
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
                                    color: Colors.orange.withAlpha(25),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    Icons.calculate,
                                    color: Colors.orange.shade700,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Expanded(
                                  child: Text(
                                    'Calorie Breakdown',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            MarkdownBody(
                              data: _calorieResponse,
                              styleSheet: MarkdownStyleSheet(
                                h1: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange.shade800,
                                ),
                                h2: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.orange.shade700,
                                ),
                                h3: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.blue.shade700,
                                ),
                                h4: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.green.shade700,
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
                                em: TextStyle(
                                  fontStyle: FontStyle.italic,
                                  color: Colors.grey.shade700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Try Again Button
                      Center(
                        child: TextButton.icon(
                          onPressed: _clearInput,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Estimate Another Meal'),
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.orange.shade700,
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
    );
  }
}