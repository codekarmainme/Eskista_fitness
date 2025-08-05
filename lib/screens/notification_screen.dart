import 'package:fitness/widgets/notification_container.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 22, 63),
      appBar:  AppBar(title: Text("Notifications",style: GoogleFonts.poppins(color:Colors.white),),
      backgroundColor: Color.fromARGB(255, 27, 22, 63),
      leading: GestureDetector(
        onTap: (){
          Navigator.pop(context);
        },
        child: Icon(Icons.arrow_back_ios,color: Colors.white,)),
      ),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Container(
            height: MediaQuery.of(context).size.height,
            color:  Color.fromARGB(255, 27, 22, 63),
            child: Column(
              children: [
                NotificationContainer(notificationName: 'New Exercise',notificationdetail: "Abs workout that....",),               
                 NotificationContainer(notificationName: 'Record broken',notificationdetail: "Semhal Fisha just break a...",)
              ],
            ),
          )
        ),
      ),
    );
  }
}