import 'package:flutter/material.dart';

class NeuraGoalsPage extends StatefulWidget {
  const NeuraGoalsPage({super.key});

  @override
  State<NeuraGoalsPage> createState() => _NeuraGoalsPageState();
}

class _NeuraGoalsPageState extends State<NeuraGoalsPage> {
  bool readPages = true;
  bool morningWorkout = true;
  bool checkEmails = false;

  double progress = 0.65;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E1220),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        title: const Text(
          "Goals",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white,),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.rocket_launch, color: Colors.white),
            onPressed: () {},
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            _card(
              child: ListTile(
                title: const Text(
                  "Goals Overview",
                  style: TextStyle(color: Colors.white),
                ),
                trailing: const Icon(Icons.chevron_right, color: Colors.white),
              ),
            ),

            const SizedBox(height: 20),

            _sectionTitle("Daily Targets"),
            _card(
              child: Column(
                children: [
                  _checkTile("Read 10 pages", readPages, (v) {
                    setState(() => readPages = v);
                  }),
                  _checkTile("Morning workout", morningWorkout, (v) {
                    setState(() => morningWorkout = v);
                  }),
                  _checkTile("Check emails", checkEmails, (v) {
                    setState(() => checkEmails = v);
                  }),
                ],
              ),
            ),

            const SizedBox(height: 20),

            _sectionTitle("Milestones"),
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Launch New Website",
                    style: TextStyle(color: Colors.white),
                  ),
                  const SizedBox(height: 10),

                  LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.white24,
                    color: Colors.purpleAccent,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(10),
                  ),

                  const SizedBox(height: 8),
                  const Text(
                    "40 Hours tracked",
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                  ),

                  const Divider(color: Colors.white24),

                  _milestoneItem("Setup website framework"),
                  _milestoneItem("Design new UI components"),
                  _milestoneItem("Finish development"),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _checkTile(String text, bool value, Function(bool) onChanged) {
    return CheckboxListTile(
      value: value,
      onChanged: (v) => onChanged(v!),
      activeColor: Colors.cyanAccent,
      title: Text(text, style: const TextStyle(color: Colors.white)),
      controlAffinity: ListTileControlAffinity.trailing,
    );
  }

  Widget _milestoneItem(String text) {
    return ListTile(
      title: Text(text, style: const TextStyle(color: Colors.white70)),
      trailing: const Icon(Icons.chevron_right, color: Colors.white38),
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
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _card({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1A1F36),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(12),
      child: child,
    );
  }
}


