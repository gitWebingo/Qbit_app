import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:qbit/services/api_service.dart';
import 'package:qbit/models/category_model.dart' as model;

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _userName = 'Guest';
  late Future<List<model.Category>> _categoriesFuture;

  @override
  void initState() {
    super.initState();
    _loadUserName();
    _categoriesFuture = ApiService.fetchCategories();
  }

  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('userName') ?? 'Guest';
    });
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
      case 'CSS':
        return Icons.palette_rounded;
      case 'Python':
        return Icons.smart_toy_rounded;
      case 'Java':
        return Icons.coffee_rounded;
      case 'C++':
        return Icons.memory_rounded;
      case 'React':
        return Icons.auto_awesome_rounded;
      case 'Angular':
        return Icons.change_history_rounded;
      case 'Vue':
        return Icons.view_in_ar_rounded;
      case 'Node.js':
        return Icons.dns_rounded;
      case 'NodeJs':
        return Icons.dns_rounded;
      case 'Django':
        return Icons.bolt_rounded;
      case 'Laravel':
        return Icons.diamond_rounded;
      case 'Ruby':
        return Icons.diamond_outlined;
      case 'Go':
        return Icons.speed_rounded;
      case 'Rust':
        return Icons.shield_rounded;
      case 'Swift':
        return Icons.apple_rounded;
      case 'Kotlin':
        return Icons.android_rounded;
      case 'DevOps':
        return Icons.settings_input_component_rounded;
      case 'AWS':
        return Icons.cloud_rounded;
      case 'Azure':
        return Icons.cloud_queue_rounded;
      case 'GCP':
        return Icons.cloud_circle_rounded;
      case 'Cloud':
        return Icons.cloud_outlined;
      case 'Kubernetes':
        return Icons.hub_rounded;
      case 'Git':
        return Icons.account_tree_rounded;
      case 'GitHub':
        return Icons.source_rounded;
      case 'CI/CD':
        return Icons.sync_rounded;
      case 'Networking':
        return Icons.router_rounded;
      case 'Security':
        return Icons.security_rounded;
      case 'Database':
        return Icons.dns_outlined;
      case 'MongoDB':
        return Icons.grain_rounded;
      case 'PostgreSQL':
        return Icons.view_module_rounded;
      case 'Postgres':
        return Icons.view_module_rounded;
      case 'Redis':
        return Icons.flash_on_rounded;
      case 'API':
        return Icons.api_rounded;
      case 'REST':
        return Icons.http_rounded;
      case 'GraphQL':
        return Icons.graphic_eq_rounded;
      case 'Microservices':
        return Icons.apps_rounded;
      case 'Serverless':
        return Icons.functions_rounded;
      case 'Blockchain':
        return Icons.link_rounded;
      case 'AI':
        return Icons.psychology_rounded;
      case 'ML':
        return Icons.model_training_rounded;
      case 'Data Science':
        return Icons.analytics_rounded;
      case 'Big Data':
        return Icons.storage_outlined;
      case 'IoT':
        return Icons.sensors_rounded;
      case 'Mobile':
        return Icons.phone_android_rounded;
      case 'Web':
        return Icons.web_rounded;
      case 'CMS':
        return Icons.article_rounded;
      case 'Code':
        return Icons.integration_instructions_rounded;
      case 'Programming':
        return Icons.code_off_rounded;
      case 'Algorithms':
        return Icons.account_tree_outlined;
      case 'Data Structures':
        return Icons.schema_rounded;
      case 'Testing':
        return Icons.bug_report_rounded;
      case 'Agile':
        return Icons.directions_run_rounded;
      case 'Scrum':
        return Icons.groups_rounded;
      case 'Technology':
        return Icons.computer_rounded;
      case 'Science':
        return Icons.science_rounded;
      case 'Sports':
        return Icons.sports_basketball_rounded;
      case 'History':
        return Icons.history_edu_rounded;
      case 'Geography':
        return Icons.public_rounded;
      case 'Mathematics':
        return Icons.calculate_rounded;
      case 'Physics':
        return Icons.science_outlined;
      case 'Chemistry':
        return Icons.biotech_rounded;
      case 'Biology':
        return Icons.eco_rounded;
      case 'Literature':
        return Icons.menu_book_rounded;
      case 'Art':
        return Icons.brush_rounded;
      case 'Music':
        return Icons.music_note_rounded;
      case 'Film':
        return Icons.movie_rounded;
      case 'Gaming':
        return Icons.sports_esports_rounded;
      case 'Business':
        return Icons.business_center_rounded;
      case 'Finance':
        return Icons.attach_money_rounded;
      case 'Marketing':
        return Icons.campaign_rounded;
      case 'Design':
        return Icons.design_services_rounded;
      case 'UX/UI':
        return Icons.draw_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 120.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(),
                      const SizedBox(height: 25),

                      // Section title removed for the first card to make it stand out as a hero element
                      _buildWelcomeCard(),
                      const SizedBox(height: 25),

                      FutureBuilder<List<model.Category>>(
                          future: _categoriesFuture,
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const Center(
                                  child: CircularProgressIndicator(
                                      color: Colors.white24));
                            }
                            if (snapshot.hasError) {
                              return Text('Error: ${snapshot.error}',
                                  style:
                                      const TextStyle(color: Colors.redAccent));
                            }
                            if (!snapshot.hasData || snapshot.data!.isEmpty) {
                              return const Text('Loading topics...',
                                  style: TextStyle(color: Colors.white));
                            }

                            final allCategories = snapshot.data!;
                            final topics = allCategories.take(4).toList();

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildSectionHeader('Explore Topics',
                                    onSeeAll: () {
                                  Navigator.pushNamed(context, '/categories');
                                }),
                                const SizedBox(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: topics.map((topic) {
                                    return _buildTopicChip(
                                      topic.name,
                                      _getIcon(topic.name),
                                    );
                                  }).toList(),
                                ),
                                const SizedBox(height: 25),
                                _buildSectionHeader('Featured Quizzes'),
                                const SizedBox(height: 20),
                                _buildFeaturedQuizzes(context, allCategories),
                              ],
                            );
                          }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.1),
                  width: 1,
                ),
              ),
              child: CircleAvatar(
                radius: 25,
                backgroundColor: Colors.white.withOpacity(0.05),
                child:    Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset('assets/qbitlogo.png', ),
                ),
              ),
            ),

            const SizedBox(height: 12),
            Text(
              'Hello, $_userName',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w300, // Thinner, more elegant font
                color: Colors.white,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Let\'s learn something new today',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.5),
                letterSpacing: 0.2,
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/profile');
          },
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1,
              ),
            ),
            child: CircleAvatar(
              radius: 22,
              backgroundColor: Colors.white.withOpacity(0.05),
              child: const Icon(Icons.person, color: Colors.white, size: 24),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03), // Very subtle glass effect
        borderRadius: BorderRadius.circular(32), // More rounded
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Minimal Badge
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color:
                        const Color(0xFFEAB308).withOpacity(0.1), // Gold tint
                    borderRadius: BorderRadius.circular(100),
                    border: Border.all(
                        color: const Color(0xFFEAB308).withOpacity(0.3)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star_rounded,
                          color: Color(0xFFEAB308), size: 14),
                      const SizedBox(width: 4),
                      Text(
                        'Daily Bonus',
                        style: TextStyle(
                            color: const Color(0xFFEAB308).withOpacity(0.9),
                            fontSize: 12,
                            fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                Image.asset('assets/qbitlogo1.png',
                    height: 48,
                    width: 48,
                    color: Colors.white.withOpacity(0.3),
                    colorBlendMode: BlendMode.srcIn)
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Claim your extra\npoints today',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w400,
                color: Colors.white,
                height: 1.1,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/quiz-intro');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'Play Daily Quiz',
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      letterSpacing: 0.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, {VoidCallback? onSeeAll}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Colors.white,
            letterSpacing: 0.2,
          ),
        ),
        if (onSeeAll != null)
          InkWell(
            onTap: onSeeAll,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: Row(
                children: [
                  Text(
                    'See more',
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.7), fontSize: 13),
                  ),
                  const SizedBox(width: 2),
                  Icon(Icons.arrow_forward_ios_rounded,
                      size: 12, color: Colors.white.withOpacity(0.7)),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTopicList() {
    final topics = [
      {'icon': Icons.sports_baseball_outlined, 'label': 'Sports'},
      {'icon': Icons.computer, 'label': 'Technology'},
      {'icon': Icons.history_edu_outlined, 'label': 'History'},
      {'icon': Icons.science_rounded, 'label': 'Science'},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: topics.map((topic) {
        return _buildTopicChip(
          topic['label'] as String,
          topic['icon'] as IconData,
        );
      }).toList(),
    );
  }

  Widget _buildTopicChip(String label, IconData icon) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/categories');
      },
      child: Column(
        children: [
          Container(
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.03),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.08)),
            ),
            child: Icon(icon, color: Colors.white.withOpacity(0.8), size: 28),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.6),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedQuizzes(
      BuildContext context, List<model.Category> allCategories) {
    if (allCategories.isEmpty) return const SizedBox.shrink();

    // Pick two interesting categories to feature
    final cat1 = allCategories.length > 5 ? allCategories[5] : allCategories[0];
    final cat2 = allCategories.length > 2 ? allCategories[2] : allCategories[1];

    return Row(
      children: [
        Expanded(
          child: _buildQuizCard(
            cat1.name,
            'Master the basics',
            _getIcon(cat1.name),
            context,
            cat1.name,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildQuizCard(
            cat2.name,
            'Challenge yourself',
            _getIcon(cat2.name),
            context,
            cat2.name,
          ),
        ),
      ],
    );
  }

  Widget _buildQuizCard(
    String title,
    String subtitle,
    IconData icon,
    BuildContext context,
    String categoryName,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/quiz-intro',
          arguments: categoryName,
        );
      },
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.03),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colors.white.withOpacity(0.08)),
        ),
        child: Stack(
          children: [
            // Watermark Icon
            Positioned(
              right: -10,
              top: -10,
              child: Icon(
                icon,
                size: 100,
                color: Colors.white.withOpacity(0.03),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.05),
                    ),
                    child: Icon(icon, color: Colors.white, size: 24),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.4),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
