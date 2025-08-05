import 'package:fitness/screens/workout_detail.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WorkoutTile extends StatelessWidget {
  const WorkoutTile({required this.workoutedDays,required this.imageUrl,required this.workoutname});
  final workoutedDays;
  final String imageUrl;
  final String workoutname;
   
  @override
  Widget build(BuildContext context) {
    final double percentage = (workoutedDays / 30).clamp(0.0, 1.0);
    return ListTile(
      onTap: (){
      },
        trailing: Icon(Icons.arrow_forward_ios_rounded, color: Colors.green),
        title: Text(
          workoutname,
          style:  GoogleFonts.poppins(color: Colors.white),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("${workoutedDays} out of 30 days",
                style:  GoogleFonts.poppins(
                    color: Color.fromARGB(255, 110, 106, 106))),

            
          ],
        ),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
           
             
              child: Image.asset(imageUrl, fit: BoxFit.cover,width: 60,height: 60,),
        ));
  }
}
