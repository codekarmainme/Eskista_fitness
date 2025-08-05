import 'package:fitness/screens/weightprofile_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fitness/service/profile.dart';
class BirthdayPickerScreen extends StatefulWidget {
  const BirthdayPickerScreen({super.key});

  @override
  State<BirthdayPickerScreen> createState() => _BirthdayPickerScreenState();
}

class _BirthdayPickerScreenState extends State<BirthdayPickerScreen> {
  // Selected date state
  DateTime _selectedDate = DateTime.now(); // Default to the current year
   final _profileProvider=ProfileProvider();

  void _onYearChanged(DateTime newDate) {
    setState(() {
      _selectedDate = newDate;
    });
  }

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
            title: Text('Pick the birth year?',
                  style:
                      GoogleFonts.poppins(fontSize: 20, color: Colors.white)),
      ),
      body: Center(
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          color: Color.fromARGB(255, 27, 22, 63),
          child: Column(
            children: [
             SizedBox(
                height: 30,
              ),
             
              Container(
                height: MediaQuery.of(context).size.height * 0.5,
                width: MediaQuery.of(context).size.width * 0.8,
                child: YearPicker(
                  firstDate: DateTime(1900), // Earliest selectable year
                  lastDate:
                      DateTime(DateTime.now().year), // Latest selectable year
                  selectedDate: _selectedDate,
                  onChanged: (newDate) {
                    _onYearChanged(newDate);
                    
                  },
                ),
              ),
              SizedBox(
                height: 30,
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => WeightprofileScreen()));
                          _profileProvider.setBirthYearStatus(_selectedDate.year.toInt());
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

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: BirthdayPickerScreen(),
  ));
}
