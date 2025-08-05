import 'package:fitness/screens/youmaingoal_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fitness/service/profile.dart';

class Genderprofilescreen extends StatefulWidget {
  const Genderprofilescreen({super.key});

  @override
  State<Genderprofilescreen> createState() => _GenderprofilescreenState();
}

class _GenderprofilescreenState extends State<Genderprofilescreen> {
  bool isFemale = true;
  final _profileProvider=ProfileProvider();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 22, 63),
      appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 27, 22, 63),
        leading: GestureDetector(
            onTap: () {
              Navigator.pop((context));
            },
            child: Icon(
              Icons.arrow_back,
              color: Colors.white,
            )),
            title:Text(
                "What is your Gender?",
                style: GoogleFonts.poppins(color: Colors.white, fontSize: 20),
              ),
      ),
      body: SafeArea(
        child: Container(
          color: Color.fromARGB(255, 27, 22, 63),
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              
              SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isFemale = true;
                        
                      });
                    },
                    child: Stack(
                      children: [
                        Container(
                          width: 100,
                          height: MediaQuery.of(context).size.height * 0.27,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image:
                                      AssetImage("assets/images/female.png")),
                              border: Border.all(color: Colors.green, width: 1),
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        if (isFemale == false)
                          Container(
                            width: 100,
                            height: MediaQuery.of(context).size.height * 0.27,
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(50, 241, 239, 239),
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        if (isFemale)
                          Positioned.fill(
                              child: Align(
                                  alignment: Alignment.center,
                                  child: Icon(
                                    Icons.check_box_rounded,
                                    color: Colors.green,
                                    size: 26,
                                  ))),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        isFemale = false;
                      });
                    },
                    child: Stack(
                      children: [
                        Container(
                          width: 100,
                          height: MediaQuery.of(context).size.height * 0.27,
                          decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: AssetImage("assets/images/male.png")),
                              border: Border.all(color: Colors.green, width: 1),
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        if (isFemale == true)
                          Container(
                            width: 100,
                            height: MediaQuery.of(context).size.height * 0.27,
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(50, 241, 239, 239),
                                borderRadius: BorderRadius.circular(10)),
                          ),
                        if (isFemale == false)
                          Positioned.fill(
                              child: Align(
                                  alignment: Alignment.center,
                                  child: Icon(
                                    Icons.check_box_rounded,
                                    color: Colors.green,
                                    size: 26,
                                  ))),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 40,
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => YoumaingoalScreen(isFemale: isFemale,)));
                          _profileProvider.setgenderStatus(isFemale?'Female':"Male");
                },
                child: Text(
                  "Next",
                  style: GoogleFonts.poppins(fontSize: 20, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                    minimumSize: Size(200, 50), backgroundColor: Colors.green),
              )
            ],
          ),
        ),
      ),
    );
  }
}
