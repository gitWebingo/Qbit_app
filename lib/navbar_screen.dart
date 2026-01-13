import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:qbit/category_list_screen.dart';
import 'home_screen.dart';
import 'statistic_screen.dart';
import 'profile_screen.dart';

class NavBarScreen extends StatefulWidget {
  const NavBarScreen({Key? key}) : super(key: key);

  @override
  State<NavBarScreen> createState() => _NavBarScreenState();
}

class _NavBarScreenState extends State<NavBarScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const CategoryListScreen(),
    const StatisticsScreen(),
    const ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // Important for floating effect over content
      body: _screens[_selectedIndex],
      bottomNavigationBar: SafeArea(
        child: Container(
          height: 70,
          margin: const EdgeInsets.only(left: 24, right: 24, bottom: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B), // Slate-800
            borderRadius: BorderRadius.circular(40),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildNavItem(
                index: 0,
                icon: CupertinoIcons.home,
                label: 'Home',
                isSelected: _selectedIndex == 0,
              ),
              _buildNavItem(
                index: 1,
                icon: CupertinoIcons.book, // Leaderboard/Stats icon approximation
                label: 'Courses',
                isSelected: _selectedIndex == 1,
              ),
              _buildNavItem(
                index: 2,
                icon: CupertinoIcons.chart_bar_alt_fill, // Wallet icon approximation
                label: 'Stats',
                isSelected: _selectedIndex == 2,
              ),
              _buildProfileItem(
                index: 3,
                isSelected: _selectedIndex == 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String label,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(
          horizontal: isSelected ? 20 : 12,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF0F172A) : Colors.transparent, // Slate-900 when selected
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : const Color(0xFF94A3B8), // White vs Slate-400
              size: 24,
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem({
    required int index,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: Container(
        padding: const EdgeInsets.all(2), // Border width
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isSelected ? Colors.white : Colors.transparent,
            width: 2,
          ),
        ),
        child: CircleAvatar(
          radius: 16,
          backgroundColor: const Color(0xFF334155),
          backgroundImage: const NetworkImage(
              'https://i.pravatar.cc/150?img=5'), // Placeholder image
          // Fallback if network fails
          child: const Icon(Icons.person, size: 16, color: Colors.white),
        ),
      ),
    );
  }
}
