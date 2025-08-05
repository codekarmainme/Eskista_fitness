import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HelpSupport extends StatelessWidget {
  const HelpSupport({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 22, 63),
      appBar: AppBar(title: Text("Help and Support",style: GoogleFonts.poppins(color:Colors.white),),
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
            color: Color.fromARGB(255, 27, 22, 63),
            height: MediaQuery.of(context).size.height,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: RichText(text:TextSpan(
                text: 'This app devloped to passinated people who want change and manage there time',
                style: GoogleFonts.poppins(),
                children: <TextSpan>[
                  TextSpan(text: ' perfectly.',style: GoogleFonts.poppins(color:Colors.green)),
                  TextSpan(text: ' If you want this, you can join our comminity and we will assit you in many ways.',style: GoogleFonts.poppins()),
                  TextSpan(text: ' FAQs.',style: GoogleFonts.poppins(color:Colors.green)),
                  TextSpan(text: ' This app devloped to passinated people who want change and manage there time.',style: GoogleFonts.poppins()),
                  TextSpan(text: ' This app devloped to passinated people who want change and manage there time.',style: GoogleFonts.poppins()),
                  TextSpan(text: ' This app devloped to passinated people who want change and manage there time.',style: GoogleFonts.poppins()),
                  TextSpan(text: ' This app devloped to passinated people who want change and manage there time.',style: GoogleFonts.poppins()),
                  
                ]
              )),
            ),
          )
        
        ),
      ),
    );
  }
}