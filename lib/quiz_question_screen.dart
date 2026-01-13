import 'dart:async';
import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:qbit/services/api_service.dart';

class QuizQuestionScreen extends StatefulWidget {
  final String categoryName;

  const QuizQuestionScreen({
    super.key,
    this.categoryName = 'General Knowledge',
  });

  @override
  State<QuizQuestionScreen> createState() => _QuizQuestionScreenState();
}

class _QuizQuestionScreenState extends State<QuizQuestionScreen> with TickerProviderStateMixin {
  late String _categoryName;
  List<Map<String, dynamic>> _currentQuestions = [];
  List<int?> _userAnswers = [];
  int _currentQuestionIndex = 0;
  int _score = 0;
  int? _selectedAnswer;
  bool _showFeedback = false;
  bool _isLoading = true;
  String? _errorMessage;
  
  late AnimationController _timerController;
  Timer? _countdownInternal;
  int _secondsLeft = 30;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is String) {
      _categoryName = args;
    } else if (args is Map) {
      _categoryName = args['categoryName'] ?? widget.categoryName;
      _currentQuestionIndex = args['questionIndex'] ?? 0;
      _score = args['score'] ?? 0;
      _currentQuestions = args['questions'] ?? [];
      _userAnswers = args['userAnswers']?.cast<int?>() ?? [];
      
      if (_currentQuestions.isNotEmpty && _isLoading) {
        _isLoading = false;
        // Start timer if questions were passed manually (likely from Intro screen)
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _startTimer();
        });
      }
    } else {
      _categoryName = widget.categoryName;
    }
    
    if (_isLoading) {
      _loadQuestions();
    }
  }

  Future<void> _loadQuestions() async {
    try {
      final questions = await ApiService.fetchQuestions(_categoryName);
      if (mounted) {
        setState(() {
          _currentQuestions = questions;
          _isLoading = false;
        });
        _startTimer();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _timerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    );
  }

  void _startTimer() {
    _secondsLeft = 30;
    _timerController.reset();
    _timerController.forward();
    
    _countdownInternal?.cancel();
    _countdownInternal = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft > 0) {
        if (mounted) {
          setState(() {
            _secondsLeft--;
          });
        }
      } else {
        _handleTimeout();
      }
    });
  }

  void _handleTimeout() {
    _countdownInternal?.cancel();
    _timerController.stop();
    if (mounted) {
      setState(() {
        _showFeedback = true;
      });
      _navigateToFeedback();
    }
  }

  void _selectAnswer(int index) {
    if (_showFeedback) return;

    _countdownInternal?.cancel();
    _timerController.stop();
    
    setState(() {
      _selectedAnswer = index;
      _showFeedback = true;
      if (index == _currentQuestions[_currentQuestionIndex]['correctAnswer']) {
        _score += 10;
      }
    });

    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) {
        _navigateToFeedback();
      }
    });
  }

  void _navigateToFeedback() {
    Navigator.pushReplacementNamed(
      context,
      '/feedback',
      arguments: {
        'question': _currentQuestions[_currentQuestionIndex],
        'selectedAnswer': _selectedAnswer,
        'currentQuestionIndex': _currentQuestionIndex,
        'totalQuestions': _currentQuestions.length,
        'score': _score,
        'categoryName': _categoryName,
        'questions': _currentQuestions,
        'userAnswers': [..._userAnswers, _selectedAnswer],
      },
    );
  }

  @override
  void dispose() {
    _timerController.dispose();
    _countdownInternal?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: Color(0xFF7C3AED))),
      );
    }

    if (_errorMessage != null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Error: $_errorMessage', style: const TextStyle(color: Colors.white)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => _loadQuestions(),
                child: const Text('Try Again'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Go Back', style: TextStyle(color: Colors.white54)),
              ),
            ],
          ),
        ),
      );
    }

    if (_currentQuestions.isEmpty) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('No questions found for this category.', style: TextStyle(color: Colors.white)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Go Back'),
              ),
            ],
          ),
        ),
      );
    }

    final currentQuestion = _currentQuestions[_currentQuestionIndex];

    return Scaffold(
      body: Stack(
        children: [
          // 1. Sophisticated Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF020617),
                  Color(0xFF0F172A),
                  Color(0xFF1E293B),
                ],
                stops: [0.2, 0.6, 1.0],
              ),
            ),
          ),
          
          // 2. Ambient Glow Orbs
          // Positioned(
          //   top: -50,
          //   right: -50,
          //   child: ImageFiltered(
          //     imageFilter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
          //     child: Container(
          //       width: 250,
          //       height: 250,
          //       decoration: BoxDecoration(
          //         shape: BoxShape.circle,
          //         color: const Color(0xFFF59E0B).withOpacity(0.1), // Amber glow
          //       ),
          //     ),
          //   ),
          // ),
          // Positioned(
          //   bottom: 100,
          //   left: -50,
          //   child: ImageFiltered(
          //     imageFilter: ImageFilter.blur(sigmaX: 60, sigmaY: 60),
          //     child: Container(
          //       width: 200,
          //       height: 200,
          //       decoration: BoxDecoration(
          //         shape: BoxShape.circle,
          //         color: const Color(0xFF9333EA).withOpacity(0.1), // Purple glow
          //       ),
          //     ),
          //   ),
          // ),

          SafeArea(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () => _showExitDialog(),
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
                          
                          // Circular Animated Timer
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 50,
                                height: 50,
                                child: AnimatedBuilder(
                                  animation: _timerController,
                                  builder: (context, child) {
                                    return CircularProgressIndicator(
                                      value: 1 - _timerController.value,
                                      strokeWidth: 4,
                                      backgroundColor: Colors.white.withOpacity(0.05),
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        _secondsLeft <= 5 
                                          ? const Color(0xFFEF4444) 
                                          : const Color(0xFFF59E0B)
                                      ),
                                    );
                                  },
                                ),
                              ),
                              Text(
                                '$_secondsLeft',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: _secondsLeft <= 5 ? const Color(0xFFEF4444) : Colors.white,
                                ),
                              ),
                            ],
                          ),

                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF10B981).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: const Color(0xFF10B981).withOpacity(0.2)),
                            ),
                            child: Text(
                              '$_score XP',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF10B981),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
    
                      // Progress Bar
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Question ${_currentQuestionIndex + 1}/${_currentQuestions.length}',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white.withOpacity(0.5),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                '${((_currentQuestionIndex + 1) / _currentQuestions.length * 100).round()}%',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withOpacity(0.3),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: LinearProgressIndicator(
                              value: (_currentQuestionIndex + 1) / _currentQuestions.length,
                              backgroundColor: Colors.white.withOpacity(0.05),
                              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF9333EA)),
                              minHeight: 6,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
    
                // Question and Options with Entry Animations
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      children: [
                        TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.0, end: 1.0),
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.easeOutBack,
                          builder: (context, value, child) {
                            return Transform.scale(
                              scale: 0.8 + (0.2 * value),
                              child: Opacity(
                                opacity: value.clamp(0.0, 1.0),
                                child: child,
                              ),
                            );
                          },
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.03),
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(color: Colors.white.withOpacity(0.08)),
                                ),
                                padding: const EdgeInsets.all(32),
                                constraints: const BoxConstraints(minHeight: 160),
                                child: Center(
                                  child: Text(
                                    currentQuestion['question'],
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.white,
                                      height: 1.3,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 32),
    
                        // Options with staggered entry
                        ...List.generate(
                          currentQuestion['options'].length,
                          (index) => TweenAnimationBuilder<double>(
                            tween: Tween(begin: 0.0, end: 1.0),
                            duration: Duration(milliseconds: 400 + (index * 100)),
                            curve: Curves.easeOut,
                            builder: (context, value, child) {
                              return Transform.translate(
                                offset: Offset(0, 50 * (1 - value)),
                                child: Opacity(
                                  opacity: value.clamp(0.0, 1.0),
                                  child: child,
                                ),
                              );
                            },
                            child: _buildOptionButton(
                              currentQuestion['options'][index],
                              index,
                              currentQuestion['correctAnswer'],
                            ),
                          ),
                        ),
                        const SizedBox(height: 50),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionButton(String option, int index, int correctAnswer) {
    Color? borderColor = Colors.white.withOpacity(0.08);
    Color backgroundColor = Colors.white.withOpacity(0.03);

    if (_showFeedback) {
      if (index == correctAnswer) {
        borderColor = const Color(0xFF10B981);
        backgroundColor = const Color(0xFF10B981).withOpacity(0.1);
      } else if (index == _selectedAnswer) {
        borderColor = const Color(0xFFEF4444);
        backgroundColor = const Color(0xFFEF4444).withOpacity(0.1);
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: InkWell(
            onTap: () => _selectAnswer(index),
            borderRadius: BorderRadius.circular(16),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: borderColor!),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      option,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  if (_showFeedback && index == correctAnswer)
                    const Icon(Icons.check_circle_rounded, color: Color(0xFF10B981), size: 24),
                  if (_showFeedback && index == _selectedAnswer && index != correctAnswer)
                    const Icon(Icons.cancel_rounded, color: Color(0xFFEF4444), size: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showExitDialog() {
    showDialog(
      context: context,
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: AlertDialog(
          backgroundColor: const Color(0xFF0F172A).withOpacity(0.9),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: BorderSide(color: Colors.white.withOpacity(0.1))
          ),
          title: const Text('Exit Quiz?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
          content: Text('Your progress will be lost. Are you sure you want to exit?', style: TextStyle(color: Colors.white.withOpacity(0.7))),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel', style: TextStyle(color: Colors.white.withOpacity(0.5))),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('Exit', style: TextStyle(color: Color(0xFFEF4444), fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}