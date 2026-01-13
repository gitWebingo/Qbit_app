import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:qbit/services/api_service.dart';
import 'package:qbit/models/category_model.dart' as model;

class CategoryListScreen extends StatefulWidget {
  const CategoryListScreen({Key? key}) : super(key: key);

  @override
  State<CategoryListScreen> createState() => _CategoryListScreenState();
}

class _CategoryListScreenState extends State<CategoryListScreen> {
  late Future<List<model.Category>> _categoriesFuture;

  @override
  void initState() {
    super.initState();
    _categoriesFuture = ApiService.fetchCategories();
  }

  IconData _getIcon(String name) {
    switch (name) {
      case 'Linux': return Icons.terminal_rounded;
      case 'bash': return Icons.code_rounded;
      case 'Docker': return Icons.layers_rounded;
      case 'SQL': return Icons.table_chart_rounded;
      case 'MySQL': return Icons.storage_rounded;
      case 'PHP': return Icons.php_rounded;
      case 'JavaScript': return Icons.javascript_rounded;
      case 'WordPress': return Icons.wordpress_rounded;
      case 'HTML': return Icons.html_rounded;
      case 'CSS': return Icons.palette_rounded;
      case 'Python': return Icons.smart_toy_rounded;
      case 'Java': return Icons.coffee_rounded;
      case 'C++': return Icons.memory_rounded;
      case 'React': return Icons.auto_awesome_rounded;
      case 'Angular': return Icons.change_history_rounded;
      case 'Vue': return Icons.view_in_ar_rounded;
      case 'Node.js': return Icons.dns_rounded;
      case 'NodeJs': return Icons.dns_rounded;
      case 'Django': return Icons.bolt_rounded;
      case 'Laravel': return Icons.diamond_rounded;
      case 'Ruby': return Icons.diamond_outlined;
      case 'Go': return Icons.speed_rounded;
      case 'Rust': return Icons.shield_rounded;
      case 'Swift': return Icons.apple_rounded;
      case 'Kotlin': return Icons.android_rounded;
      case 'DevOps': return Icons.settings_input_component_rounded;
      case 'AWS': return Icons.cloud_rounded;
      case 'Azure': return Icons.cloud_queue_rounded;
      case 'GCP': return Icons.cloud_circle_rounded;
      case 'Cloud': return Icons.cloud_outlined;
      case 'Kubernetes': return Icons.hub_rounded;
      case 'Git': return Icons.account_tree_rounded;
      case 'GitHub': return Icons.source_rounded;
      case 'CI/CD': return Icons.sync_rounded;
      case 'Networking': return Icons.router_rounded;
      case 'Security': return Icons.security_rounded;
      case 'Database': return Icons.dns_outlined;
      case 'MongoDB': return Icons.grain_rounded;
      case 'PostgreSQL': return Icons.view_module_rounded;
      case 'Postgres': return Icons.view_module_rounded;
      case 'Redis': return Icons.flash_on_rounded;
      case 'API': return Icons.api_rounded;
      case 'REST': return Icons.http_rounded;
      case 'GraphQL': return Icons.graphic_eq_rounded;
      case 'Microservices': return Icons.apps_rounded;
      case 'Serverless': return Icons.functions_rounded;
      case 'Blockchain': return Icons.link_rounded;
      case 'AI': return Icons.psychology_rounded;
      case 'ML': return Icons.model_training_rounded;
      case 'Data Science': return Icons.analytics_rounded;
      case 'Big Data': return Icons.storage_outlined;
      case 'IoT': return Icons.sensors_rounded;
      case 'Mobile': return Icons.phone_android_rounded;
      case 'Web': return Icons.web_rounded;
      case 'CMS': return Icons.article_rounded;
      case 'Code': return Icons.integration_instructions_rounded;
      case 'Programming': return Icons.code_off_rounded;
      case 'Algorithms': return Icons.account_tree_outlined;
      case 'Data Structures': return Icons.schema_rounded;
      case 'Testing': return Icons.bug_report_rounded;
      case 'Agile': return Icons.directions_run_rounded;
      case 'Scrum': return Icons.groups_rounded;
      case 'Technology': return Icons.computer_rounded;
      case 'Science': return Icons.science_rounded;
      case 'Sports': return Icons.sports_basketball_rounded;
      case 'History': return Icons.history_edu_rounded;
      case 'Geography': return Icons.public_rounded;
      case 'Mathematics': return Icons.calculate_rounded;
      case 'Physics': return Icons.science_outlined;
      case 'Chemistry': return Icons.biotech_rounded;
      case 'Biology': return Icons.eco_rounded;
      case 'Literature': return Icons.menu_book_rounded;
      case 'Art': return Icons.brush_rounded;
      case 'Music': return Icons.music_note_rounded;
      case 'Film': return Icons.movie_rounded;
      case 'Gaming': return Icons.sports_esports_rounded;
      case 'Business': return Icons.business_center_rounded;
      case 'Finance': return Icons.attach_money_rounded;
      case 'Marketing': return Icons.campaign_rounded;
      case 'Design': return Icons.design_services_rounded;
      case 'UX/UI': return Icons.draw_rounded;
      default: return Icons.category_rounded;
    }
  }

  Color _getColor(String name) {
    switch (name) {
      case 'Linux': return const Color(0xFFFCC624);
      case 'bash': return const Color(0xFF4EAA25);
      case 'Docker': return const Color(0xFF2496ED);
      case 'SQL':
      case 'MySQL': return const Color(0xFF003B57);
      case 'React': return const Color(0xFF61DAFB);
      case 'Laravel': 
      case 'PHP': return const Color(0xFFFF2D20);
      case 'Django': return const Color(0xFF092E20);
      case 'NodeJs': 
      case 'JavaScript': return const Color(0xFF339933);
      case 'WordPress': return const Color(0xFF21759B);
      case 'HTML': return const Color(0xFFE34F26);
      case 'Science': return const Color(0xFF3B82F6);
      case 'Sports': return const Color(0xFF10B981);
      case 'Technology': return const Color(0xFF9333EA);
      default: return Colors.blueAccent;
    }
  }

  @override
  Widget build(BuildContext context) {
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
                  Color(0xFF020617), // Slate-950 (Deepest dark)
                  Color(0xFF0F172A), // Slate-900
                  Color(0xFF1E293B), // Slate-800
                ],
                stops: [0.2, 0.6, 1.0],
              ),
            ),
          ),
          
          // 3. Content
          SafeArea(
            child: Column(
              children: [
                _buildHeader(),
                Expanded(
                  child: FutureBuilder<List<model.Category>>(
                    future: _categoriesFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator(color: Color(0xFF7C3AED)));
                      } else if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.white)));
                      } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                        return const Center(child: Text('No categories found', style: TextStyle(color: Colors.white)));
                      }

                      final apiCategories = snapshot.data!;
                      return SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 10),
                            _buildCategoryGrid(apiCategories),
                            const SizedBox(height: 100), // Bottom padding
                          ],
                        ),
                      );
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

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Row(
        children: [
          if (Navigator.canPop(context))
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: GestureDetector(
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
            ),
          const SizedBox(width: 4),
          const Text(
            'Explore Topics',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w300,
              color: Colors.white,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryGrid(List<model.Category> categories) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.85, // Taller cards
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return _buildCategoryCard(categories[index]);
      },
    );
  }

  Widget _buildCategoryCard(model.Category category) {
    final icon = _getIcon(category.name);
    final color = _getColor(category.name);

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/quiz-intro',
          arguments: category.name,
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.04), // Slightly less transparent for visibility
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withOpacity(0.08)),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.1), // Top-left shine
                  Colors.white.withOpacity(0.0),
                ],
              ),
            ),
            child: Stack(
              children: [
                // Watermark Icon - Larger and Artistic
                Positioned(
                  right: -25,
                  bottom: -25,
                  child: Transform.rotate(
                    angle: -0.2, // Slight tilt for dynamism
                    child: Icon(
                      icon,
                      size: 130,
                      color: Colors.white.withOpacity(0.02),
                    ),
                  ),
                ),
                
                Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Icon Badge with Neon Glow
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: color.withOpacity(0.2),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: color.withOpacity(0.2),
                              blurRadius: 20,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Icon(
                          icon,
                          color: color,
                          size: 30,
                        ),
                      ),
                      
                      // Info Section
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            category.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(
                                Icons.trending_up_rounded, 
                                size: 14, 
                                color: Colors.white.withOpacity(0.4)
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Interactive Quiz',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withOpacity(0.4),
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
