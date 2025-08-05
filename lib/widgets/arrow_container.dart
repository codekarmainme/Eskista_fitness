import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ArrowContainer extends StatelessWidget {
  const ArrowContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
            padding: const EdgeInsets.only(left:8.0,top: 8),
            child: FaIcon(FontAwesomeIcons.arrowAltCircleRight,color:Colors.grey,),
          );
  }
}