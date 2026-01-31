import '../models/workout.dart';

List<WorkoutDay> get30DayPlan() {
  return [
    // --- WEEK 1: Adaptasiya ---
    WorkoutDay(
      dayNumber: 1,
      title: "Gün 1: Başlanğıc (Adaptasiya)",
      description: "Bədəni hərəkətə öyrəşdiririk.",
      durationMinutes: 20,
      exercises: [
        Exercise(name: "Jumping Jacks", duration: "30s"),
        Exercise(name: "Squats", repetitions: "3x10"),
        Exercise(name: "Push-ups (Diz üstə)", repetitions: "3x8"),
        Exercise(name: "Plank", duration: "20s"),
      ],
    ),
    WorkoutDay(
      dayNumber: 2,
      title: "Gün 2: Aşağı Bədən",
      description: "Ayaq əzələlərini gücləndiririk.",
      durationMinutes: 20,
      exercises: [
        Exercise(name: "High Knees", duration: "30s"),
        Exercise(name: "Lunges", repetitions: "3x10"),
        Exercise(name: "Squats", repetitions: "3x12"),
        Exercise(name: "Side Plank", duration: "20s"),
      ],
    ),
    WorkoutDay(
      dayNumber: 3,
      title: "Gün 3: Yuxarı Bədən",
      description: "Qol və çiyin əzələləri.",
      durationMinutes: 20,
      exercises: [
        Exercise(name: "Arm Circles", duration: "30s"),
        Exercise(name: "Shoulder Taps", repetitions: "3x10"),
        Exercise(name: "Push-ups", repetitions: "3x5"),
        Exercise(name: "Cobra Stretch", duration: "30s"),
      ],
    ),
    WorkoutDay(
      dayNumber: 4,
      title: "Gün 4: İstirahət və Dartınma",
      description: "Bərpa günü.",
      durationMinutes: 15,
      exercises: [
        Exercise(name: "Child's Pose", duration: "1m"),
        Exercise(name: "Cat-Cow Stretch", duration: "1m"),
        Exercise(name: "Hamstring Stretch", duration: "30s"),
      ],
    ),
    WorkoutDay(
      dayNumber: 5,
      title: "Gün 5: Full Body Cardio",
      description: "Ümumi yağ yandırma.",
      durationMinutes: 25,
      exercises: [
        Exercise(name: "Jumping Jacks", duration: "45s"),
        Exercise(name: "Burpees (Slow)", repetitions: "3x8"),
        Exercise(name: "Mountain Climbers", duration: "30s"),
        Exercise(name: "Plank", duration: "30s"),
      ],
    ),
    WorkoutDay(
      dayNumber: 6,
      title: "Gün 6: Core & Abs",
      description: "Qarın əzələləri.",
      durationMinutes: 20,
      exercises: [
        Exercise(name: "Crunches", repetitions: "3x15"),
        Exercise(name: "Leg Raises", repetitions: "3x10"),
        Exercise(name: "Russian Twist", repetitions: "3x20"),
        Exercise(name: "Plank", duration: "35s"),
      ],
    ),
    WorkoutDay(
      dayNumber: 7,
      title: "Gün 7: Aktiv İstirahət",
      description: "Yüngül gəzinti və ya yoqa.",
      durationMinutes: 15,
      exercises: [
        Exercise(name: "Neck Stretch", duration: "30s"),
        Exercise(name: "Shoulder Stretch", duration: "30s"),
        Exercise(name: "Full Body Stretch", duration: "2m"),
      ],
    ),

    // --- WEEK 2 ---
    WorkoutDay(
      dayNumber: 8,
      title: "Gün 8: Gücə Davam",
      description: "Yüklənməni artırırıq.",
      durationMinutes: 25,
      exercises: [
        Exercise(name: "Jumping Jacks", duration: "45s"),
        Exercise(name: "Squats", repetitions: "3x15"),
        Exercise(name: "Push-ups", repetitions: "3x8"),
        Exercise(name: "Plank", duration: "40s"),
      ],
    ),
     WorkoutDay(
      dayNumber: 9,
      title: "Gün 9: Ayaqlar və Core",
      description: "Aşağı bədən və qarın.",
      durationMinutes: 25,
      exercises: [
        Exercise(name: "Lunges", repetitions: "3x12"),
        Exercise(name: "Donkey Kicks", repetitions: "3x15"),
        Exercise(name: "Fire Hydrants", repetitions: "3x15"),
        Exercise(name: "Bicycle Crunches", duration: "40s"),
      ],
    ),
    // ... Fillers for brevity, assuming standard progression ... 
    WorkoutDay(
      dayNumber: 10,
      title: "Gün 10: Yuxarı Bədən Power",
      description: "Qollar.",
      durationMinutes: 25,
      exercises: [
        Exercise(name: "Tricep Dips", repetitions: "3x10"),
        Exercise(name: "Diamond Push-ups (Knees)", repetitions: "3x5"),
        Exercise(name: "Plank Ups", repetitions: "3x8"),
      ],
    ),
    WorkoutDay(
      dayNumber: 11,
      title: "Gün 11: Cardio Blast",
      description: "Tərləmə vaxtı!",
      durationMinutes: 25,
      exercises: [
        Exercise(name: "Burpees", repetitions: "3x10"),
        Exercise(name: "High Knees", duration: "45s"),
        Exercise(name: "Butt Kicks", duration: "45s"),
      ],
    ),
    WorkoutDay(
      dayNumber: 12,
      title: "Gün 12: Core Focus",
      description: "Six pack üçün.",
      durationMinutes: 20,
      exercises: [
        Exercise(name: "Sit-ups", repetitions: "3x15"),
        Exercise(name: "Flutter Kicks", duration: "40s"),
        Exercise(name: "Plank", duration: "45s"),
      ],
    ),
    WorkoutDay(
      dayNumber: 13,
      title: "Gün 13: Full Body Strength",
      description: "Bütün bədən.",
      durationMinutes: 30,
      exercises: [
        Exercise(name: "Squat Jumps", repetitions: "3x10"),
        Exercise(name: "Push-ups", repetitions: "3x10"),
        Exercise(name: "Lunges", repetitions: "3x12"),
      ],
    ),
     WorkoutDay(
      dayNumber: 14,
      title: "Gün 14: İstirahət",
      description: "Həftəsonu bərpası.",
      durationMinutes: 15,
      exercises: [
        Exercise(name: "Deep Breathing", duration: "3m"),
        Exercise(name: "Stretching Flow", duration: "10m"),
      ],
    ),

    // ... WEEK 3 & 4 (Simulated Progression) ...
    for (int i = 15; i < 30; i++)
       WorkoutDay(
        dayNumber: i,
        title: "Gün $i: İntensiv Məşq",
        description: "Dözümlülüyü artırırıq.",
        durationMinutes: 30,
        exercises: [
          Exercise(name: "Jumping Jacks", duration: "1m"),
          Exercise(name: "Squats", repetitions: "3x15"),
          Exercise(name: "Push-ups", repetitions: "3x10"),
          Exercise(name: "Plank", duration: "45s"),
        ],
      ),

    // --- DAY 30: Challenge ---
    WorkoutDay(
      dayNumber: 30,
      title: "Gün 30: Final Challenge!",
      description: "Bütün gücünü göstər!",
      durationMinutes: 35,
      exercises: [
        Exercise(name: "Burpees", repetitions: "3x12"),
        Exercise(name: "Jump Squats", repetitions: "3x15"),
        Exercise(name: "Mountain Climbers", duration: "1m"),
        Exercise(name: "Plank to Push-up", repetitions: "3x10"),
        Exercise(name: "Plank Hold", duration: "1m"),
      ],
    ),
  ];
}
