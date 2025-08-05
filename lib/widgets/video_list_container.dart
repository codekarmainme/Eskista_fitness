import 'package:fitness/screens/workout_video.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class VideoListContainer extends StatelessWidget {
  const VideoListContainer({super.key,required this.title,required this.imageURL});
  final String title;
  final String imageURL;
  @override
  Widget build(BuildContext context) {
    return Container(
    
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
          color: Colors.grey,
      ),
      child: ListTile(
        onTap: (){
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>WorkoutVideo(title: title,imageURL: imageURL,)));
        },
        trailing: Icon(Icons.play_circle_rounded,size: 50,color:Colors.green),
        title: Text(title,style: GoogleFonts.poppins(color:Colors.white),),
        subtitle: Text('1:00',style: GoogleFonts.poppins(color:Colors.white),),
        leading: ClipRRect(
            borderRadius: BorderRadius.circular(10),
                child: Image.asset(imageURL, fit: BoxFit.cover,width: 60,height: 60,),
          ),
      ),
    );
  }
}