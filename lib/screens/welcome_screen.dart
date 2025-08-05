import 'package:fitness/screens/login_screen.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.onLogin});
  final Function()? onLogin;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 22, 63),
        body: SafeArea(
      child: Stack(children: [
        Center(
          child: Image.asset(
            'assets/images/woman.jpg',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
        ),
        Container(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
            const SizedBox(
                height: 40,
              ),
            const  Text(
                'FIT |FEAT | INFINITY',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 36,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Image.asset(
                'assets/images/icon.png',
              ),
              const SizedBox(
                height: 70,
              ),
              const Text(
                "Work hard | Don't quit!",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
             const SizedBox(
                height: 50,
              ),
              ElevatedButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen(),));
                  },
                  
                  style:ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize:const Size(200, 70),
                    
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Start Now',
                      style: TextStyle(
                        color: Color.fromARGB(255, 255, 255, 255),
                        fontSize: 20,
                        fontWeight:FontWeight.bold,
                        ),),
                        SizedBox(width: 10,),
                      Icon(
                       Icons.arrow_forward_ios,
                       color:Colors.white ,
                       size: 20,
                       )
                    ],
                  )
                  
                  ),
            ],
          ),
        )
      ]),
    ));
  }
}
