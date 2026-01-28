import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
class NeuraStatsPage extends StatefulWidget {
  const NeuraStatsPage({super.key});

  @override
  State<NeuraStatsPage> createState() => _NeuraStatsPageState();
}

class _NeuraStatsPageState extends State<NeuraStatsPage> {
  int selectedTab = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E1220),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title: const Text("Stats", style: TextStyle(color: Colors.white),),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.menu, color: Colors.white),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            _tabs(),
            const SizedBox(height: 20),
            _sectionTitle("Monthly Activity"),
            _chart(),
            const SizedBox(height: 20),
            _statsCards(),
            const SizedBox(height: 20),
            _sectionTitle("Task Breakdown"),
            _taskTile("Design Mockups", "Overdue", Colors.redAccent),
            _taskTile("Meeting with Team", "In Progress", Colors.purpleAccent),
            _taskTile("Code Review", "Scheduled", Colors.cyanAccent),
          ],
        ),
      ),
    );
  }

  // 🔘 Tabs
  Widget _tabs() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1F36),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: List.generate(3, (i) {
          final titles = ["Weekly", "Weekly", "Monthly"];
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => selectedTab = i),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: selectedTab == i
                      ? Colors.blueAccent
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  titles[i],
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // 📈 Chart
  Widget _chart() {
    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          titlesData: FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(0, 20),
                FlSpot(1, 25),
                FlSpot(2, 18),
                FlSpot(3, 40),
                FlSpot(4, 28),
                FlSpot(5, 35),
                FlSpot(6, 55),
              ],
              isCurved: true,
              gradient: const LinearGradient(
                colors: [Colors.purpleAccent, Colors.blueAccent],
              ),
              barWidth: 4,
              dotData: FlDotData(show: false),
            )
          ],
        ),
      ),
    );
  }

  // 📦 Stats cards
  Widget _statsCards() {
    return Row(
      children: [
        _infoCard("62 hrs", "Focus Time", Colors.purpleAccent),
        const SizedBox(width: 12),
        _infoCard("486", "Tasks Completed", Colors.blueAccent),
      ],
    );
  }

  Widget _infoCard(String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1F36),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value,
                style: TextStyle(
                    color: color,
                    fontSize: 22,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(label,
                style: const TextStyle(color: Colors.white54)),
          ],
        ),
      ),
    );
  }

  // 📝 Task tile
  Widget _taskTile(String title, String status, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1F36),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 6, backgroundColor: color),
          const SizedBox(width: 12),
          Expanded(
            child: Text(title,
                style: const TextStyle(color: Colors.white)),
          ),
          Text(status,
              style: TextStyle(color: color, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16),
      ),
    );
  }
}


