import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:qbit/data/quiz_data.dart';

class AnswerFeedbackScreen extends StatefulWidget {
  const AnswerFeedbackScreen({Key? key}) : super(key: key);

  @override
  State<AnswerFeedbackScreen> createState() => _AnswerFeedbackScreenState();
}

class _AnswerFeedbackScreenState extends State<AnswerFeedbackScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.elasticOut,
      ),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get arguments passed from quiz screen
    final args =
    ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (args == null) {
      return const Scaffold(
        body: Center(child: Text('No data available')),
      );
    }

    final question = args['question'] as Map<String, dynamic>;
    final selectedAnswer = args['selectedAnswer'] as int?;
    final currentQuestionIndex = args['currentQuestionIndex'] as int;
    final totalQuestions = args['totalQuestions'] as int;
    final score = args['score'] as int;
    final categoryName = args['categoryName'] as String? ?? 'Quiz';

    final correctAnswer = question['correctAnswer'] as int;
    final isCorrect = selectedAnswer == correctAnswer;
    final explanation = question['explanation'] as String;

    return Scaffold(
      body: Stack(
        children: [
          // 1. Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF020617), // Slate-950 (Deepest dark)
                  Color(0xFF0F172A), // Slate-900
                  Color(0xFF1E293B), // Slate-800
                ],
                stops: [0.2, 0.6, 1.0],
              ),
            ),
          ),
          
          // 2. Ambient Glow Orbs
          // Positioned(
          //   top: 100,
          //   left: 50,
          //   child: ImageFiltered(
          //      imageFilter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
          //      child: Container(
          //        width: 300,
          //        height: 300,
          //        decoration: BoxDecoration(
          //          shape: BoxShape.circle,
          //          color: isCorrect
          //             ? const Color(0xFF10B981).withOpacity(0.15) // Green glow
          //             : const Color(0xFFEF4444).withOpacity(0.15), // Red glow
          //        ),
          //      ),
          //    ),
          // ),

          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  // Animated Icon
                  ScaleTransition(
                    scale: _scaleAnimation,
                    child: Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        color: isCorrect
                            ? const Color(0xFF10B981).withOpacity(0.1) // green
                            : const Color(0xFFEF4444).withOpacity(0.1), // red
                        shape: BoxShape.circle,
                        boxShadow: [
                           BoxShadow(
                             color: isCorrect
                              ? const Color(0xFF10B981).withOpacity(0.2)
                              : const Color(0xFFEF4444).withOpacity(0.2),
                             blurRadius: 30,
                             spreadRadius: 5,
                           )
                        ],
                      ),
                      child: Icon(
                        isCorrect ? Icons.check_circle_rounded : Icons.cancel_rounded,
                        size: 80,
                        color: isCorrect
                            ? const Color(0xFF10B981) // green-500
                            : const Color(0xFFEF4444), // red-500
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
          
                  // Result Text
                  Text(
                    isCorrect ? 'Correct!' : 'Wrong!',
                    style: const TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 8),
          
                  // Points
                  Text(
                    isCorrect ? '+10 points' : '0 points',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white.withOpacity(0.6),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 48),
          
                  // Explanation Card
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.03),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withOpacity(0.08)),
                        ),
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.lightbulb_outline_rounded, 
                                  color: Colors.amber.withOpacity(0.9),
                                  size: 20,
                                ),
                                const SizedBox(width: 10),
                                const Text(
                                  'Explanation',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              explanation,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white.withOpacity(0.8),
                                height: 1.5,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            if (question['tip'] != null && question['tip'].toString().isNotEmpty) ...[
                              const SizedBox(height: 20),
                              const Divider(color: Colors.white10),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Icon(
                                    Icons.info_outline_rounded, 
                                    color: Colors.blue.withOpacity(0.9),
                                    size: 20,
                                  ),
                                  const SizedBox(width: 10),
                                  const Text(
                                    'Pro Tip',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Text(
                                question['tip'].toString(),
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white.withOpacity(0.8),
                                  height: 1.5,
                                  fontWeight: FontWeight.w300,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
          
                  // Next Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        if (currentQuestionIndex < totalQuestions - 1) {
                          // Go to next question
                          Navigator.pushReplacementNamed(
                            context,
                            '/quiz',
                            arguments: {
                              'questionIndex': currentQuestionIndex + 1,
                              'score': score,
                              'categoryName': categoryName,
                              'questions': args['questions'],
                              'userAnswers': args['userAnswers'],
                            },
                          );
                        } else {
                          // Go to result screen
                          Navigator.pushReplacementNamed(
                            context,
                            '/result',
                            arguments: {
                              'score': score,
                              'totalQuestions': totalQuestions,
                              'categoryName': categoryName,
                              'questions': args['questions'],
                              'userAnswers': args['userAnswers'],
                            },
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7C3AED), // Premium purple
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        shadowColor: const Color(0xFF7C3AED).withOpacity(0.5),
                      ),
                      child: Text(
                        currentQuestionIndex < totalQuestions - 1
                            ? 'Next Question'
                            : 'View Results',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}