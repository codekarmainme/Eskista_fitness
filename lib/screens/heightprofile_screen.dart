import 'package:fitness/main.dart';
import 'package:fitness/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fitness/service/profile.dart';
import 'package:flutter_scale_ruler/flutter_scale_ruler.dart';

class HeightprofileScreen extends StatefulWidget {
  const HeightprofileScreen({super.key});

  @override
  State<HeightprofileScreen> createState() => _HeightprofileScreenState();
}

class _HeightprofileScreenState extends State<HeightprofileScreen> {
  bool isFeet = true;
  final _profileProvider = ProfileProvider();
  ScaleValue? _scaleValue = ScaleValue(feet: 4, inch: 0, cms: 0);

  @override
  Widget build(BuildContext context) {
    num cmheightvalue = (_scaleValue!.feet ?? 0) * 20;
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 22, 63),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 27, 22, 63),
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
        title: Text(
          'Let us know your height too',
          style: GoogleFonts.poppins(fontSize: 20, color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            color: const Color.fromARGB(255, 27, 22, 63),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => setState(() {
                        isFeet = true;
                      }),
                      child: Container(
                        width: 70,
                        height: 30,
                        decoration: BoxDecoration(
                            color: isFeet ? Colors.green : Colors.transparent,
                            border: Border.all(color: Colors.green),
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(5),
                                bottomLeft: Radius.circular(5))),
                        child: Center(
                            child: Text(
                          "Feet",
                          style: GoogleFonts.poppins(color: Colors.white),
                        )),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => setState(() {
                        isFeet = false;
                      }),
                      child: Container(
                        width: 70,
                        height: 30,
                        decoration: BoxDecoration(
                            color: isFeet ? Colors.transparent : Colors.green,
                            border: Border.all(color: Colors.green),
                            borderRadius: BorderRadius.only(
                                topRight: Radius.circular(5),
                                bottomRight: Radius.circular(5))),
                        child: Center(
                            child: Text(
                          "CM",
                          style: GoogleFonts.poppins(color: Colors.white),
                        )),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    '${isFeet ? _scaleValue!.feet : (_scaleValue!.feet ?? 0) * 30.48} ${isFeet ? 'Feet' : 'CM'}',
                    style:
                        GoogleFonts.poppins(color: Colors.white, fontSize: 20),
                  ),
                ),
                ScaleRuler.lengthMeasurement(
                  maxValue: 10,
                  minValue: 0,
                  initialValue: 4,
                  textColor: Colors.white,
                  isFeet: true,
                  axis: Axis.vertical,
                  sliderThumbColor: Colors.green,
                  sliderActiveColor: Colors.green,
                  sliderInactiveColor: Colors.white,
                  backgroundColor: Colors.transparent,
                  stepIndicatorColor: Colors.brown,
                  stepIndicatorDividerColor: Colors.green,
                  onChanged: (ScaleValue? scaleValue) {
                    if (mounted) {
                      setState(() {
                        _scaleValue = scaleValue;
                      });
                    }
                  },
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(context,
                        MaterialPageRoute(builder: (context) => MyApp()),
                         (Route<dynamic> route) => false,
                        );
                    _profileProvider.setWeightStatus(isFeet
                        ? _scaleValue!.feet.toString()
                        : cmheightvalue.toString());
                    _profileProvider.setIsprofileCompleted(true);
                    _profileProvider.isprofileCompleted();
                  },
                  child: Text(
                    "Done",
                    style:
                        GoogleFonts.poppins(fontSize: 20, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                      minimumSize: Size(200, 50),
                      backgroundColor: Colors.green),
                )
              ],
            )),
      ),
    );
  }
}
