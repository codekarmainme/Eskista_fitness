import 'package:flutter/material.dart';
import 'package:fitness/widgets/workout_container.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../service/bookmarks.dart';
import '../models/workout_model.dart';

class BookmarkScreen extends StatelessWidget {
  const BookmarkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final workoutProvider = Provider.of<WorkoutProvider>(context);
    final bookmarkedWorkouts = workoutProvider.bookmarkedWorkouts;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 22, 63),
      body: SafeArea(
        child: Container(
          color: const Color.fromARGB(255, 27, 22, 63),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Bookmark Workouts",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              // List of Bookmarked Workouts
              Expanded(
                child: bookmarkedWorkouts.isNotEmpty
                    ? ListView.builder(
                        itemCount: bookmarkedWorkouts.length,
                        itemBuilder: (context, index) {
                          final workout = bookmarkedWorkouts[index];
                          return WorkoutContainer(workout: workout);
                        },
                      )
                    : Center(
                        child: Text(
                          "No workouts bookmarked yet!",
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            color: Colors.white54,
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
