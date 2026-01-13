import 'dart:ui';
import 'package:flutter/material.dart';

class QuizReviewScreen extends StatelessWidget {
  const QuizReviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    
    if (args == null || args['questions'] == null) {
      return const Scaffold(
        body: Center(child: Text('No review data available')),
      );
    }

    final List<dynamic> questions = args['questions'];
    final List<dynamic> userAnswers = args['userAnswers'] ?? [];
    final String categoryName = args['categoryName'] ?? 'Quiz Review';

    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF020617), // Slate-950
                  Color(0xFF0F172A), // Slate-900
                  Color(0xFF1E293B), // Slate-800
                ],
                stops: [0.2, 0.6, 1.0],
              ),
            ),
          ),
          
          SafeArea(
            child: Column(
              children: [
                _buildHeader(context, categoryName),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(24),
                    physics: const BouncingScrollPhysics(),
                    itemCount: questions.length,
                    itemBuilder: (context, index) {
                      final question = questions[index];
                      final int? userAnswer = index < userAnswers.length ? userAnswers[index] : null;
                      final int correctAnswer = question['correctAnswer'] ?? 0;
                      
                      return _buildReviewCard(index + 1, question, userAnswer, correctAnswer);
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Question Review',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard(int number, Map<String, dynamic> question, int? userAnswer, int correctAnswer) {
    final bool isCorrect = userAnswer == correctAnswer;
    final List<dynamic> options = question['options'] ?? [];

    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Question Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: (isCorrect ? const Color(0xFF10B981) : const Color(0xFFEF4444)).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: (isCorrect ? const Color(0xFF10B981) : const Color(0xFFEF4444)).withOpacity(0.2)
                    ),
                  ),
                  child: Text(
                    'Q$number',
                    style: TextStyle(
                      color: isCorrect ? const Color(0xFF10B981) : const Color(0xFFEF4444),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    question['question'] ?? '',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          const Divider(color: Colors.white10, height: 1),

          // Options
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: List.generate(options.length, (i) {
                final bool isUserChoice = userAnswer == i;
                final bool isCorrectChoice = correctAnswer == i;
                
                Color borderColor = Colors.white.withOpacity(0.08);
                Color bgColor = Colors.transparent;
                IconData? icon;
                Color iconColor = Colors.white;

                if (isCorrectChoice) {
                  borderColor = const Color(0xFF10B981);
                  bgColor = const Color(0xFF10B981).withOpacity(0.1);
                  icon = Icons.check_circle_rounded;
                  iconColor = const Color(0xFF10B981);
                } else if (isUserChoice && !isCorrect) {
                  borderColor = const Color(0xFFEF4444);
                  bgColor = const Color(0xFFEF4444).withOpacity(0.1);
                  icon = Icons.cancel_rounded;
                  iconColor = const Color(0xFFEF4444);
                }

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: borderColor),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          options[i],
                          style: TextStyle(
                            color: isCorrectChoice || isUserChoice ? Colors.white : Colors.white.withOpacity(0.6),
                            fontSize: 14,
                            fontWeight: isCorrectChoice || isUserChoice ? FontWeight.w600 : FontWeight.w400,
                          ),
                        ),
                      ),
                      if (icon != null)
                        Icon(icon, color: iconColor, size: 20),
                    ],
                  ),
                );
              }),
            ),
          ),

          // Explanation
          if (question['explanation'] != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.02),
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb_outline_rounded, color: Colors.amber.withOpacity(0.8), size: 16),
                      const SizedBox(width: 8),
                      const Text(
                        'Explanation',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    question['explanation'],
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
