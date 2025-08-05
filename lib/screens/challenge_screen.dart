import 'package:fitness/models/workout_model.dart';
import 'package:fitness/screens/workout_detail.dart';
import 'package:fitness/widgets/satisticsprogress.dart';
import 'package:fitness/widgets/weekdays_container.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChallengeScreen extends StatelessWidget {
  const ChallengeScreen(
      {super.key, required this.challengeName, required this.btcolor,required this.workout});
  final String challengeName;
  final Color btcolor;
  final Workout workout;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 22, 63),
      appBar: AppBar(
        title: Text(
          challengeName,
          style: GoogleFonts.poppins(fontSize: 20, color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 27, 22, 63),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          // Main Content
          SingleChildScrollView(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Track your progress and stay consistent!",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  StatisticsBar(color: btcolor,label: "Completed",percentage: 0,),
                  const SizedBox(height: 16.0),
                  _buildWeekCard(context, "Week 1", 1, 7, Colors.green, true),
                  const SizedBox(height: 12.0),
                  _buildWeekCard(context, "Week 2", 0, 7, Colors.grey, false),
                  const SizedBox(height: 12.0),
                  _buildWeekCard(context, "Week 3", 0, 7, Colors.grey, false),
                  const SizedBox(height: 12.0),
                  _buildWeekCard(context, "Week 4", 0, 7, Colors.grey, false),
                  const SizedBox(height: 100.0), // Space for FAB
                ],
              ),
            ),
          ),

          // Centered FAB
          Positioned(
            bottom: 16,
            left: MediaQuery.of(context).size.width * 0.1,
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.8,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=>WorkoutDetail(workout: workout,)));
                },
                child: Text(
                  "Continue",
                  style: GoogleFonts.poppins(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(40),
                  backgroundColor: btcolor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeekCard(BuildContext context, String title, int completedDays,
      int totalDays, Color iconColor, bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 38, 34, 80),
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: btcolor,
            blurRadius: 6.0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.check_circle, color: iconColor),
                  const SizedBox(width: 8.0),
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Text(
                "$completedDays/$totalDays",
                style: GoogleFonts.poppins(
                  color: Colors.white70,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          WeekdaysContainer(isactive: isActive),
        ],
      ),
    );
  }
}
