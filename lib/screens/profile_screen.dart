import 'package:fitness/screens/genderprofilescreen.dart';
import 'package:fitness/screens/help_support.dart';
import 'package:fitness/screens/notification_screen.dart';
import 'package:fitness/widgets/profile_menu_item.dart';
import 'package:fitness/widgets/profile_stat_container.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:fitness/service/profile.dart';
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
   _initializeGenderState();
   _initializeGoalState();
  }
  bool isFemale = false;
  String goal='Keep Fit';
  String pgender='Male';
  void _initializeGenderState() async {
    final _profileProvider =
        Provider.of<ProfileProvider>(context, listen: false);
    String gender=await _profileProvider.checkgenderStatus();
      setState(() {
       pgender=gender;
     });
     gender=='Female'?setState(() {
       isFemale=true;
     }):setState(() {
       isFemale=false;
     });
    
    }
    void _initializeGoalState() async {
    final _profileProvider =
        Provider.of<ProfileProvider>(context, listen: false);
       String user_goal=await _profileProvider.checkGoalStatus();
     setState(() {
       goal=user_goal;
     });
    }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 22, 63),
      body: SingleChildScrollView(
        child: SafeArea(
          child: Container(
            width:  MediaQuery.of(context).size.width,
            height:MediaQuery.of(context).size.height,
            color: Color.fromARGB(255, 27, 22, 63),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Profile",
                        style: GoogleFonts.poppins(
                          fontSize: 24,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      GestureDetector(
                        onTap: (){
                          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>Genderprofilescreen()), (Route<dynamic> route) => false,);
                        },
                        child: FaIcon(
                          FontAwesomeIcons.userEdit,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ),
                CircleAvatar(
                  radius: 60,
                  backgroundImage: AssetImage(isFemale? "assets/images/female.png":"assets/images/male.png"),
                ),
                SizedBox(height: 20),
                Text(
                  "Fit Tribe",
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    color: Colors.green,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  "$pgender | $goal",
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                SizedBox(height: 20),
                ProfileStatRow(),
                SizedBox(height: 20),
              
                ProfileMenuItem(
                  icon: FontAwesomeIcons.bell,
                  text: "Notifications",
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>NotificationScreen()));
                  },
                ),
                ProfileMenuItem(
                  icon: FontAwesomeIcons.questionCircle,
                  text: "Help & Support",
                  onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>HelpSupport()));

                  },
                ),
              
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileStatRow extends StatelessWidget {
  const ProfileStatRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ProfileStatContainer(
          title: "Workouts",
          amount: "0",
        ),
        ProfileStatContainer(
          title: "Hours",
          amount: "0 h",
        ),
        ProfileStatContainer(
          title: "Calories",
          amount: "0",
        ),
      ],
    );
  }
}
