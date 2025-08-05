import 'package:fitness/screens/birthday_picker_screen.dart';
import 'package:fitness/screens/weightprofile_screen.dart';
import 'package:fitness/widgets/goalcontainer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fitness/service/profile.dart';

class YoumaingoalScreen extends StatefulWidget {
  const YoumaingoalScreen({super.key,required this.isFemale});
   final bool isFemale;
  @override
  State<YoumaingoalScreen> createState() => _YoumaingoalScreenState();
}

class _YoumaingoalScreenState extends State<YoumaingoalScreen> {
  String selectedGoal='Fit Body';
  final _profileProvider=ProfileProvider();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 22, 63),
       appBar: AppBar(
        backgroundColor: Color.fromARGB(255, 27, 22, 63),
        leading: GestureDetector(
          onTap:(){Navigator.pop((context));
                },
          child: Icon(Icons.arrow_back,color:Colors.white,)),
          title:Text("What is your main goal?",style: GoogleFonts.poppins(fontSize: 20,color:Colors.white),),

      ),
      body: SingleChildScrollView(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          color: Color.fromARGB(255, 27, 22, 63),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
           
              GestureDetector(
                onTap: (){
                  setState(() {
                    selectedGoal='Fit Body';
                  });
                },
                child: Goalcontainer(goalname: 'Fit Body',imageUrl: widget.isFemale? 'assets/images/keepfit.png':"assets/images/fitbodyman.png",isSelected: selectedGoal=='Fit Body',)),
              SizedBox(height: 20,),
              GestureDetector(
                onTap: (){
                  setState(() {
                    selectedGoal='Muscular Body';
                  });
                },
                child: Goalcontainer(goalname: 'Muscular Body',imageUrl:widget.isFemale?"assets/images/muscularwoman.png": "assets/images/buildmuscle.png",isSelected: selectedGoal=='Muscular Body',)),
              SizedBox(height: 20,),
              GestureDetector(
                onTap: (){
                  setState(() {
                    selectedGoal='Lose Weight';
                  });
                },
                child: Goalcontainer(goalname: 'Lose Weight',imageUrl: widget.isFemale?'assets/images/loseweight.png':'assets/images/loseweightman.png',isSelected: selectedGoal=='Lose Weight',)),
              SizedBox(height: 20,),
              ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>BirthdayPickerScreen()));
                    _profileProvider.setGoalStatus(selectedGoal);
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
