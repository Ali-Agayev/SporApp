import 'package:flutter/material.dart';
import '../models/workout.dart';
import '../data/workout_data.dart';
// import 'package:video_player/video_player.dart';

class WorkoutDetailScreen extends StatefulWidget {
  final int dayId;
  const WorkoutDetailScreen({super.key, required this.dayId});

  @override
  State<WorkoutDetailScreen> createState() => _WorkoutDetailScreenState();
}

class _WorkoutDetailScreenState extends State<WorkoutDetailScreen> {
  late WorkoutDay workoutDay;
  bool isCompleted = false;

  @override
  void initState() {
    super.initState();
    // In real app, fetch efficiently. Here list is small.
    workoutDay = get30DayPlan().firstWhere((d) => d.dayNumber == widget.dayId);
    isCompleted = workoutDay.isCompleted;
  }

  void _completeWorkout() {
    setState(() {
      isCompleted = true;
      // Update global/local state (In real app, update Firestore)
      workoutDay.isCompleted = true; 
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Təbriklər! ${workoutDay.title} tamamlandı!")),
    );
    
    Future.delayed(Duration(seconds: 1), () {
      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(workoutDay.title),
      ),
      body: Column(
        children: [
          // Video Placeholder
          Container(
            height: 200,
            width: double.infinity,
            color: Colors.black12,
            child: Center(
              child: Icon(Icons.play_circle_outline, size: 64, color: Colors.black54),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              workoutDay.description,
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
          ),
          Divider(),
          Expanded(
            child: ListView.separated(
              itemCount: workoutDay.exercises.length,
              separatorBuilder: (c, i) => Divider(),
              itemBuilder: (context, index) {
                final exercise = workoutDay.exercises[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.black,
                    child: Text("${index + 1}", style: TextStyle(color: Colors.white)),
                  ),
                  title: Text(exercise.name, style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(
                    exercise.repetitions ?? exercise.duration ?? "",
                    style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w600),
                  ),
                  trailing: Icon(Icons.info_outline, color: Colors.grey),
                  onTap: () {
                    // Show exercise details/video popup
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          onPressed: isCompleted ? null : _completeWorkout,
          style: ElevatedButton.styleFrom(
             backgroundColor: isCompleted ? Colors.green : Colors.black,
             padding: EdgeInsets.symmetric(vertical: 20),
          ),
          child: Text(
            isCompleted ? "TAMAMLANDI" : "MƏŞQİ BİTİR",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
