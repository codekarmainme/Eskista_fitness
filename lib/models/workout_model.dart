
class Workout {
  final String id;
  final String title;
  final List<String> workouts;
  final String description;
  final String assetimage;
  final String level;
  final bool isbookmarked;

  const Workout({
    required this.id,
    required this.description,
    required this.assetimage,
    required this.title,
    required this.workouts,
    required this.level,
    this.isbookmarked=false,
  });

  // Convert a Workout object to JSON
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'workouts': workouts,
      'description': description,
      'assetimage': assetimage,
      'level': level,
    };
  }

  // Create a Workout object from JSON
  factory Workout.fromJson(Map<String, dynamic> json) {
    return Workout(
      id:json['id'],
      title: json['title'],
      workouts: List<String>.from(json['workouts']),
      description: json['description'],
      assetimage: json['assetimage'],
      level: json['level'],
    );
  }
}
