import 'package:fitness/widgets/user_cred_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key,});
 

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
 bool loginCicked=true;
final _auth=FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 22, 63),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Center(
            child: Container(
              width: double.infinity,
              
              decoration: const BoxDecoration(
                image: DecorationImage(image: AssetImage("assets/images/boy.jpg"),fit: BoxFit.cover)
              ),
              child: Column(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          TextButton(
                            onPressed: () {
                             
                              setState(() {
                                loginCicked=true;
                              });
                            },
                            child: Text(
                              "Login",
                              style: GoogleFonts.poppins(fontSize: 24, color: Colors.white),
                            ),
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              side: loginCicked ? BorderSide(width: 2,color: Colors.green)
                               :null,
              
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                loginCicked=false;
                              });
                            },
                            child: Text(
                              "SignUp",
                              style: GoogleFonts.poppins(fontSize: 24, color: Colors.white),
              
                            ),
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              side: loginCicked == false ? BorderSide(width: 2,color: Colors.green) :null
                              
                            ),
                          )
                        ],
                      ),
                     
                    ],
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 14,
                  ),
                  Container( 
                    width: MediaQuery.of(context).size.width,
                    padding: EdgeInsets.only(left: 10),
                    
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      
                      children: [
                      if(loginCicked==true)  Text(
                          "Welcome To",
                          style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 40,
                              fontWeight: FontWeight.w800),
                        ),
                      if(loginCicked==true)  Text("Fitness World",
                            style: GoogleFonts.poppins(
                                color:Colors.green,
                                fontSize: 36,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 10,
                  ),
                  UserCredContainer(loggedclicked:loginCicked,)
                ],
              ),
            ),
          ),
        ),
      ),
     
    );
  }
}
