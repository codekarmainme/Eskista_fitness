import 'package:fitness/screens/activity_details.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 22, 63),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 27, 22, 63),
        elevation: 0,
        title: Text(
          "Activity",
          style: GoogleFonts.poppins(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Today's Activity Section
                Text(
                  "Today's Activity",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Card(
                  color: const Color.fromARGB(255, 21, 20, 20),
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    leading: FaIcon(FontAwesomeIcons.running, color: Colors.green),
                    title: Text(
                      "Jogging",
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      "Duration: 30 min\nCalories Burned: 200 cal",
                      style: GoogleFonts.poppins(
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                
                // Activity History Section
                Text(
                  "Activity History",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Column(
                  children:
                  [
                    ActivityHistory(activityTitle:'Cycling',duration:'35 min',caloriesBurned:'200 cal',icon:FontAwesomeIcons.biking),
                    ActivityHistory(activityTitle:'Weight',duration:'20 min',caloriesBurned:'425 cal',icon:FontAwesomeIcons.dumbbell),
                    ActivityHistory(activityTitle:'Lifting',duration:'15 min',caloriesBurned:'150 cal',icon:FontAwesomeIcons.lifeRing),
                    
                    ]
                  
                ),
                
                const SizedBox(height: 20),
                
                // Stats Section
                Text(
                  "Weekly Stats",
                  style: GoogleFonts.poppins(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    StatContainer(
                      title: "Calories",
                      amount: "1500 cal",
                      icon: FontAwesomeIcons.fire,
                    ),
                    StatContainer(
                      title: "Workouts",
                      amount: "5",
                      icon: FontAwesomeIcons.dumbbell,
                    ),
                    StatContainer(
                      title: "Minutes",
                      amount: "180 min",
                      icon: FontAwesomeIcons.clock,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ActivityHistory extends StatelessWidget {
  const ActivityHistory({required this.activityTitle,required this.duration,required this.caloriesBurned,required this.icon});
 final String activityTitle,duration,caloriesBurned;
 final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Card(
      
      color: const Color.fromARGB(255, 21, 20, 20),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>ActivityDetails(statisticsTitle: activityTitle,)));
        },
        leading: FaIcon(icon, color: Colors.green),
        title: Text(
          activityTitle,
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          "Duration: $duration \nCalories Burned: $caloriesBurned",
          style: GoogleFonts.poppins(
            color: Colors.white70,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios, color: Colors.green),
      ),
    );
  }
}

class StatContainer extends StatelessWidget {
  const StatContainer({required this.title, required this.amount, required this.icon});
  final String title;
  final String amount;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width / 3.5,
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color.fromARGB(255, 21, 20, 20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FaIcon(icon, color: Colors.green, size: 40),
          Text(amount, style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w700)),
          Text(title, style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w200)),
        ],
      ),
    );
  }
}
