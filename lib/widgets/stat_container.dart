import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class StatContainer extends StatelessWidget {
  const StatContainer({required this.title,required this.amount,required this.icon});
    final String title;
    final String amount;
    final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top:8.0),
      child: Container(
        width: MediaQuery.of(context).size.width/3.5,
        height: 120,
        
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color:  Color.fromARGB(255, 21, 20, 20),
        ),
        child: Column(
          mainAxisAlignment:MainAxisAlignment.spaceEvenly,
          children: [
          FaIcon(icon,color: Colors.green,size: 40,),
          Text(amount,style: GoogleFonts.poppins(color: Colors.white,fontWeight: FontWeight.w700)),
          Text(title,style: GoogleFonts.poppins(color: Colors.white,fontWeight: FontWeight.w200))
        
        ],),
      ),
    );
  }
}