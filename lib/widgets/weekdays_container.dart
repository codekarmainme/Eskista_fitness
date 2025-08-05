import 'package:fitness/widgets/arrow_container.dart';
import 'package:fitness/widgets/day_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
class WeekdaysContainer extends StatelessWidget {
  const WeekdaysContainer({super.key,required this.isactive});
  final bool isactive;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Wrap(
       runSpacing: 8.0,
        children: [
          DayButton(day_no: "1",btcolor: isactive? Color.fromARGB(255, 0, 255, 0):Color.fromARGB(255, 56, 157, 56),),
          ArrowContainer(),
          DayButton(day_no: "2",btcolor:  Color.fromARGB(255, 56, 157, 56),),
           ArrowContainer(),
          DayButton(day_no: "3",btcolor:  Color.fromARGB(255, 56, 157, 56),),
           ArrowContainer(),
          DayButton(day_no: "4",btcolor:  Color.fromARGB(255, 56, 157, 56),),
           ArrowContainer(),
          DayButton(day_no: "5",btcolor:  Color.fromARGB(255, 56, 157, 56),),
           ArrowContainer(),
          DayButton(day_no: "6",btcolor:  Color.fromARGB(255, 56, 157, 56),),
           ArrowContainer(),
          DayButton(day_no: "7",btcolor:  Color.fromARGB(255, 56, 157, 56),),
           ArrowContainer(),
          Padding(
            padding: const EdgeInsets.only(left:8.0),
            child: Container(
                      width: 40,
                      height: 40,
                      child: Center(
                        child: FaIcon(FontAwesomeIcons.trophy,color:Color.fromARGB(255, 255, 255, 255))),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(40),
                        border: Border.all(color:Color.fromARGB(255, 56, 157, 56),),
                        color: const Color.fromARGB(255, 27, 22, 63),
                      ),
                    ),
          ),
          

        ],
      ),
    );
  }
}