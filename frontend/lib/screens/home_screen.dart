import 'package:flutter/material.dart';
import '../models/workout.dart';
import '../data/workout_data.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // In a real app, fetch this from Provider/Firestore
  List<WorkoutDay> workoutPlan = get30DayPlan();

  int get completedDays => workoutPlan.where((d) => d.isCompleted).length;

  @override
  Widget build(BuildContext context) {
    double progress = completedDays / 30;

    return Scaffold(
      appBar: AppBar(
        title: const Text("30 Günlük Plan"),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          )
        ],
      ),
      body: Column(
        children: [
          // Header Progress Section
          Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Tərəqqi", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text("$completedDays/30 Gün", style: TextStyle(fontSize: 16)),
                  ],
                ),
                SizedBox(height: 10),
                LinearPercentIndicator(
                  lineHeight: 14.0,
                  percent: progress,
                  backgroundColor: Colors.grey[200],
                  progressColor: Colors.black,
                  barRadius: const Radius.circular(10),
                  animation: true,
                ),
              ],
            ),
          ),
          
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: workoutPlan.length,
              itemBuilder: (context, index) {
                final day = workoutPlan[index];
                final isActive = index == completedDays; // Next day to do
                final isLocked = index > completedDays;
                
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: isActive ? 4 : 1,
                  color: isActive ? Colors.black : Colors.white,
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    title: Text(
                      day.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isActive ? Colors.white : Colors.black,
                      ),
                    ),
                    subtitle: Text(
                      "${day.durationMinutes} dəq • ${day.exercises.length} hərəkət",
                      style: TextStyle(color: isActive ? Colors.white70 : Colors.grey),
                    ),
                    trailing: isLocked 
                        ? Icon(Icons.lock, color: Colors.grey)
                        : day.isCompleted 
                            ? Icon(Icons.check_circle, color: Colors.green)
                            : Icon(Icons.play_circle_fill, color: Colors.white, size: 32),
                    onTap: isLocked ? null : () {
                       Navigator.pushNamed(
                         context, 
                         '/workout', 
                         arguments: {'dayId': day.dayNumber}
                       ).then((_) {
                         // Refresh state when coming back (dummy setstate)
                         setState(() {});
                       });
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
