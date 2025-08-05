import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class DayButton extends StatelessWidget {
  const DayButton({super.key,required this.day_no,required this.btcolor});
  final String day_no;
  final Color btcolor;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0),
      child: Container(
        width: 40,
        height: 40,
        child:Center(child: Text(day_no,style: GoogleFonts.poppins(color: Colors.white),)),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color:btcolor),
          color: const Color.fromARGB(255, 27, 22, 63),
        ),
        ),
    );
  }
}