import 'package:fitness/widgets/video_list_container.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fitness/models/workout_model.dart';
import 'package:fitness/service/bookmarks.dart';
import 'package:provider/provider.dart';
class WorkoutDetail extends StatelessWidget {
  const WorkoutDetail({super.key,required this.workout});
  final Workout workout;

  @override
  Widget build(BuildContext context) {
    final workoutprovider=Provider.of<WorkoutProvider>(context);
    bool isBookmarked = workoutprovider.bookmarkedWorkouts.any((w) => w.id == workout.id);

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 22, 63),
      body: SingleChildScrollView(
          child: Container(
        height: MediaQuery.of(context).size.height,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.asset(
                  "assets/images/woman.jpg",
                  fit: BoxFit.cover,
                  height: MediaQuery.of(context).size.height,
                  width: MediaQuery.of(context).size.width,
                ),
                Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(30.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: (){
                              Navigator.pop(context);
                            },
                            child: GestureDetector(
                              child: Icon(
                                Icons.arrow_back_ios,
                                color: Colors.green,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap:  () async {
                                 await workoutprovider.toggleBookmarkWorkout(workout);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      isBookmarked
                                          ? "Workout removed from bookmarks!"
                                          : "Workout added to bookmarks!",
                                          style: GoogleFonts.poppins(),
                                    ),
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                              },
                            child: FaIcon(isBookmarked? FontAwesomeIcons.solidBookmark:FontAwesomeIcons.bookmark,
                                color: Colors.green,),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.20,
                    ),
                    ClipPath(
                      clipper: MyClipper(),
                      child: Container(
                        height: MediaQuery.of(context).size.height * 0.65,
                        decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.transparent,
                            ),
                            gradient: LinearGradient(
                                colors: [
                                  Color.fromARGB(255, 27, 22, 63),
                                  Colors.black54,
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight)),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ListView(
                            children: [
                              Text(
                                "${workout.title} | ${workout.level}",
                                style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700),
                              ),
                              Text(
                                workout.description,
                                style: GoogleFonts.poppins(color: Colors.white,fontSize:12),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  children: [
                                    FaIcon(
                                      FontAwesomeIcons.clock,
                                      color: Colors.green,
                                    ),
                                    Text(
                                      "  5 min",
                                      style: GoogleFonts.poppins(
                                          color: Colors.white),
                                    )
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("Rounds",
                                    style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold)),
                              ),
                              VideoListContainer(title:workout.workouts[0],imageURL:workout.assetimage,),
                              SizedBox(height: 10,),
                              VideoListContainer(title:workout.workouts[1],imageURL:workout.assetimage),
                               SizedBox(height: 10,),
                              VideoListContainer(title:workout.workouts[2],imageURL:workout.assetimage),
                              
                            
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                )
              ],
            ),
          ],
        ),
      )),
    );
  }
}

class MyClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    // Start from the top left
    path.moveTo(0, 0);
    // Draw a wave at the top
    path.quadraticBezierTo(size.width * 0.25, 30, size.width * 0.5, 20);
    path.quadraticBezierTo(size.width * 0.75, 10, size.width, 30);
    // Draw straight line to the bottom right
    path.lineTo(size.width, size.height);
    // Draw straight line to the bottom left
    path.lineTo(0, size.height);
    // Close the path by drawing line back to the starting point
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}