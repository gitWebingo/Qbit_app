import 'package:hive_flutter/hive_flutter.dart';
import 'package:qbit/models/quiz_result_model.dart';

/// Service for managing quiz data storage using Hive
class QuizStorageService {
  static const String _quizHistoryBox = 'quiz_history';
  static const String _userStatsBox = 'user_stats';
  static const String _statsKey = 'stats';

  static Box? _historyBox;
  static Box? _statsBox;
  static bool _isInitialized = false;

  /// Initialize Hive and open boxes
  static Future<void> init() async {
    if (_isInitialized) return;

    try {
      await Hive.initFlutter();
      _historyBox = await Hive.openBox(_quizHistoryBox);
      _statsBox = await Hive.openBox(_userStatsBox);
      _isInitialized = true;
    } catch (e) {
      print('Error initializing Hive: $e');
      _isInitialized = false;
    }
  }

  /// Ensure boxes are open
  static Future<Box> _getHistoryBox() async {
    if (_historyBox != null && _historyBox!.isOpen) {
      return _historyBox!;
    }

    try {
      if (!Hive.isBoxOpen(_quizHistoryBox)) {
        _historyBox = await Hive.openBox(_quizHistoryBox);
      } else {
        _historyBox = Hive.box(_quizHistoryBox);
      }
      return _historyBox!;
    } catch (e) {
      print('Error opening history box: $e');
      // Try to initialize Hive if not done
      await init();
      return _historyBox ?? await Hive.openBox(_quizHistoryBox);
    }
  }

  static Future<Box> _getStatsBox() async {
    if (_statsBox != null && _statsBox!.isOpen) {
      return _statsBox!;
    }

    try {
      if (!Hive.isBoxOpen(_userStatsBox)) {
        _statsBox = await Hive.openBox(_userStatsBox);
      } else {
        _statsBox = Hive.box(_userStatsBox);
      }
      return _statsBox!;
    } catch (e) {
      print('Error opening stats box: $e');
      // Try to initialize Hive if not done
      await init();
      return _statsBox ?? await Hive.openBox(_userStatsBox);
    }
  }

  /// Save a quiz result and update stats
  static Future<QuizResult> saveQuizResult({
    required String category,
    required int score,
    required int totalQuestions,
    required List<Map<String, dynamic>> questions,
    required List<int?> userAnswers,
    int timeTakenSeconds = 0,
  }) async {
    final box = await _getHistoryBox();

    // Calculate values
    final totalPoints = totalQuestions * 10;
    final correctAnswers = (score / 10).floor();
    final percentage =
        totalPoints > 0 ? ((score / totalPoints) * 100).round() : 0;

    // Calculate XP earned (base + bonus for high scores)
    int xpEarned = score; // 1 XP per point
    if (percentage >= 100) {
      xpEarned += 50; // Perfect score bonus
    } else if (percentage >= 80) {
      xpEarned += 25; // Good score bonus
    }

    // Check for achievements
    final achievements = await _checkAchievements(
      category: category,
      percentage: percentage,
      correctAnswers: correctAnswers,
      totalQuestions: totalQuestions,
      timeTakenSeconds: timeTakenSeconds,
    );

    // Create result
    final result = QuizResult(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      category: category,
      score: score,
      totalPoints: totalPoints,
      correctAnswers: correctAnswers,
      totalQuestions: totalQuestions,
      completedAt: DateTime.now(),
      timeTakenSeconds: timeTakenSeconds,
      questions: questions,
      userAnswers: userAnswers,
      xpEarned: xpEarned,
      achievementsUnlocked: achievements,
    );

    // Get existing history - ensure it's a mutable list
    final rawHistory = box.get('results', defaultValue: []);
    final List<dynamic> history = List<dynamic>.from(rawHistory as List);

    // Add new result at the beginning
    history.insert(0, result.toMap());

    // Keep only last 50 results
    if (history.length > 50) {
      history.removeRange(50, history.length);
    }

    // Save to Hive
    await box.put('results', history);

    // Update user stats
    await _updateUserStats(result);

    return result;
  }

  /// Get quiz history
  static Future<List<QuizResult>> getQuizHistory() async {
    try {
      final box = await _getHistoryBox();
      final rawHistory = box.get('results', defaultValue: []);
      final List<dynamic> history = List<dynamic>.from(rawHistory as List);

      return history
          .map((item) {
            // Handle explicit casting nicely
            try {
              final map = Map<String, dynamic>.from(item as Map);
              return QuizResult.fromMap(map);
            } catch (e) {
              print('Error parsing quiz result: $e');
              return null; // Skip invalid items
            }
          })
          .whereType<QuizResult>()
          .toList(); // Filter out nulls
    } catch (e) {
      print('Error getting quiz history: $e');
      return [];
    }
  }

  /// Get user stats
  static Future<UserStats> getUserStats() async {
    try {
      final box = await _getStatsBox();
      final data = box.get(_statsKey);

      if (data == null) {
        return UserStats();
      }

      return UserStats.fromMap(Map<String, dynamic>.from(data as Map));
    } catch (e) {
      print('Error getting user stats: $e');
      return UserStats();
    }
  }

  /// Update user stats after quiz completion
  static Future<void> _updateUserStats(QuizResult result) async {
    final box = await _getStatsBox();
    final currentStats = await getUserStats();

    // Calculate new streak
    int newStreak = currentStats.currentStreak;
    if (result.passed) {
      // Check if this is continuing a streak (within 24 hours of last quiz)
      if (currentStats.lastQuizDate != null) {
        final difference =
            DateTime.now().difference(currentStats.lastQuizDate!);
        if (difference.inHours < 48) {
          newStreak = currentStats.currentStreak + 1;
        } else {
          newStreak = 1;
        }
      } else {
        newStreak = 1;
      }
    } else {
      newStreak = 0;
    }

    // Update category counts
    final newCategoryQuizCount =
        Map<String, int>.from(currentStats.categoryQuizCount);
    newCategoryQuizCount[result.category] =
        (newCategoryQuizCount[result.category] ?? 0) + 1;

    final newCategoryCorrect =
        Map<String, int>.from(currentStats.categoryCorrectAnswers);
    newCategoryCorrect[result.category] =
        (newCategoryCorrect[result.category] ?? 0) + result.correctAnswers;

    // Calculate new level
    final newTotalXp = currentStats.totalXp + result.xpEarned;
    final newLevel = (newTotalXp / 100).floor() + 1;

    // Merge achievements
    final newAchievements =
        List<String>.from(currentStats.unlockedAchievements);
    for (final achievement in result.achievementsUnlocked) {
      if (!newAchievements.contains(achievement)) {
        newAchievements.add(achievement);
      }
    }

    final updatedStats = currentStats.copyWith(
      totalXp: newTotalXp,
      level: newLevel,
      totalQuizzes: currentStats.totalQuizzes + 1,
      totalCorrectAnswers:
          currentStats.totalCorrectAnswers + result.correctAnswers,
      totalQuestionsAnswered:
          currentStats.totalQuestionsAnswered + result.totalQuestions,
      currentStreak: newStreak,
      bestStreak: newStreak > currentStats.bestStreak
          ? newStreak
          : currentStats.bestStreak,
      totalTimeSpent: currentStats.totalTimeSpent + result.timeTakenSeconds,
      categoryQuizCount: newCategoryQuizCount,
      categoryCorrectAnswers: newCategoryCorrect,
      unlockedAchievements: newAchievements,
      lastQuizDate: DateTime.now(),
    );

    await box.put(_statsKey, updatedStats.toMap());
  }

  /// Check for newly unlocked achievements
  static Future<List<String>> _checkAchievements({
    required String category,
    required int percentage,
    required int correctAnswers,
    required int totalQuestions,
    required int timeTakenSeconds,
  }) async {
    final currentStats = await getUserStats();
    final newAchievements = <String>[];

    // First quiz achievement
    if (currentStats.totalQuizzes == 0) {
      newAchievements.add('first_quiz');
    }

    // Perfect score achievement
    if (percentage == 100) {
      if (!currentStats.unlockedAchievements.contains('perfect_score')) {
        newAchievements.add('perfect_score');
      }

      // Category-specific perfect score
      if (category == 'Linux' &&
          !currentStats.unlockedAchievements.contains('linux_expert')) {
        newAchievements.add('linux_expert');
      }
      if (category == 'Docker' &&
          !currentStats.unlockedAchievements.contains('docker_pro')) {
        newAchievements.add('docker_pro');
      }
    }

    // Streak achievements
    if (percentage >= 80) {
      final newStreak = currentStats.currentStreak + 1;
      if (newStreak >= 3 &&
          !currentStats.unlockedAchievements.contains('streak_3')) {
        newAchievements.add('streak_3');
      }
      if (newStreak >= 7 &&
          !currentStats.unlockedAchievements.contains('streak_7')) {
        newAchievements.add('streak_7');
      }
    }

    // Quiz count achievements
    final newQuizCount = currentStats.totalQuizzes + 1;
    if (newQuizCount >= 10 &&
        !currentStats.unlockedAchievements.contains('quiz_master_10')) {
      newAchievements.add('quiz_master_10');
    }
    if (newQuizCount >= 50 &&
        !currentStats.unlockedAchievements.contains('quiz_master_50')) {
      newAchievements.add('quiz_master_50');
    }

    // Category explorer
    final categories = Set<String>.from(currentStats.categoryQuizCount.keys);
    categories.add(category);
    if (categories.length >= 5 &&
        !currentStats.unlockedAchievements.contains('category_explorer')) {
      newAchievements.add('category_explorer');
    }

    // Speed demon
    if (timeTakenSeconds > 0 && timeTakenSeconds < 60 && percentage >= 80) {
      if (!currentStats.unlockedAchievements.contains('speed_demon')) {
        newAchievements.add('speed_demon');
      }
    }

    return newAchievements;
  }

  /// Get category performance data
  static Future<Map<String, Map<String, dynamic>>>
      getCategoryPerformance() async {
    final history = await getQuizHistory();
    final Map<String, Map<String, dynamic>> performance = {};

    for (final quiz in history) {
      if (!performance.containsKey(quiz.category)) {
        performance[quiz.category] = {
          'score': 0,
          'total': 0,
          'count': 0,
          'correct': 0,
          'questions': 0,
        };
      }

      performance[quiz.category]!['score'] =
          (performance[quiz.category]!['score'] as int) + quiz.score;
      performance[quiz.category]!['total'] =
          (performance[quiz.category]!['total'] as int) + quiz.totalPoints;
      performance[quiz.category]!['count'] =
          (performance[quiz.category]!['count'] as int) + 1;
      performance[quiz.category]!['correct'] =
          (performance[quiz.category]!['correct'] as int) + quiz.correctAnswers;
      performance[quiz.category]!['questions'] =
          (performance[quiz.category]!['questions'] as int) +
              quiz.totalQuestions;
    }

    return performance;
  }

  /// Clear all quiz data (for testing/reset)
  static Future<void> clearAllData() async {
    final historyBox = await _getHistoryBox();
    final statsBox = await _getStatsBox();

    await historyBox.clear();
    await statsBox.clear();
  }

  /// Get total XP
  static Future<int> getTotalXp() async {
    final stats = await getUserStats();
    return stats.totalXp;
  }

  /// Get current level
  static Future<int> getLevel() async {
    final stats = await getUserStats();
    return stats.level;
  }

  /// Get unlocked achievements
  static Future<List<Achievement>> getUnlockedAchievements() async {
    final stats = await getUserStats();
    return stats.unlockedAchievements
        .map((id) => Achievement.getById(id))
        .where((a) => a != null)
        .cast<Achievement>()
        .toList();
  }
}
