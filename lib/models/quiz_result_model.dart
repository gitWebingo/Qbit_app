/// Model class for storing quiz result data
/// Used with Hive for local storage
class QuizResult {
  final String id;
  final String category;
  final int score;
  final int totalPoints;
  final int correctAnswers;
  final int totalQuestions;
  final DateTime completedAt;
  final int timeTakenSeconds;
  final List<Map<String, dynamic>>? questions;
  final List<int?>? userAnswers;
  final int xpEarned;
  final List<String> achievementsUnlocked;

  QuizResult({
    required this.id,
    required this.category,
    required this.score,
    required this.totalPoints,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.completedAt,
    this.timeTakenSeconds = 0,
    this.questions,
    this.userAnswers,
    this.xpEarned = 0,
    this.achievementsUnlocked = const [],
  });

  /// Calculate percentage score
  int get percentage =>
      totalPoints > 0 ? ((score / totalPoints) * 100).round() : 0;

  /// Check if quiz was passed (80% or above)
  bool get passed => percentage >= 80;

  /// Convert to Map for Hive storage
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'category': category,
      'score': score,
      'totalPoints': totalPoints,
      'correctAnswers': correctAnswers,
      'totalQuestions': totalQuestions,
      'completedAt': completedAt.toIso8601String(),
      'timeTakenSeconds': timeTakenSeconds,
      'questions': questions,
      'userAnswers': userAnswers,
      'xpEarned': xpEarned,
      'achievementsUnlocked': achievementsUnlocked,
    };
  }

  /// Create from Map (from Hive storage)
  factory QuizResult.fromMap(Map<String, dynamic> map) {
    return QuizResult(
      id: map['id'] ?? '',
      category: map['category'] ?? 'General',
      score: map['score'] ?? 0,
      totalPoints: map['totalPoints'] ?? map['total'] ?? 0,
      correctAnswers: map['correctAnswers'] ?? (map['score'] ?? 0) ~/ 10,
      totalQuestions: map['totalQuestions'] ??
          (map['totalPoints'] ?? map['total'] ?? 0) ~/ 10,
      completedAt: map['completedAt'] != null
          ? DateTime.parse(map['completedAt'])
          : (map['date'] != null
              ? DateTime.parse(map['date'])
              : DateTime.now()),
      timeTakenSeconds: map['timeTakenSeconds'] ?? 0,
      questions: map['questions'] != null
          ? List<Map<String, dynamic>>.from(map['questions'])
          : null,
      userAnswers: map['userAnswers'] != null
          ? List<int?>.from(map['userAnswers'])
          : null,
      xpEarned: map['xpEarned'] ?? 0,
      achievementsUnlocked: map['achievementsUnlocked'] != null
          ? List<String>.from(map['achievementsUnlocked'])
          : [],
    );
  }
}

/// Model for user statistics
class UserStats {
  final int totalXp;
  final int level;
  final int totalQuizzes;
  final int totalCorrectAnswers;
  final int totalQuestionsAnswered;
  final int currentStreak;
  final int bestStreak;
  final int totalTimeSpent; // in seconds
  final Map<String, int> categoryQuizCount;
  final Map<String, int> categoryCorrectAnswers;
  final List<String> unlockedAchievements;
  final DateTime? lastQuizDate;

  UserStats({
    this.totalXp = 0,
    this.level = 1,
    this.totalQuizzes = 0,
    this.totalCorrectAnswers = 0,
    this.totalQuestionsAnswered = 0,
    this.currentStreak = 0,
    this.bestStreak = 0,
    this.totalTimeSpent = 0,
    this.categoryQuizCount = const {},
    this.categoryCorrectAnswers = const {},
    this.unlockedAchievements = const [],
    this.lastQuizDate,
  });

  /// Calculate overall accuracy
  int get accuracy => totalQuestionsAnswered > 0
      ? ((totalCorrectAnswers / totalQuestionsAnswered) * 100).round()
      : 0;

  /// Calculate XP needed for next level
  int get xpForNextLevel => level * 100;

  /// Calculate XP progress to next level
  double get levelProgress => (totalXp % 100) / 100;

  Map<String, dynamic> toMap() {
    return {
      'totalXp': totalXp,
      'level': level,
      'totalQuizzes': totalQuizzes,
      'totalCorrectAnswers': totalCorrectAnswers,
      'totalQuestionsAnswered': totalQuestionsAnswered,
      'currentStreak': currentStreak,
      'bestStreak': bestStreak,
      'totalTimeSpent': totalTimeSpent,
      'categoryQuizCount': categoryQuizCount,
      'categoryCorrectAnswers': categoryCorrectAnswers,
      'unlockedAchievements': unlockedAchievements,
      'lastQuizDate': lastQuizDate?.toIso8601String(),
    };
  }

  factory UserStats.fromMap(Map<String, dynamic> map) {
    return UserStats(
      totalXp: map['totalXp'] ?? 0,
      level: map['level'] ?? 1,
      totalQuizzes: map['totalQuizzes'] ?? 0,
      totalCorrectAnswers: map['totalCorrectAnswers'] ?? 0,
      totalQuestionsAnswered: map['totalQuestionsAnswered'] ?? 0,
      currentStreak: map['currentStreak'] ?? 0,
      bestStreak: map['bestStreak'] ?? 0,
      totalTimeSpent: map['totalTimeSpent'] ?? 0,
      categoryQuizCount: map['categoryQuizCount'] != null
          ? Map<String, int>.from(map['categoryQuizCount'])
          : {},
      categoryCorrectAnswers: map['categoryCorrectAnswers'] != null
          ? Map<String, int>.from(map['categoryCorrectAnswers'])
          : {},
      unlockedAchievements: map['unlockedAchievements'] != null
          ? List<String>.from(map['unlockedAchievements'])
          : [],
      lastQuizDate: map['lastQuizDate'] != null
          ? DateTime.parse(map['lastQuizDate'])
          : null,
    );
  }

  /// Create a copy with updated values
  UserStats copyWith({
    int? totalXp,
    int? level,
    int? totalQuizzes,
    int? totalCorrectAnswers,
    int? totalQuestionsAnswered,
    int? currentStreak,
    int? bestStreak,
    int? totalTimeSpent,
    Map<String, int>? categoryQuizCount,
    Map<String, int>? categoryCorrectAnswers,
    List<String>? unlockedAchievements,
    DateTime? lastQuizDate,
  }) {
    return UserStats(
      totalXp: totalXp ?? this.totalXp,
      level: level ?? this.level,
      totalQuizzes: totalQuizzes ?? this.totalQuizzes,
      totalCorrectAnswers: totalCorrectAnswers ?? this.totalCorrectAnswers,
      totalQuestionsAnswered:
          totalQuestionsAnswered ?? this.totalQuestionsAnswered,
      currentStreak: currentStreak ?? this.currentStreak,
      bestStreak: bestStreak ?? this.bestStreak,
      totalTimeSpent: totalTimeSpent ?? this.totalTimeSpent,
      categoryQuizCount: categoryQuizCount ?? this.categoryQuizCount,
      categoryCorrectAnswers:
          categoryCorrectAnswers ?? this.categoryCorrectAnswers,
      unlockedAchievements: unlockedAchievements ?? this.unlockedAchievements,
      lastQuizDate: lastQuizDate ?? this.lastQuizDate,
    );
  }
}

/// Achievement definitions
class Achievement {
  final String id;
  final String name;
  final String description;
  final String icon;
  final int xpReward;

  const Achievement({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    this.xpReward = 50,
  });

  static const List<Achievement> allAchievements = [
    Achievement(
      id: 'first_quiz',
      name: 'First Steps',
      description: 'Complete your first quiz',
      icon: '🎯',
      xpReward: 50,
    ),
    Achievement(
      id: 'perfect_score',
      name: 'Perfectionist',
      description: 'Get 100% on any quiz',
      icon: '🏆',
      xpReward: 100,
    ),
    Achievement(
      id: 'streak_3',
      name: 'On Fire',
      description: 'Get 3 quizzes in a row with 80%+',
      icon: '🔥',
      xpReward: 75,
    ),
    Achievement(
      id: 'streak_7',
      name: 'Unstoppable',
      description: 'Get 7 quizzes in a row with 80%+',
      icon: '⚡',
      xpReward: 150,
    ),
    Achievement(
      id: 'quiz_master_10',
      name: 'Quiz Enthusiast',
      description: 'Complete 10 quizzes',
      icon: '📚',
      xpReward: 100,
    ),
    Achievement(
      id: 'quiz_master_50',
      name: 'Quiz Master',
      description: 'Complete 50 quizzes',
      icon: '👑',
      xpReward: 250,
    ),
    Achievement(
      id: 'category_explorer',
      name: 'Explorer',
      description: 'Complete quizzes in 5 different categories',
      icon: '🧭',
      xpReward: 100,
    ),
    Achievement(
      id: 'speed_demon',
      name: 'Speed Demon',
      description: 'Complete a quiz in under 1 minute with 80%+',
      icon: '⏱️',
      xpReward: 100,
    ),
    Achievement(
      id: 'linux_expert',
      name: 'Linux Expert',
      description: 'Get 100% on a Linux quiz',
      icon: '🐧',
      xpReward: 75,
    ),
    Achievement(
      id: 'docker_pro',
      name: 'Docker Pro',
      description: 'Get 100% on a Docker quiz',
      icon: '🐳',
      xpReward: 75,
    ),
  ];

  static Achievement? getById(String id) {
    try {
      return allAchievements.firstWhere((a) => a.id == id);
    } catch (_) {
      return null;
    }
  }
}
