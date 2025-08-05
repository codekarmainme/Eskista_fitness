import 'package:fitness/screens/challenge_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fitness/models/workout_model.dart';

class ChallengeContainer extends StatelessWidget {
  const ChallengeContainer(
      {super.key,
      required this.challengeName,
      required this.bgcolor,
      required this.challengeDescripiton,
      required this.imageURL,
      required this.workout});
  final String challengeName;
  final String challengeDescripiton;
  final Color bgcolor;
  final String imageURL;
  final Workout workout;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Stack(
        children: [
          Container(
            height: MediaQuery.of(context).size.height * 0.3,
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
                color: bgcolor, borderRadius: BorderRadius.circular(10)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                height: MediaQuery.of(context).size.height * 0.3,
                width: MediaQuery.of(context).size.width * 0.4,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(
                          imageURL,
                        ),
                        fit: BoxFit.cover),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: bgcolor.withOpacity(0.5),
                        blurRadius: 8,
                        offset: const Offset(-4, 4),
                      ),
                    ]),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  challengeName,
                  style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.white),
                ),
                Column(
                  children: [
                    Text(
                      challengeDescripiton,
                      style: GoogleFonts.poppins(
                          color: Colors.white, fontSize: 10),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => ChallengeScreen(
                                      challengeName: challengeName,
                                      btcolor: bgcolor,
                                      workout: workout,
                                    )));
                      },
                      child: Text(
                        "Start",
                        style: GoogleFonts.poppins(color: bgcolor),
                      ),
                      style: ElevatedButton.styleFrom(
                          minimumSize:
                              Size(MediaQuery.of(context).size.width * 0.8, 40),
                          backgroundColor: Colors.white),
                    ),
                    SizedBox(
                      height: 10,
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
