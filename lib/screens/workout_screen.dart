import 'package:fitness/service/profile.dart';
import 'package:fitness/widgets/workout_container.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:fitness/models/workout_model.dart';
class WorkoutScreen extends StatefulWidget {
  const WorkoutScreen({super.key});

  @override
  State<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends State<WorkoutScreen> {
  void initState() {
    super.initState();
    _initializeGenderState();
  }

  bool isFemale = false;
  void _initializeGenderState() async {
    final _profileProvider =
        Provider.of<ProfileProvider>(context, listen: false);
    String Gender = await _profileProvider.checkgenderStatus();
    Gender == 'Female'
        ? setState(() {
            isFemale = true;
          })
        : setState(() {
            isFemale = false;
          });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 22, 63),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Container(
            width: double.infinity,
            color: Color.fromARGB(255, 27, 22, 63),
            child: Column(
              children: [
                Container(
                  height: MediaQuery.of(context).size.height / 2,
                  child: ListView(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          "Continue Training",
                          style: GoogleFonts.poppins(
                              fontSize: 20,
                              color: Colors.green,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                      WorkoutContainer(
                        workout: Workout(
                          id: "1",
                          assetimage: isFemale
                            ? "assets/images/femalechest.jpg"
                            : "assets/images/menchest.jpg",
                        title: "Chest",
                        level: "Medium",
                        workouts: ["Push-Ups", "Bench Press", "Dumbbell Flyes"],
                        description: " Builds foundational chest strength and endurance without equipment."),
                      ),
                      WorkoutContainer(
                       workout: Workout( 
                        id: '2',
                        assetimage: isFemale
                            ? "assets/images/femalearm.jpg"
                            : "assets/images/menarm.jpg",
                        title: "Arm",
                        level: "Medium",
                        workouts: [
                          "Bicep Curls",
                          "Tricep Dips",
                          "Hammer Curls"
                        ],
                        description: "Strengthens the triceps, crucial for arm extension and pushing motions."),
                      ),
                      WorkoutContainer(
                        workout: Workout(
                          id: "3",
                          assetimage: isFemale
                            ? "assets/images/womenshoulder.jpg"
                            : "assets/images/menshoulder.jpg",
                        title: "Shoulder",
                        level: "Medium",
                        workouts: [
                          "Overhead Press",
                          "Lateral Raises",
                          "Arnold Press"
                        ],
                        description: "Works the entire shoulder muscle group for balanced development."
                        ),
                      ),
                      WorkoutContainer(
                        workout: Workout(
                          id: '4',
                          assetimage:isFemale
                            ? "assets/images/femaleleg.jpg"
                            : "assets/images/menleg.jpg",
                        title: "Leg",
                        level: "Medium",
                        workouts: ["Squats", "Lunges", "Leg Press"],
                        description: "Develops leg strength and isolates the lower body muscles effectively."),
                      ),
                      WorkoutContainer(
                        workout: Workout(
                          id: '5',
                          assetimage: isFemale
                            ? "assets/images/femaleabs.jpg"
                            : "assets/images/menabs.jpg",
                        title: "Abs",
                        level: "Medium",
                        workouts: ["Plank", "Bicycle Crunches", "Leg Raises"],
                        description: " Builds core strength and stability, crucial for posture and balance."),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Home workouts",
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "View All",
                          style: GoogleFonts.poppins(
                            fontSize: 18,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 200,
                  child: PageView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      WorkoutContainer(
                        workout: Workout(
                        id: '6',
                        assetimage: isFemale?"assets/images/woman yogo.png":"assets/images/man yogo.png",
                        title: "Meditation ",
                        level: "medium",
                        workouts: ["Mindfulness"," Body Scan","Loving-Kindness"],
                        description: "Meditation workouts focus on calming the mind, reducing stress, and improving mindfulness."),
                      ),
                      WorkoutContainer(
                        workout: Workout(
                          id: "7",
                          assetimage: isFemale?"assets/images/woman relax.png":"assets/images/man relax.png",
                        title: "Calm and Relaxing",
                        level: "medium",
                        workouts: ["Deep Breathing Exercise","Cat-Cow Stretch","Child's Pose"],
                        description: "This routine combines light movements, deep breathing, and gentle stretching to promote relaxation and reduce stress."
                        ),
                      ),
                     
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
