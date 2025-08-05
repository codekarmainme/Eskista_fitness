import 'package:fitness/screens/heightprofile_screen.dart';
import 'package:fitness/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fitness/service/profile.dart';
import 'package:flutter_scale_ruler/flutter_scale_ruler.dart';

class WeightprofileScreen extends StatefulWidget {
  const WeightprofileScreen({super.key});

  @override
  State<WeightprofileScreen> createState() => _WeightprofileScreenState();
}

class _WeightprofileScreenState extends State<WeightprofileScreen> {
  bool isKG = true;
  TextEditingController _weightController = TextEditingController();
  final _profileProvider = ProfileProvider();
  ScaleValue? _scaleValue = ScaleValue(feet: 4, inch: 0, cms: 0);
  ScaleValue? _scaleValueCms;

  @override
  Widget build(BuildContext context) {
    final int? _weight = (_scaleValue?.feet ?? 0)! * 10;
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
        title: Text('let us know your weight',
            style: GoogleFonts.poppins(fontSize: 20, color: Colors.white)),
      ),
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        color: Color.fromARGB(255, 27, 22, 63),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () => setState(() {
                    isKG = true;
                  }),
                  child: Container(
                    width: 70,
                    height: 30,
                    decoration: BoxDecoration(
                        color: isKG ? Colors.green : Colors.transparent,
                        border: Border.all(color: Colors.green),
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(5),
                            bottomLeft: Radius.circular(5))),
                    child: Center(
                        child: Text(
                      "KG",
                      style: GoogleFonts.poppins(color: Colors.white),
                    )),
                  ),
                ),
                GestureDetector(
                  onTap: () => setState(() {
                    isKG = false;
                  }),
                  child: Container(
                    width: 70,
                    height: 30,
                    decoration: BoxDecoration(
                        color: isKG ? Colors.transparent : Colors.green,
                        border: Border.all(color: Colors.green),
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(5),
                            bottomRight: Radius.circular(5))),
                    child: Center(
                        child: Text(
                      "Pound",
                      style: GoogleFonts.poppins(color: Colors.white),
                    )),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 30,
            ),
            Container(
                width: MediaQuery.of(context).size.width,
                child: Center(
                  child: Text(
                    '${_weight.toString()} ${isKG ? 'KG' : 'Pounds'}',
                    style:
                        GoogleFonts.poppins(color: Colors.white, fontSize: 20),
                  ),
                )),
            ScaleRuler.lengthMeasurement(
              maxValue: 50,
              minValue: 0,
              initialValue: 4,
              isFeet: true,
              axis: Axis.horizontal,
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
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
               
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => HeightprofileScreen()));
                _profileProvider.setWeightStatus(_weightController.text);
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
    );
  }
}
