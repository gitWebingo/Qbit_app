import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:qbit/services/quiz_storage_service.dart';
import 'package:qbit/models/quiz_result_model.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({Key? key}) : super(key: key);

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen>
    with SingleTickerProviderStateMixin {
  List<QuizResult> _quizHistory = [];
  UserStats _userStats = UserStats();
  Map<String, Map<String, dynamic>> _categoryPerformance = {};
  bool _isLoading = true;

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadStatistics();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadStatistics() async {
    setState(() => _isLoading = true);

    try {
      // Add timeout to prevent infinite loading
      final history = await QuizStorageService.getQuizHistory()
          .timeout(const Duration(seconds: 5), onTimeout: () => []);
      final stats = await QuizStorageService.getUserStats()
          .timeout(const Duration(seconds: 5), onTimeout: () => UserStats());
      final catPerf = await QuizStorageService.getCategoryPerformance()
          .timeout(const Duration(seconds: 5), onTimeout: () => {});

      if (mounted) {
        setState(() {
          _quizHistory = history;
          _userStats = stats;
          _categoryPerformance = catPerf;
          _isLoading = false;
        });
      }
    } catch (e) {
      print('Error loading statistics: $e');
      if (mounted) {
        setState(() {
          _quizHistory = [];
          _userStats = UserStats();
          _categoryPerformance = {};
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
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
                  Color(0xFF020617),
                  Color(0xFF0F172A),
                  Color(0xFF1E293B)
                ],
                stops: [0.2, 0.6, 1.0],
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                _buildHeader(),

                // Tab Bar
                Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: TabBar(
                    controller: _tabController,
                    indicator: BoxDecoration(
                      color: const Color(0xFF9333EA),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.white.withOpacity(0.5),
                    indicatorSize: TabBarIndicatorSize.tab,
                    dividerColor: Colors.transparent,
                    tabs: const [
                      Tab(text: 'Overview'),
                      Tab(text: 'History'),
                    ],
                  ),
                ),

                Expanded(
                  child: _isLoading
                      ? const Center(
                          child: CircularProgressIndicator(
                              color: Color(0xFF9333EA)))
                      : TabBarView(
                          controller: _tabController,
                          children: [
                            _buildOverviewTab(),
                            _buildHistoryTab(),
                          ],
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        children: [
          if (Navigator.canPop(context))
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: const Icon(Icons.arrow_back_ios_new_rounded,
                    color: Colors.white, size: 20),
              ),
            ),
          const Expanded(
            child: Text(
              'Stats & History',
              style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w300,
                  color: Colors.white,
                  letterSpacing: 0.5),
            ),
          ),
          // Level Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF9333EA), Color(0xFFEC4899)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.star_rounded, color: Colors.white, size: 16),
                const SizedBox(width: 4),
                Text(
                  'Lvl ${_userStats.level}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============ OVERVIEW TAB ============
  Widget _buildOverviewTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // XP & Level Card
          _buildXpCard(),
          const SizedBox(height: 24),

          // Stats Grid
          _buildStatsGrid(),
          const SizedBox(height: 32),

          // Category Performance
          const Text(
            'Category Performance',
            style: TextStyle(
                fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          if (_categoryPerformance.isEmpty)
            _buildEmptyState('Complete quizzes to see category breakdown')
          else
            ..._categoryPerformance.keys.map((cat) {
              final data = _categoryPerformance[cat]!;
              final avg = (data['total'] as int) > 0
                  ? ((data['score'] as int) / (data['total'] as int) * 100)
                      .round()
                  : 0;
              return _buildCategoryBar(cat, avg, _getCategoryColor(cat));
            }),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildXpCard() {
    final xpProgress = (_userStats.totalXp % 100) / 100;
    final xpToNext = 100 - (_userStats.totalXp % 100);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            const Color(0xFF9333EA).withOpacity(0.2),
            const Color(0xFFEC4899).withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFF9333EA).withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Level Circle
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF9333EA), Color(0xFFEC4899)],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF9333EA).withOpacity(0.4),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '${_userStats.level}',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const Text(
                        'LEVEL',
                        style: TextStyle(
                          fontSize: 8,
                          color: Colors.white70,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 20),
              // XP Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.flash_on_rounded,
                            color: Color(0xFFFBBF24), size: 20),
                        const SizedBox(width: 4),
                        Text(
                          '${_userStats.totalXp} XP',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '$xpToNext XP to Level ${_userStats.level + 1}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withOpacity(0.6),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Progress Bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: xpProgress,
                        backgroundColor: Colors.white.withOpacity(0.1),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                            Color(0xFFFBBF24)),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Row(
      children: [
        Expanded(
            child: _buildStatBox('Total Score', _userStats.totalXp.toString(),
                Icons.emoji_events, const Color(0xFFFBBF24))),
        const SizedBox(width: 12),
        Expanded(
            child: _buildStatBox('Quizzes', _userStats.totalQuizzes.toString(),
                Icons.play_circle_fill, const Color(0xFF3B82F6))),
        const SizedBox(width: 12),
        Expanded(
            child: _buildStatBox('Accuracy', '${_userStats.accuracy}%',
                Icons.gps_fixed, const Color(0xFF10B981))),
        const SizedBox(width: 12),
        Expanded(
            child: _buildStatBox('Streak', '${_userStats.bestStreak}🔥',
                Icons.local_fire_department, const Color(0xFFEF4444))),
      ],
    );
  }

  Widget _buildStatBox(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: Colors.white.withOpacity(0.4),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBar(String name, int progress, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(_getIcon(name), color: color, size: 16),
                  const SizedBox(width: 8),
                  Text(name,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w500)),
                ],
              ),
              Text('$progress%',
                  style: TextStyle(
                      color: color, fontWeight: FontWeight.bold, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress / 100,
              backgroundColor: Colors.white.withOpacity(0.05),
              valueColor: AlwaysStoppedAnimation<Color>(color),
              minHeight: 5,
            ),
          ),
        ],
      ),
    );
  }

  // ============ HISTORY TAB ============
  Widget _buildHistoryTab() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Recent Quizzes',
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold)),
              if (_quizHistory.isNotEmpty)
                Text('${_quizHistory.length} Total',
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.4), fontSize: 13)),
            ],
          ),
          const SizedBox(height: 16),
          if (_quizHistory.isEmpty)
            _buildEmptyState(
                'No quizzes completed yet. Take a quiz to see your history!')
          else
            ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _quizHistory.length,
              itemBuilder: (context, index) =>
                  _buildHistoryCard(_quizHistory[index]),
            ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildHistoryCard(QuizResult quiz) {
    final color = _getCategoryColor(quiz.category);

    return GestureDetector(
      onTap: () {
        if (quiz.questions != null) {
          Navigator.pushNamed(context, '/review', arguments: {
            'questions': quiz.questions,
            'userAnswers': quiz.userAnswers,
            'categoryName': quiz.category,
          });
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.04),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white.withOpacity(0.06)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(16)),
              child: Icon(_getIcon(quiz.category), color: color, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(quiz.category,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 15)),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.calendar_today_rounded,
                          size: 10, color: Colors.white.withOpacity(0.3)),
                      const SizedBox(width: 4),
                      Text(_getRelativeDate(quiz.completedAt),
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.3),
                              fontSize: 11)),
                      const SizedBox(width: 12),
                      Icon(Icons.flash_on_rounded,
                          size: 10,
                          color: const Color(0xFFFBBF24).withOpacity(0.6)),
                      const SizedBox(width: 2),
                      Text('+${quiz.xpEarned} XP',
                          style: TextStyle(
                              color: const Color(0xFFFBBF24).withOpacity(0.6),
                              fontSize: 11)),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text('${quiz.correctAnswers}/${quiz.totalQuestions}',
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16)),
                const SizedBox(height: 2),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: (quiz.percentage >= 80
                            ? const Color(0xFF10B981)
                            : Colors.white10)
                        .withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '${quiz.percentage}%',
                    style: TextStyle(
                        color: quiz.percentage >= 80
                            ? const Color(0xFF10B981)
                            : Colors.white.withOpacity(0.4),
                        fontSize: 10,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 8),
            Icon(Icons.arrow_forward_ios_rounded,
                size: 14, color: Colors.white.withOpacity(0.1)),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(String msg) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.02),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
            color: Colors.white.withOpacity(0.03), style: BorderStyle.solid),
      ),
      child: Column(
        children: [
          Icon(Icons.history_toggle_off_rounded,
              size: 56, color: Colors.white.withOpacity(0.1)),
          const SizedBox(height: 16),
          Text(msg,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: Colors.white.withOpacity(0.3),
                  fontSize: 14,
                  height: 1.5)),
        ],
      ),
    );
  }

  Color _getCategoryColor(String name) {
    switch (name) {
      case 'Linux':
        return const Color(0xFFFCC624);
      case 'bash':
        return const Color(0xFF4EAA25);
      case 'Docker':
        return const Color(0xFF2496ED);
      case 'MySQL':
        return const Color(0xFF003B57);
      case 'PHP':
        return const Color(0xFFFF2D20);
      case 'JavaScript':
        return const Color(0xFFF7DF1E);
      case 'HTML':
        return const Color(0xFFE34F26);
      case 'DevOps':
        return const Color(0xFF6366F1);
      case 'Networking':
        return const Color(0xFF06B6D4);
      case 'Programming':
        return const Color(0xFF8B5CF6);
      case 'Cloud':
        return const Color(0xFF0EA5E9);
      case 'Kubernetes':
        return const Color(0xFF326CE5);
      case 'Science':
        return const Color(0xFF10B981);
      case 'Sports':
        return const Color(0xFFEF4444);
      case 'History':
        return const Color(0xFFF59E0B);
      case 'Technology':
        return const Color(0xFF6366F1);
      default:
        return const Color(0xFF7C3AED);
    }
  }

  IconData _getIcon(String name) {
    switch (name) {
      case 'Linux':
        return Icons.terminal_rounded;
      case 'bash':
        return Icons.code_rounded;
      case 'Docker':
        return Icons.layers_rounded;
      case 'SQL':
        return Icons.table_chart_rounded;
      case 'MySQL':
        return Icons.storage_rounded;
      case 'PHP':
        return Icons.php_rounded;
      case 'JavaScript':
        return Icons.javascript_rounded;
      case 'WordPress':
        return Icons.wordpress_rounded;
      case 'HTML':
        return Icons.html_rounded;
      case 'DevOps':
        return Icons.settings_input_component_rounded;
      case 'Kubernetes':
        return Icons.hub_rounded;
      case 'Cloud':
        return Icons.cloud_outlined;
      case 'Programming':
        return Icons.code_rounded;
      case 'Networking':
        return Icons.router_rounded;
      case 'Science':
        return Icons.science_rounded;
      case 'Sports':
        return Icons.sports_basketball_rounded;
      case 'History':
        return Icons.history_edu_rounded;
      case 'Technology':
        return Icons.computer_rounded;
      case 'General Knowledge':
        return Icons.lightbulb_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  String _getRelativeDate(DateTime date) {
    final difference = DateTime.now().difference(date);
    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        return '${difference.inMinutes}m ago';
      }
      return '${difference.inHours}h ago';
    }
    if (difference.inDays == 1) return 'Yesterday';
    if (difference.inDays < 7) return '${difference.inDays}d ago';
    return '${(difference.inDays / 7).floor()}w ago';
  }
}
