import 'package:flutter/material.dart';
import 'package:neura_flow/Neura_Flow/neura_goals_page.dart';
import 'package:neura_flow/Neura_Flow/neura_home_page.dart';
import 'package:neura_flow/Neura_Flow/neura_stats_page.dart';

class NeuraControlPage extends StatefulWidget {
  const NeuraControlPage({super.key});

  @override
  State<NeuraControlPage> createState() => _NeuraControlPageState();
}

class _NeuraControlPageState extends State<NeuraControlPage> {
  PageController _controller = PageController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade900,
      body: PageView(
        controller: _controller,
        onPageChanged: (value) {
          _currentIndex = value;
          setState(() {});
        },
        children: [
          NeuraHomePage(),
          NeuraGoalsPage(),
          NeuraStatsPage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Color(0xFF1E1E2C),
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        currentIndex: _currentIndex,
        onTap: (index) {
          _currentIndex = index;
          setState(() {
            _controller.jumpToPage(_currentIndex);
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.flag), label: 'Goals'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Stats'),
        ],
      ),
    );
    ;
  }
}
