import 'package:flutter/material.dart';

class ModuleQuizPage extends StatefulWidget {
  const ModuleQuizPage({super.key});

  @override
  State<ModuleQuizPage> createState() => _ModuleQuizPageState();
}

class _ModuleQuizPageState extends State<ModuleQuizPage> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  int? _selectedAnswerIndex;
  bool _isAnswered = false;

  // Hardcoded blueprint quiz parameters (can later be linked to Firebase)
  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'Which digital marketing method targets organic traffic without ad spend?',
      'answers': ['PPC Advertising', 'Search Engine Optimization (SEO)', 'Affiliate Pop-ups', 'Cold Emailing'],
      'correctIndex': 1,
    },
    {
      'question': 'What does CPA stand for in modern attraction marketing loops?',
      'answers': ['Cost Per Action', 'Cost Per Click', 'Certified Public Advertisement', 'Content Posting Automation'],
      'correctIndex': 0,
    }
  ];

  void _submitAnswer() {
    if (_selectedAnswerIndex == null) return;

    setState(() {
      _isAnswered = true;
      if (_selectedAnswerIndex == _questions[_currentQuestionIndex]['correctIndex']) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_currentQuestionIndex < _questions.length - 1) {
        _currentQuestionIndex++;
        _selectedAnswerIndex = null;
        _isAnswered = false;
      } else {
        // Quiz Finalized Endpoint Evaluation
        _showResultsDialog();
      }
    });
  }

  void _showResultsDialog() {
    final double finalPercentage = (_score / _questions.length) * 100;
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text("Quiz Complete", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: Text(
          "Your Performance Score: $finalPercentage%\nCorrect Answers: $_score/${_questions.length}",
          style: const TextStyle(color: Colors.white70, fontSize: 15, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog window
              Navigator.pop(context); // Exit quiz layout stack completely
            },
            child: const Text("Return to Workspace", style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const Color backgroundNavy = Color.fromARGB(255, 4, 22, 58);
    const Color surfaceSlate = Color(0xFF1E293B);
    final currentQuestion = _questions[_currentQuestionIndex];

    return Scaffold(
      backgroundColor: backgroundNavy,
      appBar: AppBar(
        title: Text("Module Assessment (${_currentQuestionIndex + 1}/${_questions.length})"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Question Statement Text Box ---
            Text(
              currentQuestion['question'],
              style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, height: 1.4),
            ),
            const SizedBox(height: 32),

            // --- Multiple Choice Option Matrix ---
            ...List.generate(currentQuestion['answers'].length, (index) {
              final String optionText = currentQuestion['answers'][index];
              Color optionBorderColor = Colors.white10;

              if (_selectedAnswerIndex == index) optionBorderColor = Colors.blueAccent;
              if (_isAnswered) {
                if (index == currentQuestion['correctIndex']) optionBorderColor = Colors.green;
                if (_selectedAnswerIndex == index && index != currentQuestion['correctIndex']) optionBorderColor = Colors.redAccent;
              }

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  tileColor: surfaceSlate,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: optionBorderColor, width: 1.5),
                  ),
                  title: Text(optionText, style: const TextStyle(color: Colors.white, fontSize: 14)),
                  leading: CircleAvatar(
                    radius: 14,
                    backgroundColor: _selectedAnswerIndex == index ? Colors.blueAccent : Colors.white12,
                    child: Text(String.fromCharCode(65 + index), style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                  onTap: _isAnswered ? null : () => setState(() => _selectedAnswerIndex = index),
                ),
              );
            }),

            const Spacer(),

            // --- Bottom Navigation Control Action Layout ---
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF0F172A),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: _selectedAnswerIndex == null 
                    ? null 
                    : (_isAnswered ? _nextQuestion : _submitAnswer),
                child: Text(
                  _isAnswered ? "Continue Tracking" : "Verify Answer Selection",
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}