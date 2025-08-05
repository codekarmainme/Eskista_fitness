import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextField extends StatelessWidget {
   CustomTextField({ required this.controller, required this.hinttext, required this.obscureText,required this.icon});
  final String hinttext;
 
  final bool obscureText;
  final Icon icon;
   TextEditingController? controller=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        
        child: TextField(
            controller: controller,
            obscureText: obscureText,
            style: GoogleFonts.poppins(color:Colors.white),
            decoration: InputDecoration(
              hintText:hinttext ,
              
              hintStyle: TextStyle(color: 
              Colors.white),
              border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
              
              contentPadding:EdgeInsets.all(10) ,
              prefixIcon: icon,
        
            ),
            
        ),
      ),
    ) ;
  }
}