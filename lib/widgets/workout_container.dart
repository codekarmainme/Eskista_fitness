import 'package:fitness/screens/workout_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fitness/models/workout_model.dart';
class WorkoutContainer extends StatelessWidget {
  const WorkoutContainer(
      {required this.workout});
  final Workout workout;
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (context) => WorkoutDetail(workout: workout,)));
      },
      child: Card(
        elevation: 10,
        child: Stack(
          children: [
            Container(
              width: MediaQuery.of(context).size.width,
              height: 200,
              decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(workout.assetimage), fit: BoxFit.cover),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  SizedBox(
                    height: 130,
                  ),
                  Text(
                    workout.title,
                    style: GoogleFonts.poppins(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w700),
                  ),
                  Text(
                    workout.level,
                    style: GoogleFonts.poppins(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w200),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
