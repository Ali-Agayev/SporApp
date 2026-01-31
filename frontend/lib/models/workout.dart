class Exercise {
  final String name;
  final String? repetitions; // e.g., "3x10"
  final String? duration; // e.g., "30s"
  final String? videoUrl; // Optional specific video for exercise

  Exercise({
    required this.name,
    this.repetitions,
    this.duration,
    this.videoUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'repetitions': repetitions,
      'duration': duration,
      'videoUrl': videoUrl,
    };
  }

  factory Exercise.fromMap(Map<String, dynamic> map) {
    return Exercise(
      name: map['name'] ?? '',
      repetitions: map['repetitions'],
      duration: map['duration'],
      videoUrl: map['videoUrl'],
    );
  }
}

class WorkoutDay {
  final int dayNumber;
  final String title;
  final String description;
  final int durationMinutes;
  final List<Exercise> exercises;
  final String? videoUrl; // Full workout video if available
  bool isCompleted;

  WorkoutDay({
    required this.dayNumber,
    required this.title,
    required this.description,
    required this.durationMinutes,
    required this.exercises,
    this.videoUrl,
    this.isCompleted = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'dayNumber': dayNumber,
      'title': title,
      'description': description,
      'durationMinutes': durationMinutes,
      'exercises': exercises.map((x) => x.toMap()).toList(),
      'videoUrl': videoUrl,
      'isCompleted': isCompleted,
    };
  }

  factory WorkoutDay.fromMap(Map<String, dynamic> map) {
    return WorkoutDay(
      dayNumber: map['dayNumber']?.toInt() ?? 0,
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      durationMinutes: map['durationMinutes']?.toInt() ?? 0,
      exercises: List<Exercise>.from(
          map['exercises']?.map((x) => Exercise.fromMap(x)) ?? []),
      videoUrl: map['videoUrl'],
      isCompleted: map['isCompleted'] ?? false,
    );
  }
}
