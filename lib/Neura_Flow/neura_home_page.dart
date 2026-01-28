import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:neura_flow/Neura_Flow/neura_goals_page.dart';
import 'package:neura_flow/Neura_Flow/neura_stats_page.dart';

class NeuraHomePage extends StatefulWidget {
  const NeuraHomePage({super.key});

  @override
  State<NeuraHomePage> createState() => _NeuraHomePageState();
}

class _NeuraHomePageState extends State<NeuraHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E1220),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              _header(),
              const SizedBox(height: 20),
              _productivityCard(),
              const SizedBox(height: 20),
              _weeklyActivity(),
              const SizedBox(height: 20),
              _bottomCards(),
            ],
          ),
        ),
      ),
    );
  }

  // 👋 Header
  Widget _header() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome back,",
                style: TextStyle(color: Colors.white54)),
            SizedBox(height: 4),
            Text("Anna 👋",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold)),
          ],
        ),
        Icon(Icons.notifications, color: Colors.white),
      ],
    );
  }

  // 🔵 Productivity summary
  Widget _productivityCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Productivity summary",
                    style: TextStyle(color: Colors.white)),
                SizedBox(height: 16),
                Text("24",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
                Text("Tasks completed",
                    style: TextStyle(color: Colors.white54)),
                SizedBox(height: 12),
                Text("7",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold)),
                Text("Tasks pending",
                    style: TextStyle(color: Colors.white54)),
              ],
            ),
          ),
          _circleProgress(),
        ],
      ),
    );
  }

  // 🟣 Fake circle progress
  Widget _circleProgress() {
    return Container(
      width: 110,
      height: 110,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const SweepGradient(
          colors: [Colors.purpleAccent, Colors.blueAccent],
          stops: [0.68, 0.68],
        ),
      ),
      child: const Center(
        child: CircleAvatar(
          radius: 45,
          backgroundColor: Color(0xFF1A1F36),
          child: Text(
            "68%",
            style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  // 📊 Weekly activity (fake bar chart)
  Widget _weeklyActivity() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Weekly Activity",
            style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(6, (i) {
            final heights = [60.0, 90, 70, 110, 140, 160];
            return Container(
              width: 20,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                gradient: const LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.purpleAccent, Colors.blueAccent],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  // 📦 Bottom cards
  Widget _bottomCards() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: _cardDecoration(),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Today",
                    style: TextStyle(color: Colors.white)),
                SizedBox(height: 10),
                Text("Complete presentation",
                    style: TextStyle(color: Colors.white54)),
                SizedBox(height: 6),
                Text("Design meeting\n11:00 AM",
                    style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: _cardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Goals Progress",
                    style: TextStyle(color: Colors.white)),
                const SizedBox(height: 10),
                const Text("4 of 6 goals completed",
                    style: TextStyle(color: Colors.white54)),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: 0.66,
                  backgroundColor: Colors.white24,
                  color: Colors.purpleAccent,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(10),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: const Color(0xFF1A1F36),
      borderRadius: BorderRadius.circular(20),
    );
  }
}


