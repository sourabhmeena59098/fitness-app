import 'package:flutter/material.dart';

import 'dart:async';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: FitnessPage());
  }
}

class FitnessPage extends StatefulWidget {
  @override
  _FitnessPageState createState() => _FitnessPageState();
}

class _FitnessPageState extends State<FitnessPage> {
  int steps = 6500;
  int goal = 10000;
  int calories = 420;
  double water = 5;
  int timerSec = 30;
  Timer? timer;
  bool timerRunning = false;

  List<int> weekSteps = [4500, 7000, 6500, 8200, 5800, 9000, 6500];
  List<String> weekDays = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"];

  List<Map<String, dynamic>> workouts = [
    {
      "name": "Morning Walk",
      "cal": "180 kcal",
      "time": "30 min",
      "icon": Icons.directions_walk,
      "color": Colors.green,
    },
    {
      "name": "Push Ups - 3 Sets",
      "cal": "120 kcal",
      "time": "15 min",
      "icon": Icons.fitness_center,
      "color": Colors.orange,
    },
    {
      "name": "Yoga & Stretching",
      "cal": "90 kcal",
      "time": "20 min",
      "icon": Icons.self_improvement,
      "color": Colors.purple,
    },
    {
      "name": "Cycling",
      "cal": "250 kcal",
      "time": "40 min",
      "icon": Icons.directions_bike,
      "color": Colors.blue,
    },
  ];

  void startTimer() {
    if (timerRunning) {
      timer?.cancel();
      setState(() => timerRunning = false);
      return;
    }
    setState(() {
      timerRunning = true;
    });
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      setState(() {
        if (timerSec > 0)
          timerSec--;
        else {
          t.cancel();
          timerRunning = false;
          timerSec = 30;
        }
      });
    });
  }

  void showBMI() {
    TextEditingController h = TextEditingController();
    TextEditingController w = TextEditingController();
    String result = "";
    showDialog(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (context, setD) => AlertDialog(
          title: Text("BMI Calculator"),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: h,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Height in cm - 170",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 10),
              TextField(
                controller: w,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Weight in kg - 65",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 12),
              if (result.isNotEmpty)
                Text(
                  result,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.green,
                  ),
                ),
            ],
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                double hh = (double.tryParse(h.text) ?? 0) / 100;
                double ww = double.tryParse(w.text) ?? 0;
                if (hh > 0 && ww > 0) {
                  double bmi = ww / (hh * hh);
                  String cat = bmi < 18.5
                      ? "Underweight"
                      : bmi < 25
                      ? "Fit - Perfect! 💪"
                      : bmi < 30
                      ? "Overweight"
                      : "Obese";
                  setD(() => result = "BMI: ${bmi.toStringAsFixed(1)} - $cat");
                }
              },
              child: Text("Calculate"),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double progress = steps / goal;
    return Scaffold(
      backgroundColor: Color(0xFFF5F3FF),
      appBar: AppBar(
        title: Text(
          "Fitness Pro 💪",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: showBMI,
            icon: Icon(Icons.monitor_weight, color: Colors.purple),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // STEPS CARD
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepOrange, Colors.orangeAccent],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Today's Steps",
                        style: TextStyle(color: Colors.white70),
                      ),
                      GestureDetector(
                        onTap: () =>
                            setState(() => goal = goal == 10000 ? 8000 : 10000),
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "Goal: $goal - Tap to Change",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 5),
                  Text(
                    "$steps",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "steps out of $goal goal",
                    style: TextStyle(color: Colors.white70),
                  ),
                  SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                      backgroundColor: Colors.white30,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => setState(() {
                            steps += 500;
                            calories += 25;
                            weekSteps[6] = steps;
                          }),
                          child: Text("+500 Steps"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.deepOrange,
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => setState(() {
                            steps = 0;
                            calories = 0;
                          }),
                          child: Text("Reset"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black26,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            // 3 SMALL CARDS
            Row(
              children: [
                Expanded(
                  child: _miniCard("🔥 Calories", "$calories kcal", Colors.red),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _miniCard(
                    "💧 Water",
                    "${water.toInt()} / 8 Glass",
                    Colors.teal,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _miniCard(
                    "🏋️ Workouts",
                    "${workouts.length} Done",
                    Colors.blue,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () => setState(() => water++),
              icon: Icon(Icons.local_drink),
              label: Text("Drink Water +1"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
              ),
            ),
            SizedBox(height: 20),
            // WEEKLY CHART
            Text(
              "Weekly Progress",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(7, (i) {
                  double h = (weekSteps[i] / 10000) * 100;
                  bool isToday = i == 6;
                  return Column(
                    children: [
                      Text(
                        "${(weekSteps[i] / 1000).toStringAsFixed(1)}k",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: isToday ? Colors.deepOrange : Colors.grey,
                        ),
                      ),
                      SizedBox(height: 4),
                      Container(
                        width: 28,
                        height: h.clamp(15, 100),
                        decoration: BoxDecoration(
                          color: isToday
                              ? Colors.deepOrange
                              : Colors.orange.shade200,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        weekDays[i],
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isToday ? Colors.deepOrange : Colors.black,
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ),
            SizedBox(height: 20),
            // TIMER
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Workout Timer",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          "$timerSec sec remaining",
                          style: TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton(
                    onPressed: startTimer,
                    child: Text(timerRunning ? "Pause" : "Start 30s"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.yellow,
                      foregroundColor: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Today's Activities",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            ...workouts
                .map(
                  (w) => Container(
                    margin: EdgeInsets.only(bottom: 10),
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: w['color'].withOpacity(0.15),
                          child: Icon(w['icon'], color: w['color']),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            w['name'],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              w['cal'],
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              w['time'],
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ],
        ),
      ),
    );
  }

  Widget _miniCard(String t, String v, Color c) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Text(t, style: TextStyle(fontSize: 11, color: Colors.grey)),
          SizedBox(height: 4),
          Text(
            v,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: c,
              fontSize: 13,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
