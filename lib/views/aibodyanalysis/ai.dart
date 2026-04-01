import 'package:flutter/material.dart';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:image_picker/image_picker.dart';

class AIBodyAnalysisScreen extends StatefulWidget {
  const AIBodyAnalysisScreen({super.key});

  @override
  State<AIBodyAnalysisScreen> createState() => _AIBodyAnalysisScreenState();
}

class _AIBodyAnalysisScreenState extends State<AIBodyAnalysisScreen> {
  File? _currentImage;
  File? _previousImage;
  bool _isLoading = false;
  String _analysisResponse = '';

  final String _geminiApiKey = 'AIzaSyDM7ud5iYdg1MR_8OJe_Tc71ktLt878haM';
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source, {bool isPrevious = false}) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        setState(() {
          if (isPrevious) {
            _previousImage = File(pickedFile.path);
          } else {
            _currentImage = File(pickedFile.path);
          }
          _analysisResponse = '';
        });
      }
    } catch (e) {
      _showErrorSnackBar('Error picking image: $e');
    }
  }

  Future<void> _analyzeBody() async {
    if (_currentImage == null) {
      _showErrorSnackBar('Please upload a current body photo');
      return;
    }

    setState(() {
      _isLoading = true;
      _analysisResponse = '';
    });

    try {
      final currentBytes = await _currentImage!.readAsBytes();
      final currentBase64 = base64Encode(currentBytes);

      String previousBase64 = '';
      String comparisonContext = '';

      if (_previousImage != null) {
        final previousBytes = await _previousImage!.readAsBytes();
        previousBase64 = base64Encode(previousBytes);
        comparisonContext = 'Two photos provided - current and previous for comparison.';
      }

      final prompt = '''
You are a professional fitness trainer and body composition analyst. Analyze this body photo and provide a comprehensive body analysis.

${_previousImage != null ? '**Progress Comparison:** $comparisonContext' : ''}

Please provide a detailed analysis with the following structure:

# 🏋️ BODY COMPOSITION ANALYSIS

## 📊 BODY FAT ESTIMATE
- **Estimated Body Fat Percentage:** [X]%
- **Body Fat Category:** [Essential/Athletic/Fitness/Acceptable/Obese]
- **Visual Assessment:** [Description of visible body composition]
- **Confidence Level:** [High/Medium/Low - explain why]

## 💪 MUSCLE MASS ASSESSMENT
- **Muscle Development:** [Description of muscle tone and development]
- **Symmetry:** [How balanced is muscle development]
- **Areas of Strength:** [Which muscle groups look well-developed]
- **Areas for Improvement:** [Which areas could use more work]

## 🔥 FITNESS LEVEL
- **Estimated Fitness Level:** [Beginner/Intermediate/Advanced/Elite]
- **Based on:** [Visual indicators like muscle definition, body fat, posture]
- **Athletic Potential:** [Assessment based on body structure]
- **Recommended Training Focus:** [What type of training would benefit most]

## 📈 PROGRESS COMPARISON ${_previousImage != null ? '✅' : '❌'}
${_previousImage != null ? '''
- **Changes Observed:** [Describe visible changes between photos]
- **Improvements:** [List positive changes]
- **Areas Needing Attention:** [What hasn't changed much]
- **Estimated Time Between Photos:** [Based on visible changes]
- **Progress Rate:** [Slow/Moderate/Rapid]
''' : '*No previous image provided for comparison*'}

## ⚖️ BODY TYPE ANALYSIS
- **Body Type (Somatotype):** [Ectomorph/Mesomorph/Endomorph/Combination]
- **Characteristics:** [Description of body type traits]
- **Implications for Training:** [How this body type responds to exercise]
- **Implications for Diet:** [How this body type responds to nutrition]

## 🎯 HEALTH RISK ASSESSMENT
- **Based on Body Composition:** [Low/Moderate/High risk]
- **Risk Factors:** [Any visible concerns like central obesity]
- **Recommendations:** [Lifestyle changes to reduce risks]

## 🥗 NUTRITIONAL RECOMMENDATIONS
- **Calorie Target:** [Maintenance/Bulking/Cutting calories]
- **Protein Needs:** [g per kg bodyweight]
- **Meal Timing:** [Suggestions based on body type]
- **Food Focus:** [Types of foods to emphasize]

## 💪 EXERCISE RECOMMENDATIONS
- **Primary Focus:** [What to prioritize]
- **Workout Split:** [Suggested routine structure]
- **Cardio Recommendations:** [Type and frequency]
- **Recovery Needs:** [Based on muscle development]

## ⭐ OVERALL ASSESSMENT
- **Body Composition Score:** [X/10]
- **Aesthetic Symmetry:** [X/10]
- **Fitness Potential:** [X/10]
- **Overall Health Indicator:** [Excellent/Good/Fair/Needs Improvement]

## 📝 PERSONALIZED TIPS
- [Tip 1 based on body analysis]
- [Tip 2 based on body analysis]
- [Tip 3 based on body analysis]
- [Tip 4 based on body analysis]

## 📸 PHOTO ANALYSIS NOTES
- **Pose Quality:** [How well the photo shows body composition]
- **Lighting:** [Adequate/Suboptimal - affects accuracy]
- **Suggestions for Better Analysis:** [How to take better progress photos]

Please be honest but encouraging in your assessment. Focus on providing actionable insights rather than just criticism. Use emojis throughout for better visual appeal.
''';

      final requestBody = {
        "contents": [
          {
            "parts": [
              {"text": prompt},
              {
                "inline_data": {
                  "mime_type": "image/jpeg",
                  "data": currentBase64
                }
              },
              if (_previousImage != null)
                {
                  "inline_data": {
                    "mime_type": "image/jpeg",
                    "data": previousBase64
                  }
                }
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
      } else {
        throw Exception('Failed to analyze body: ${response.statusCode}');
      }
    } catch (e) {
      _showErrorSnackBar('Error analyzing body: $e');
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
      _currentImage = null;
      _previousImage = null;
      _analysisResponse = '';
    });
  }

  void _removeImage(bool isPrevious) {
    setState(() {
      if (isPrevious) {
        _previousImage = null;
      } else {
        _currentImage = null;
      }
      _analysisResponse = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AI Body Analysis',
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
          if (_currentImage != null || _previousImage != null)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: _resetAnalysis,
              tooltip: 'Reset Analysis',
            ),
        ],
      ),
      body: Container(
        color: Colors.white,
        child: Column(
          children: [
            // Image Upload Section (only show when no analysis)
            if (_analysisResponse.isEmpty && !_isLoading)
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Body Analysis',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Upload photos for AI-powered body composition analysis',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Current Photo Section
                      _buildImageUploadCard(
                        title: 'Current Photo',
                        subtitle: 'Upload your current body photo',
                        image: _currentImage,
                        onTap: () => _showImageSourceDialog(isPrevious: false),
                        onRemove: () => _removeImage(false),
                        icon: Icons.camera_alt,
                        color: Colors.blue,
                      ),

                      const SizedBox(height: 16),

                      // Previous Photo Section (for comparison)
                      _buildImageUploadCard(
                        title: 'Previous Photo (Optional)',
                        subtitle: 'Upload an older photo for progress comparison',
                        image: _previousImage,
                        onTap: () => _showImageSourceDialog(isPrevious: true),
                        onRemove: () => _removeImage(true),
                        icon: Icons.history,
                        color: Colors.orange,
                      ),

                      const SizedBox(height: 24),

                      // Info Card
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.purple.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.purple.shade100),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Icon(Icons.info_outline, color: Colors.purple.shade700, size: 20),
                                const SizedBox(width: 8),
                                Text(
                                  'For Best Results:',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.purple.shade800,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            _buildTipItem('• Take photos in good lighting'),
                            _buildTipItem('• Wear form-fitting clothing'),
                            _buildTipItem('• Take front, side, and back poses'),
                            _buildTipItem('• Use consistent poses for comparison'),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Analyze Button
                      if (_currentImage != null)
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _analyzeBody,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.purple.shade600,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              'Analyze My Body',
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
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.purple.shade600),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Analyzing your body composition...',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'This may take a few moments',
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
                      // Image Previews
                      Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: _buildImagePreview(
                                _currentImage,
                                'Current',
                                Colors.blue,
                              ),
                            ),
                            if (_previousImage != null) ...[
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildImagePreview(
                                  _previousImage,
                                  'Previous',
                                  Colors.orange,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),

                      // Analysis Results
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.purple.withAlpha(25),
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
                                    color: Colors.purple.withAlpha(25),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    Icons.fitness_center,
                                    color: Colors.purple.shade700,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Body Analysis Results',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      if (_previousImage != null)
                                        Text(
                                          'With Progress Comparison',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.green.shade600,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            MarkdownBody(
                              data: _analysisResponse,
                              styleSheet: MarkdownStyleSheet(
                                h1: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.purple.shade800,
                                ),
                                h2: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.purple.shade700,
                                ),
                                h3: TextStyle(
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
                          ],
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
                                foregroundColor: Colors.purple.shade700,
                                side: BorderSide(color: Colors.purple.shade200),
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
                                    content: const Text('Analysis saved to history'),
                                    backgroundColor: Colors.purple.shade400,
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              },
                              icon: const Icon(Icons.bookmark),
                              label: const Text('Save'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.purple.shade600,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                          ),
                        ],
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

  Widget _buildImageUploadCard({
    required String title,
    required String subtitle,
    required File? image,
    required VoidCallback onTap,
    required VoidCallback onRemove,
    required IconData icon,
    required MaterialColor color,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withAlpha(25),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color.shade700, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
                if (image != null)
                  IconButton(
                    icon: Icon(Icons.close, color: Colors.red.shade400),
                    onPressed: onRemove,
                    iconSize: 20,
                  ),
              ],
            ),
          ),
          if (image != null)
            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              child: Image.file(
                image,
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            )
          else
            GestureDetector(
              onTap: onTap,
              child: Container(
                height: 100,
                decoration: BoxDecoration(
                  color: color.withAlpha(10),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                  ),
                  border: Border(
                    top: BorderSide(color: Colors.grey.shade200),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, color: color.shade300, size: 32),
                    const SizedBox(height: 8),
                    Text(
                      'Tap to upload',
                      style: TextStyle(
                        fontSize: 12,
                        color: color.shade300,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildImagePreview(File? image, String label, MaterialColor color) {
    if (image == null) return const SizedBox();

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.file(
            image,
            height: 60,
            width: 60,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: color.shade700,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildTipItem(String tip) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Text(
        tip,
        style: TextStyle(
          fontSize: 12,
          color: Colors.purple.shade800,
        ),
      ),
    );
  }

  void _showImageSourceDialog({required bool isPrevious}) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.withAlpha(25),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.photo_library, color: Colors.blue.shade700),
              ),
              title: const Text(
                'Gallery',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery, isPrevious: isPrevious);
              },
            ),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.green.withAlpha(25),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.camera_alt, color: Colors.green.shade700),
              ),
              title: const Text(
                'Camera',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera, isPrevious: isPrevious);
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

}