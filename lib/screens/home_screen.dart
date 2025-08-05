import 'dart:ui';

import 'package:fitness/screens/bookmark_screen.dart';
import 'package:fitness/screens/notification_screen.dart';
import 'package:fitness/service/profile.dart';
import 'package:fitness/widgets/challenge_container.dart';
import 'package:fitness/widgets/stat_container.dart';
import 'package:fitness/widgets/workout_container.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:fitness/models/workout_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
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

  String getGreetingMessage() {
    int currentHour = DateTime.now().hour;
    if (currentHour >= 5 && currentHour < 12) {
      return "Good Morning";
    } else if (currentHour >= 12 && currentHour < 17) {
      return "Good Afternoon";
    } else if (currentHour >= 17 && currentHour < 21) {
      return "Good Evening";
    } else {
      return "Good Night";
    }
  }

  Widget build(BuildContext context) {
    Future<String> _genderChecker() async {
      final _profileProvider =
          Provider.of<ProfileProvider>(context, listen: false);
      return await _profileProvider.checkgenderStatus();
    }

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 22, 63),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Center(
            child: Container(
              width: MediaQuery.of(context).size.width,
              color: Color.fromARGB(255, 27, 22, 63),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(5),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              getGreetingMessage(),
                              style: GoogleFonts.poppins(
                                fontSize: 24,
                                color: Colors.white,
                                fontWeight: FontWeight.w100,
                              ),
                            ),
                            Text(
                              "Fit Tribe",
                              style: GoogleFonts.poppins(
                                fontSize: 24,
                                color: Colors.green,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: MediaQuery.of(context).size.width / 4),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => BookmarkScreen()));
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(left: 5.0),
                          child: FaIcon(
                            FontAwesomeIcons.solidBookmark,
                            color: Colors.green,
                          ),
                        ),
                      ),
                      SizedBox(width: 20),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => NotificationScreen()));
                        },
                        child: FaIcon(
                          FontAwesomeIcons.bell,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width / 1.1,
                    height: 50,
                    child: TextField(
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w100,
                      ),
                      decoration: InputDecoration(
                        prefixIcon: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: FaIcon(
                            FontAwesomeIcons.search,
                            color: Colors.green,
                            size: 20,
                          ),
                        ),
                        border: OutlineInputBorder(),
                        hintText: "Search workout",
                        hintStyle: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w100,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "Weekly Stat",
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.all(10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        StatContainer(
                          title: "Workouts",
                          amount: "0",
                          icon: FontAwesomeIcons.dumbbell,
                        ),
                        StatContainer(
                          title: "Time",
                          amount: "0h 0m",
                          icon: FontAwesomeIcons.timeline,
                        ),
                        StatContainer(
                          title: "Cal burnt",
                          amount: "0",
                          icon: FontAwesomeIcons.fire,
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(8),
                        child: Text(
                          "Challenges",
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios_rounded, color: Colors.white)
                    ],
                  ),
                  Container(
                    height: 200,
                    child: PageView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        ChallengeContainer(
                          challengeName: "Upper Body 7x4 challenge",
                          bgcolor: Colors.lightBlue,
                          challengeDescripiton:
                              "Start your body building journey to all musles in the upper body.",
                          imageURL:isFemale?'assets/images/womenshoulder.jpg':'assets/images/menshoulder.jpg',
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
                        ChallengeContainer(
                          challengeName: "Lower Body 7x4 challenge",
                          bgcolor: Color.fromARGB(255, 246, 89, 27),
                          challengeDescripiton:
                              "In just 4 weeks up your legs and boost your lowr body strength.",
                          imageURL:isFemale?' assets/images/femaleleg.jpg':'assets/images/menleg.jpg',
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
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Home Workouts",
                          style: GoogleFonts.poppins(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios_rounded, color: Colors.white)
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
                              id: '5',
                              assetimage: isFemale
                                  ? "assets/images/femaleabs.jpg"
                                  : "assets/images/menabs.jpg",
                              title: "Abs",
                              level: "Medium",
                              workouts: [
                                "Plank",
                                "Bicycle Crunches",
                                "Leg Raises"
                              ],
                              description:
                                  " Builds core strength and stability, crucial for posture and balance."),
                        ),
                        WorkoutContainer(
                          workout: Workout(
                              id: '7',
                              assetimage: isFemale
                                  ? "assets/images/woman relax.png"
                                  : "assets/images/man relax.png",
                              title: "Calm and Relaxing",
                              level: "medium",
                              workouts: [
                                "Deep Breathing Exercise",
                                "Cat-Cow Stretch",
                                "Child's Pose"
                              ],
                              description:
                                  "This routine combines light movements, deep breathing, and gentle stretching to promote relaxation and reduce stress."),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
