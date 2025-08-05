import 'package:fitness/widgets/text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:fitness/service/credential.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class UserCredContainer extends StatelessWidget {
  UserCredContainer({required this.loggedclicked, this.onLogin, this.onsignup});
  final bool? loggedclicked;
  final Function()? onLogin;
  final Function()? onsignup;
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  TextEditingController _usernameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: MyClipper(),
      child: Consumer<CredentialProvider>(
          builder: (context, credintialprovider, child) {
        return Container(
          decoration: const BoxDecoration(
            color: Color.fromARGB(255, 27, 22, 63),
          ),
          child: Column(
            children: [
              SizedBox(
                height: 40,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: CustomTextField(
                  controller: _emailController,
                  hinttext: " Enter your email",
                  obscureText: false,
                  icon: Icon(
                    Icons.email_outlined,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: CustomTextField(
                  controller: _passwordController,
                  hinttext: " Enter your pass****",
                  obscureText: true,
                  icon: Icon(
                    Icons.password_outlined,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(
                height: 30,
              ),
              if (loggedclicked == false)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18.0),
                  child: CustomTextField(
                    controller: _usernameController,
                    hinttext: "Your name ",
                    obscureText: false,
                    icon: Icon(
                      Icons.person_2_outlined,
                      color: Colors.white,
                    ),
                  ),
                ),
              Text(
                credintialprovider.signinresponse,
                style: GoogleFonts.poppins(color: Colors.white),
              ),
              if (loggedclicked == true)
                Container(
                  height: 50,
                  child: ElevatedButton(
                      onPressed: () {
                        credintialprovider.signIn(_emailController.text,
                            _passwordController.text, context);
                      },
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          maximumSize: Size(150, 40),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10))),
                      child: Provider.of<CredentialProvider>(context).isloggeing
                          ? SpinKitPianoWave(
                              color: Colors.white,
                              size: 30,
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Login',
                                  style: GoogleFonts.poppins(
                                      fontSize: 26, color: Colors.white),
                                ),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.white,
                                )
                              ],
                            )),
                ),
              SizedBox(
                height: 30,
              ),
              Text(
                credintialprovider.signupresponse,
                style: GoogleFonts.poppins(color: Colors.white),
              ),
              if (loggedclicked == false)
                Container(
                  height: 50,
                  child: Builder(builder: (context) {
                    return ElevatedButton(
                        onPressed: () {
                          credintialprovider.signUp(_usernameController.text,
                              _emailController.text, _passwordController.text);
                        },
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            maximumSize: Size(150, 50),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10))),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'SignUp',
                              style: GoogleFonts.poppins(
                                  fontSize: 26, color: Colors.white),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white,
                            )
                          ],
                        ));
                  }),
                ),
             
              SizedBox(
                height: 50,
              )
            ],
          ),
        );
      }),
    );
  }
}

class MyClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    // Start from the top left
    path.moveTo(0, 0);
    // Draw a wave at the top
    path.quadraticBezierTo(size.width * 0.25, 30, size.width * 0.5, 20);
    path.quadraticBezierTo(size.width * 0.75, 10, size.width, 30);
    // Draw straight line to the bottom right
    path.lineTo(size.width, size.height);
    // Draw straight line to the bottom left
    path.lineTo(0, size.height);
    // Close the path by drawing line back to the starting point
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
