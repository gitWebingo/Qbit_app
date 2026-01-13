import 'package:http/http.dart' as http;
import 'package:qbit/models/category_model.dart';
import 'dart:convert';

class ApiService {
  static const String apiKey = 'RPFQzf642O2wT8uXqji7uZiwnaxbmBTjqfHuNQfc';
  static const String baseUrl = 'https://quizapi.io/api/v1';

  static Future<List<Category>> fetchCategories() async {
    try {
      final response = await http
          .get(
            Uri.parse('$baseUrl/categories?apiKey=$apiKey'),
          )
          .timeout(const Duration(seconds: 10));
      print(response.body);
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Category.fromJson(json)).toList();
      } else {
        // If API fails (like 429), use fallbacks
        return _getFallbackCategories();
      }
    } catch (e) {
      return _getFallbackCategories();
    }
  }

  static List<Category> _getFallbackCategories() {
    return [
      Category(id: 1, name: 'Linux'),
      Category(id: 2, name: 'DevOps'),
      Category(id: 3, name: 'Networking'),
      Category(id: 4, name: 'Programming'),
      Category(id: 5, name: 'Cloud'),
      Category(id: 6, name: 'Docker'),
      Category(id: 7, name: 'Kubernetes'),
    ];
  }

  static Future<List<Map<String, dynamic>>> fetchQuestions(
      String category) async {
    try {
      String queryParam = '';

      // Map UI names to API categories/tags
      if (category != 'General Knowledge') {
        final tags = [
          'HTML',
          'PHP',
          'MySQL',
          'WordPress',
          'JavaScript',
          'Python',
          'DevOps'
        ];
        if (tags.contains(category)) {
          queryParam = '&tags=$category';
        } else {
          queryParam = '&category=$category';
        }
      }

      final response = await http
          .get(
            Uri.parse(
                '$baseUrl/questions?apiKey=$apiKey$queryParam&difficulty=easy&limit=20'),
          )
          .timeout(const Duration(seconds: 15));
      print(response.body);
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((q) => _mapQuizApiToApp(q)).toList();
      } else {
        // Log the error and use fallbacks
        return _getFallbackQuestions(category);
      }
    } catch (e) {
      return _getFallbackQuestions(category);
    }
  }

  static List<Map<String, dynamic>> _getFallbackQuestions(String category) {
    // Provide a small set of high-quality questions if the API is rate-limited
    if (category == 'Linux') {
      return [
        {
          'question': 'Which command is used to list files in a directory?',
          'options': ['ls', 'cd', 'mkdir', 'rm'],
          'correctAnswer': 0,
          'explanation':
              '\'ls\' stands for list, and it is used to display the contents of a directory.',
        },
        {
          'question': 'What is the command to create a new directory?',
          'options': ['mkdir', 'rmdir', 'ls', 'cp'],
          'correctAnswer': 0,
          'explanation':
              '\'mkdir\' (Make Directory) is used to create a new folder.',
        },
      ];
    }

    // Default fallback for any category
    return [
      {
        'question': 'What does the acronym "API" stand for?',
        'options': [
          'Automated Program Interface',
          'Application Programming Interface',
          'Advanced Processing Index',
          'Applied Protocol Integration'
        ],
        'correctAnswer': 1,
        'explanation':
            'API stands for Application Programming Interface, a set of rules for building software.',
      },
      {
        'question': 'In web development, what does CSS stand for?',
        'options': [
          'Creative Style Sheets',
          'Computer Style Syntax',
          'Cascading Style Sheets',
          'Complex Sprite Sheets'
        ],
        'correctAnswer': 2,
        'explanation':
            'CSS stands for Cascading Style Sheets, used for styling the layout of web pages.',
      },
      {
        'question': 'Which of the following is a NoSQL database?',
        'options': ['MySQL', 'PostgreSQL', 'MongoDB', 'Oracle'],
        'correctAnswer': 2,
        'explanation': 'MongoDB is a popular document-oriented NoSQL database.',
      },
    ];
  }

  static Map<String, dynamic> _mapQuizApiToApp(
      Map<String, dynamic> apiQuestion) {
    Map<String, dynamic> answers = apiQuestion['answers'];
    Map<String, dynamic> correctAnswers = apiQuestion['correct_answers'];

    List<String> options = [];
    int correctAnswer = 0;

    int index = 0;
    answers.forEach((key, value) {
      if (value != null) {
        options.add(value);
        // API returns 'true' as a string, sometimes differently. Check for string or bool.
        final isCorrect = correctAnswers['${key}_correct'];
        if (isCorrect == 'true' || isCorrect == true) {
          correctAnswer = index;
        }
        index++;
      }
    });

    return {
      'question': apiQuestion['question'],
      'options': options,
      'correctAnswer': correctAnswer,
      'explanation': apiQuestion['explanation'] ?? 'No explanation available.',
      'tip': apiQuestion['tip'],
    };
  }
}
