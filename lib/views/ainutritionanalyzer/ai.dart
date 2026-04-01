import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_markdown/flutter_markdown.dart';

class AINutritionAnalyzerScreen extends StatefulWidget {
  const AINutritionAnalyzerScreen({super.key});

  @override
  State<AINutritionAnalyzerScreen> createState() => _AINutritionAnalyzerScreenState();
}

class _AINutritionAnalyzerScreenState extends State<AINutritionAnalyzerScreen> {
  final _foodDescriptionController = TextEditingController();
  String _analysisResponse = '';
  bool _isLoading = false;

  final String _geminiApiKey = 'AIzaSyDM7ud5iYdg1MR_8OJe_Tc71ktLt878haM';

  final List<String> _recentAnalyses = [];
  final List<String> _suggestedFoods = [
    'Grilled chicken salad with avocado and quinoa',
    'Whole wheat pasta with tomato sauce and vegetables',
    'Greek yogurt with berries and honey',
    'Salmon with roasted sweet potatoes and broccoli',
    'Vegetable stir-fry with tofu and brown rice',
    'Oatmeal with banana, nuts, and cinnamon',
  ];

  @override
  void dispose() {
    _foodDescriptionController.dispose();
    super.dispose();
  }

  Future<void> _analyzeNutrition() async {
    if (_foodDescriptionController.text.trim().isEmpty) {
      _showErrorSnackBar('Please enter a food description');
      return;
    }

    setState(() {
      _isLoading = true;
      _analysisResponse = '';
    });

    try {
      final foodDescription = _foodDescriptionController.text.trim();

      final prompt = '''
You are a professional nutritionist and dietitian. Analyze the following food item/meal and provide a comprehensive nutritional analysis:

**Food/Meal:** $foodDescription

Please provide a detailed analysis with the following structure:

# 🥗 COMPLETE NUTRITIONAL ANALYSIS

## 📊 NUTRITION FACTS PANEL
**Serving Size:** [Standard serving size based on description]

### Per Serving:
- **Calories:** [kcal]
- **Total Fat:** [g]
  - Saturated Fat: [g]
  - Trans Fat: [g]
  - Unsaturated Fat: [g]
- **Cholesterol:** [mg]
- **Sodium:** [mg]
- **Total Carbohydrates:** [g]
  - Dietary Fiber: [g]
  - Sugars: [g]
  - Added Sugars: [g]
- **Protein:** [g]
- **Vitamins & Minerals:**
  - Vitamin D: [mcg/% DV]
  - Calcium: [mg/% DV]
  - Iron: [mg/% DV]
  - Potassium: [mg/% DV]
  - Vitamin A: [% DV]
  - Vitamin C: [% DV]
  - Vitamin B12: [% DV]

## 📈 MACRONUTRIENT BREAKDOWN
- **Protein:** [g] ([%] of calories)
- **Carbohydrates:** [g] ([%] of calories)
- **Fat:** [g] ([%] of calories)
- **Fiber:** [g] ([%] of daily needs)
- **Protein Quality:** [Complete/Incomplete - explanation]

## 🏷️ DIETARY COMPATIBILITY
✅ **Suitable for:**
- [Diet type 1]
- [Diet type 2]
- [Diet type 3]

⚠️ **Contains/May contain:**
- [Allergen 1]
- [Allergen 2]
- [Allergen 3]

❌ **Not suitable for:**
- [Diet type 1]
- [Diet type 2]

## ⚖️ HEALTH IMPACT ANALYSIS

### 👍 POSITIVE ATTRIBUTES
- **High in:** [Nutrients it's rich in]
- **Good source of:** [Beneficial compounds]
- **Health Benefits:** [Specific benefits]

### 👎 CONSIDERATIONS
- **High in:** [Nutrients to watch]
- **Low in:** [Missing nutrients]
- **Health Considerations:** [Any concerns]

## 🎯 DAILY VALUE CONTRIBUTION
- **% of Daily Calories:** [% based on 2000 kcal diet]
- **% Daily Protein:** [%]
- **% Daily Fiber:** [%]
- **% Daily Iron:** [%]
- **% Daily Calcium:** [%]

## 💡 NUTRITIONAL INSIGHTS
- **Glycemic Load:** [Low/Medium/High]
- **Inflammation Score:** [Anti-inflammatory/Neutral/Pro-inflammatory]
- **Nutrient Density:** [Low/Medium/High]
- **Satiety Score:** [Low/Medium/High]

## 🔄 HEALTHIER ALTERNATIVES
- **Option 1:** [Small modification to improve nutrition]
- **Option 2:** [Major alternative with better profile]
- **Preparation Tips:** [How to make it healthier]

## 🏆 OVERALL NUTRITION SCORE
- **Score:** [X/10]
- **Rating:** [Excellent/Good/Average/Poor]
- **Summary:** [One-line verdict]

## 📝 EXPERT RECOMMENDATIONS
- **Best Time to Eat:** [Morning/Afternoon/Evening/Pre-workout/Post-workout]
- **Portion Suggestion:** [Recommended serving size]
- **Pair With:** [Foods that complement nutritionally]
- **Frequency:** [How often to include in diet]

## ⚡ QUICK NUTRITION TIPS
- [Tip 1]
- [Tip 2]
- [Tip 3]

Please be accurate and evidence-based in your analysis. If specific values are estimates, mention that. Use emojis throughout for better visual appeal.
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
          _analysisResponse = cleanText;
        });

        // Add to recent analyses
        setState(() {
          _recentAnalyses.insert(0, foodDescription);
          if (_recentAnalyses.length > 5) {
            _recentAnalyses.removeLast();
          }
        });
      } else {
        throw Exception('Failed to analyze nutrition: ${response.statusCode}');
      }
    } catch (e) {
      _showErrorSnackBar('Error analyzing nutrition: $e');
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

  void _resetAnalysis() {
    setState(() {
      _foodDescriptionController.clear();
      _analysisResponse = '';
    });
  }

  void _useSuggestion(String suggestion) {
    setState(() {
      _foodDescriptionController.text = suggestion;
      _analysisResponse = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AI Nutrition Analyzer',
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
          if (_analysisResponse.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: _resetAnalysis,
              tooltip: 'New Analysis',
            ),
        ],
      ),
      body: Container(
        color: Colors.white,
        child: Column(
          children: [
            // Input Section
            if (_analysisResponse.isEmpty)
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'What would you like to analyze?',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Enter any food, meal, or recipe for detailed nutritional analysis',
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
                          controller: _foodDescriptionController,
                          maxLines: 4,
                          decoration: InputDecoration(
                            hintText: 'e.g., "Grilled chicken salad with avocado"\nor "2 scrambled eggs with whole wheat toast"\nor "Homemade vegetable soup with lentils"',
                            prefixIcon: Padding(
                              padding: const EdgeInsets.only(top: 12),
                              child: Icon(Icons.search, color: Colors.indigo.shade400),
                            ),
                            border: InputBorder.none,
                            contentPadding: const EdgeInsets.all(16),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Analyze Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _analyzeNutrition,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.indigo.shade600,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Analyze Nutrition',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Recent Analyses
                      if (_recentAnalyses.isNotEmpty) ...[
                        Row(
                          children: [
                            Icon(Icons.history, size: 18, color: Colors.grey.shade600),
                            const SizedBox(width: 8),
                            Text(
                              'Recent Analyses',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ..._recentAnalyses.map((analysis) {
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _foodDescriptionController.text = analysis;
                              });
                            },
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade50,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.restaurant, size: 16, color: Colors.indigo.shade300),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      analysis,
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ),
                                  Icon(Icons.arrow_forward_ios, size: 12, color: Colors.grey.shade400),
                                ],
                              ),
                            ),
                          );
                        }),
                        const SizedBox(height: 16),
                      ],

                      // Suggested Foods
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.lightbulb, size: 18, color: Colors.amber.shade700),
                              const SizedBox(width: 8),
                              Text(
                                'Try Analyzing',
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
                            children: _suggestedFoods.map((food) {
                              return GestureDetector(
                                onTap: () => _useSuggestion(food),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.indigo.shade50,
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: Colors.indigo.shade200),
                                  ),
                                  child: Text(
                                    food.length > 30 ? '${food.substring(0, 30)}...' : food,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.indigo.shade800,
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
                          gradient: LinearGradient(
                            colors: [Colors.indigo.shade50, Colors.blue.shade50],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.indigo.shade100),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Icon(Icons.info_outline, color: Colors.indigo.shade700, size: 20),
                                const SizedBox(width: 8),
                                Text(
                                  'What you\'ll get:',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.indigo.shade800,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _buildFeatureItem('Complete nutrition facts panel'),
                            _buildFeatureItem('Macronutrient breakdown'),
                            _buildFeatureItem('Dietary compatibility check'),
                            _buildFeatureItem('Health impact analysis'),
                            _buildFeatureItem('Personalized recommendations'),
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
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo.shade600),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Analyzing nutritional content...',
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
            if (_analysisResponse.isNotEmpty && !_isLoading)
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      // Food Summary Card
                      Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.indigo.shade50, Colors.indigo.shade100],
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
                                    'Analyzed Food',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.indigo,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _foodDescriptionController.text,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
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
                                Icons.analytics,
                                color: Colors.indigo.shade600,
                                size: 28,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Main Analysis Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.indigo.withAlpha(25),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: MarkdownBody(
                          data: _analysisResponse,
                          styleSheet: MarkdownStyleSheet(
                            h1: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.indigo.shade800,
                            ),
                            h2: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.indigo.shade700,
                            ),
                            h3: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.teal.shade700,
                            ),
                            h4: TextStyle(
                              fontSize: 14,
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
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: _resetAnalysis,
                              icon: const Icon(Icons.refresh),
                              label: const Text('New Analysis'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.indigo.shade700,
                                side: BorderSide(color: Colors.indigo.shade200),
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                // Save analysis
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: const Text('Analysis saved to favorites'),
                                    backgroundColor: Colors.indigo.shade400,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                              icon: const Icon(Icons.bookmark),
                              label: const Text('Save'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.indigo.shade600,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Compare Button
                      OutlinedButton.icon(
                        onPressed: () {
                          _foodDescriptionController.clear();
                          setState(() {
                            _analysisResponse = '';
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text('Enter another food to compare'),
                              backgroundColor: Colors.indigo.shade400,
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        icon: const Icon(Icons.compare_arrows),
                        label: const Text('Compare with Another Food'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.indigo.shade700,
                          side: BorderSide(color: Colors.indigo.shade200),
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

  Widget _buildFeatureItem(String feature) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: Colors.indigo.shade400, size: 16),
          const SizedBox(width: 8),
          Text(
            feature,
            style: TextStyle(
              fontSize: 13,
              color: Colors.indigo.shade900,
            ),
          ),
        ],
      ),
    );
  }
}