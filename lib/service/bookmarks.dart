import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:fitness/models/workout_model.dart';
class WorkoutProvider with ChangeNotifier {
  List<Workout> _bookmarkedWorkouts = [];
  List<Workout> get bookmarkedWorkouts => _bookmarkedWorkouts;

 Future<void> loadBookmarkedWorkouts() async {
    final prefs = await SharedPreferences.getInstance();
    String? workoutsJson = prefs.getString('bookmarkedWorkouts');
    if (workoutsJson != null) {
      List<dynamic> decodedList = jsonDecode(workoutsJson);
      _bookmarkedWorkouts = decodedList.map((json) => Workout.fromJson(json)).toList();
    } else {
      _bookmarkedWorkouts = [];
    }
    notifyListeners();
  }
  Future<void> toggleBookmarkWorkout(Workout workout) async {
    final prefs = await SharedPreferences.getInstance();

    // Check if the workout is already bookmarked
    bool isBookmarked = _bookmarkedWorkouts.any((w) => w.id == workout.id);

    if (isBookmarked) {
      // Unbookmark if already bookmarked
      _bookmarkedWorkouts.removeWhere((w) => w.id == workout.id);
    } else {
      // Add to bookmarks if not bookmarked
      _bookmarkedWorkouts.add(workout);
    }

    // Save updated list to SharedPreferences
    String workoutsJson = jsonEncode(_bookmarkedWorkouts.map((w) => w.toJson()).toList());
    await prefs.setString('bookmarkedWorkouts', workoutsJson);

    notifyListeners();
  }
  }

 