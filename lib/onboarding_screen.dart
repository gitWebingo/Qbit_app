import 'package:flutter/material.dart';
import 'dart:ui'; // Required for ImageFilter

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _onboardingData = [
    {
      'icon': Icons.emoji_events_rounded,
      'title': 'QuizMaster Pro',
      'subtitle': 'Challenge Your Knowledge',
      'description':
          'Test yourself across multiple categories with interactive quizzes and track your progress.',
      'color': const Color(0xFF9333EA),
    },
    {
      'icon': Icons.psychology_rounded,
      'title': 'Learn & Grow',
      'subtitle': 'Expand Your Horizons',
      'description':
          'Explore detailed explanations and learn from your mistakes to improve your scores.',
      'color': const Color(0xFF3B82F6),
    },
    {
      'icon': Icons.groups_rounded,
      'title': 'Compete & Win',
      'subtitle': 'Rise to the Top',
      'description':
          'Compete with friends, climb the leaderboard, and earn exclusive rewards.',
      'color': const Color(0xFF10B981),
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                  Color(0xFF020617), // Slate-950
                  Color(0xFF0F172A), // Slate-900
                  Color(0xFF1E293B), // Slate-800
                ],
                stops: [0.2, 0.6, 1.0],
              ),
            ),
          ),

          // 2. Ambient Glow Orbs
          // Positioned(
          //   top: -100,
          //   left: -50,
          //   child: ImageFiltered(
          //     imageFilter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
          //     child: AnimatedContainer(
          //       duration: const Duration(milliseconds: 500),
          //       width: 300,
          //       height: 300,
          //       decoration: BoxDecoration(
          //         shape: BoxShape.circle,
          //         color: _onboardingData[_currentPage]['color'].withOpacity(0.15),
          //       ),
          //     ),
          //   ),
          // ),
          // Positioned(
          //    bottom: 100,
          //    right: -50,
          //   child: ImageFiltered(
          //     imageFilter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
          //     child: AnimatedContainer(
          //       duration: const Duration(milliseconds: 500),
          //       width: 250,
          //       height: 250,
          //       decoration: BoxDecoration(
          //         shape: BoxShape.circle,
          //         color: const Color(0xFFEC4899).withOpacity(0.1),
          //       ),
          //     ),
          //   ),
          // ),

          SafeArea(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 32.0, vertical: 48.0),
              child: Column(
                children: [
                  // App Logo


                  // Skip Button
                  if (_currentPage < _onboardingData.length - 1)
                    Align(
                      alignment: Alignment.topRight,
                      child: TextButton(
                        onPressed: () =>
                            Navigator.pushReplacementNamed(context, '/login'),
                        child: Text(
                          'Skip',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    )
                  else
                    const SizedBox(height: 48),

                  // Main Content (PageView)
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      onPageChanged: (index) {
                        setState(() {
                          _currentPage = index;
                        });
                      },
                      itemCount: _onboardingData.length,
                      itemBuilder: (context, index) {
                        final data = _onboardingData[index];
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Icon Container
                            Stack(
                              clipBehavior: Clip.none,
                              alignment: Alignment.center,
                              children: [
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 500),
                                  width: 140,
                                  height: 140,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: data['color'].withOpacity(0.4),
                                        blurRadius: 40,
                                        spreadRadius: 5,
                                      ),
                                    ],
                                  ),
                                ),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(100),
                                  child: BackdropFilter(
                                    filter: ImageFilter.blur(
                                        sigmaX: 10, sigmaY: 10),
                                    child: Container(
                                      width: 128,
                                      height: 128,
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.05),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            color:
                                                Colors.white.withOpacity(0.1)),
                                      ),
                                      child: Center(
                                        child: Icon(
                                          data['icon'],
                                          size: 64,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 0,
                                  right: 0,
                                  child: Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFBBF24),
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                          color: Colors.white, width: 2),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFFFBBF24)
                                              .withOpacity(0.4),
                                          blurRadius: 10,
                                          offset: const Offset(0, 4),
                                        ),
                                      ],
                                    ),
                                    child: const Icon(
                                      Icons.star_rounded,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 60),

                            // Title
                            Text(
                              data['title'],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1,
                              ),
                            ),
                            const SizedBox(height: 5),

                            // Subtitle
                            Text(
                              data['subtitle'],
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white.withOpacity(0.8),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Description
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: Text(
                                data['description'],
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white.withOpacity(0.5),
                                  height: 1.6,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  // Bottom Section
                  Column(
                    children: [
                      // Page Indicators
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _onboardingData.length,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.only(right: 8),
                            width: _currentPage == index ? 32 : 8,
                            height: 6,
                            decoration: BoxDecoration(
                              color: _currentPage == index
                                  ? _onboardingData[index]['color']
                                  : Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(4),
                              boxShadow: _currentPage == index
                                  ? [
                                      BoxShadow(
                                        color: _onboardingData[index]['color']
                                            .withOpacity(0.5),
                                        blurRadius: 5,
                                      )
                                    ]
                                  : [],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 48),

                      // Navigation Button
                      SizedBox(
                        width: double.infinity,
                        height: 60,
                        child: ElevatedButton(
                          onPressed: () {
                            if (_currentPage < _onboardingData.length - 1) {
                              _pageController.nextPage(
                                duration: const Duration(milliseconds: 500),
                                curve: Curves.easeInOut,
                              );
                            } else {
                              Navigator.pushReplacementNamed(context, '/login');
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: _onboardingData[_currentPage]
                                ['color'],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            _currentPage == _onboardingData.length - 1
                                ? 'Get Started'
                                : 'Continue',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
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
    );
  }
}
