import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class NotificationContainer extends StatelessWidget {
  const NotificationContainer({required this.notificationName,required this.notificationdetail});
  final String notificationName,notificationdetail;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: AssetImage("assets/images/woman yogo.png"),
        radius: 30,
      ),
      title: Text(notificationName,style: GoogleFonts.poppins(fontSize: 20,color: Colors.green),),
      subtitle: Text(notificationdetail,style: GoogleFonts.poppins(color:Colors.white)),
    );
  }
}