import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Goalcontainer extends StatelessWidget {
  const Goalcontainer(
      {super.key, required this.goalname, required this.imageUrl, required this.isSelected});
  final String goalname;
  final String imageUrl;
  final bool isSelected;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.2,
      width: MediaQuery.of(context).size.width * 0.9,
      decoration: BoxDecoration(
        color: isSelected?Colors.green:Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.green,width: 1)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        
        children: [
          Text(goalname,style: GoogleFonts.poppins(color: Colors.white,fontSize: 24),),
          Container(
            height: MediaQuery.of(context).size.height * 0.2,
            width: MediaQuery.of(context).size.width * 0.3,
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(imageUrl),fit: BoxFit.cover )
            ),
          )
        ],
      ),
    );
  }
}
