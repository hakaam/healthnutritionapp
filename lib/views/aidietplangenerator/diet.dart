import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_markdown/flutter_markdown.dart';

class AIDietPlanScreen extends StatefulWidget {
  const AIDietPlanScreen({super.key});

  @override
  State<AIDietPlanScreen> createState() => _AIDietPlanScreenState();
}

class _AIDietPlanScreenState extends State<AIDietPlanScreen> {
  final _formKey = GlobalKey<FormState>();
  final _ageController = TextEditingController();
  final _weightController = TextEditingController();
  String _selectedGoal = 'Weight Loss';
  bool _isLoading = false;
  String _dietPlanResponse = '';

  final String _geminiApiKey = 'AIzaSyDM7ud5iYdg1MR_8OJe_Tc71ktLt878haM';

  final List<String> _goals = [
    'Weight Loss',
    'Weight Gain',
    'Muscle Building',
    'Maintenance',
    'Healthy Eating',
    'Athletic Performance',
  ];

  final Map<String, IconData> _goalIcons = {
    'Weight Loss': Icons.fitness_center,
    'Weight Gain': Icons.arrow_upward,
    'Muscle Building': Icons.fitness_center,
    'Maintenance': Icons.balance,
    'Healthy Eating': Icons.health_and_safety,
    'Athletic Performance': Icons.directions_run,
  };

  @override
  void dispose() {
    _ageController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  Future<void> _generateDietPlan() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
        _dietPlanResponse = '';
      });

      try {
        final age = int.parse(_ageController.text);
        final weight = double.parse(_weightController.text);

        final prompt = '''
You are a professional nutritionist and diet planner. Create a comprehensive 7-day diet plan for a person with the following details:

**User Profile:**
- Age: $age years
- Weight: $weight kg
- Goal: $_selectedGoal

Please create a detailed weekly diet plan with the following structure:

# 🎯 PERSONALIZED DIET PLAN
**Based on:** $_selectedGoal Goal
**Daily Calorie Target:** [Calculate appropriate calories based on weight and goal]
**Macro Distribution:** [Protein/Carbs/Fats ratio]

# 📋 WEEKLY MEAL PLAN

## DAY 1 - [Day name with theme, e.g., "Energizing Monday"]

### 🌅 Early Morning (6:00-7:00 AM)
- **Option 1:** [Meal with portion size]
- **Option 2:** [Alternative option]
- *Benefits:* [Why this meal]

### 🍳 Breakfast (8:00-9:00 AM)
- **Option 1:** [Meal with portion size]
- **Option 2:** [Alternative option]
- *Calories:* [Approx calories]
- *Protein:* [g] | *Carbs:* [g] | *Fats:* [g]

### ☕ Mid-Morning Snack (11:00 AM)
- **Option 1:** [Snack with portion]
- **Option 2:** [Alternative]
- *Benefits:* [Energy boost explanation]

### 🍱 Lunch (1:00-2:00 PM)
- **Option 1:** [Complete meal with portions]
- **Option 2:** [Alternative option]
- *Calories:* [Approx calories]
- *Protein:* [g] | *Carbs:* [g] | *Fats:* [g]

### 🍵 Evening Snack (4:00-5:00 PM)
- **Option 1:** [Healthy snack]
- **Option 2:** [Alternative]
- *Purpose:* [Why this timing]

### 🌙 Dinner (7:00-8:00 PM)
- **Option 1:** [Light but nutritious meal]
- **Option 2:** [Alternative option]
- *Calories:* [Approx calories]
- *Protein:* [g] | *Carbs:* [g] | *Fats:* [g]

### 🌃 Bedtime (Optional, 10:00 PM)
- **Option:** [If needed]
- *Benefits:* [How it helps]

[Repeat similar structure for all 7 days with appropriate variations]

# 💧 HYDRATION GUIDELINES
- **Daily Water Intake:** [Recommended amount]
- **Best Times to Drink:** [Timing suggestions]
- **Other Fluids:** [Healthy alternatives]

# 🥗 GROCERY SHOPPING LIST
- **Proteins:** [List with quantities]
- **Vegetables:** [Seasonal suggestions]
- **Fruits:** [Recommended fruits]
- **Grains:** [Types and quantities]
- **Healthy Fats:** [Sources]
- **Dairy/Alternatives:** [Options]
- **Herbs & Spices:** [For flavor without calories]

# 💪 TIPS FOR SUCCESS
- **Meal Prep Suggestions:** [How to prepare in advance]
- **Eating Out Guide:** [How to stick to plan at restaurants]
- **Hunger Management:** [Strategies for cravings]
- **Progress Tracking:** [What to monitor]
- **Adjustments:** [When and how to modify]

# ⚠️ IMPORTANT NOTES
- Listen to your body's hunger/fullness cues
- Adjust portions based on activity level
- Consult healthcare provider before starting
- Stay consistent but flexible

Please make the plan practical, delicious, and sustainable. Include variety to prevent boredom. Use emojis throughout for better visual appeal.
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
              .replaceAll('**', '') // Remove bold markers but keep the text
              .replaceAll('__', '') // Remove underline markers
              .replaceAll('```', '') // Remove code blocks
              .replaceAll('`', ''); // Remove inline code

          setState(() {
            _dietPlanResponse = cleanText;
          });
        } else {
          throw Exception('Failed to generate diet plan: ${response.statusCode}');
        }
      } catch (e) {
        _showErrorSnackBar('Error generating diet plan: $e');
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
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
      _ageController.clear();
      _weightController.clear();
      _selectedGoal = 'Weight Loss';
      _dietPlanResponse = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AI Diet Plan Generator',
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
          if (_dietPlanResponse.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: _resetForm,
              tooltip: 'New Diet Plan',
            ),
        ],
      ),
      body: Container(
        color: Colors.white,
        child: Column(
          children: [
            // Input Form Section
            if (_dietPlanResponse.isEmpty)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withAlpha(25),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Enter Your Details',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Age Input
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: TextFormField(
                          controller: _ageController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Age',
                            hintText: 'Enter your age',
                            prefixIcon: Icon(Icons.cake, color: Colors.blue.shade400),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your age';
                            }
                            final age = int.tryParse(value);
                            if (age == null || age < 1 || age > 120) {
                              return 'Please enter a valid age (1-120)';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Weight Input
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: TextFormField(
                          controller: _weightController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Weight (kg)',
                            hintText: 'Enter your weight in kg',
                            prefixIcon: Icon(Icons.monitor_weight, color: Colors.green.shade400),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your weight';
                            }
                            final weight = double.tryParse(value);
                            if (weight == null || weight < 20 || weight > 300) {
                              return 'Please enter a valid weight (20-300 kg)';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Goal Selection
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: DropdownButtonFormField<String>(
                          initialValue: _selectedGoal,
                          decoration: InputDecoration(
                            labelText: 'Your Goal',
                            prefixIcon: Icon(Icons.flag, color: Colors.orange.shade400),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          ),
                          items: _goals.map((goal) {
                            return DropdownMenuItem(
                              value: goal,
                              child: Row(
                                children: [
                                  Icon(
                                    _goalIcons[goal],
                                    size: 18,
                                    color: Colors.grey.shade700,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(goal),
                                ],
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              _selectedGoal = value!;
                            });
                          },
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Generate Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _generateDietPlan,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green.shade600,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Generate Diet Plan',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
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
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.green.shade600),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Creating your personalized diet plan...',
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
            if (_dietPlanResponse.isNotEmpty && !_isLoading)
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.withAlpha(25),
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
                                color: Colors.green.withAlpha(25),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                Icons.restaurant_menu,
                                color: Colors.green.shade700,
                                size: 24,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Your Weekly Diet Plan',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Based on: $_selectedGoal',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        MarkdownBody(
                          data: _dietPlanResponse,
                          styleSheet: MarkdownStyleSheet(
                            h1: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.green.shade800,
                            ),
                            h2: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Colors.green.shade700,
                            ),
                            h3: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.blue.shade700,
                            ),
                            h4: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.orange.shade700,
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
                        const SizedBox(height: 20),
                        // Download/Save Button
                        Center(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              // Add functionality to save/share diet plan
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: const Text('Diet plan saved!'),
                                  backgroundColor: Colors.green.shade400,
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            },
                            icon: const Icon(Icons.save),
                            label: const Text('Save Diet Plan'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.green.shade700,
                              side: BorderSide(color: Colors.green.shade200),
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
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