import 'package:fitness/screens/genderprofilescreen.dart';
import 'package:fitness/screens/login_screen.dart';
import 'package:fitness/screens/profile_screen.dart';
import 'package:fitness/service/bookmarks.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:fitness/screens/home_screen.dart';
import 'package:fitness/screens/workout_screen.dart';
import 'package:fitness/screens/activity_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:fitness/service/credential.dart';
import 'package:fitness/service/profile.dart';

Future main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      name: "house_sell",
      options: FirebaseOptions(
        apiKey: 'key',
        appId: 'id',
        messagingSenderId: 'sendid',
        projectId: 'myapp',
        storageBucket: 'myapp-b9yt18.appspot.com',
      ));
 
  runApp(  MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CredentialProvider()),
        ChangeNotifierProvider(create: (context) => ProfileProvider()),
        ChangeNotifierProvider(create: (context) => WorkoutProvider()),
      ], child: const MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    _initializeLoginState();
  }

  void _initializeLoginState() async {
    final credentialProvider =
        Provider.of<CredentialProvider>(context, listen: false);
    final _profileProvider = 
           Provider.of<ProfileProvider>(context, listen:false);
    await credentialProvider.checkLoginStatus();
    await _profileProvider.isprofileCompleted();
    
  }

  int _currentIndex = 0;

  Widget build(BuildContext context) {
        SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: Color.fromARGB(255, 27, 22, 63), // Background color of the status bar
      statusBarIconBrightness: Brightness.light, // Icons color: light or dark
      statusBarBrightness: Brightness.dark, 
      systemNavigationBarColor:Color.fromARGB(255, 27, 22, 63), // Bottom navigation bar color
      systemNavigationBarIconBrightness: Brightness.light,

      // For iOS
    ));
    final credentialProvider = Provider.of<CredentialProvider>(context);
   final _profileProvider = 
           Provider.of<ProfileProvider>(context);
    return MaterialApp(
        title: 'Fitness App',
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          bottomNavigationBar: _profileProvider.isProfileCompleted
              ? BottomNavigationBar(
                  currentIndex: _currentIndex,
                  elevation: 10,
                  selectedItemColor: Colors.green,
                  onTap: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  items: [
                    BottomNavigationBarItem(
                      icon: FaIcon(FontAwesomeIcons.home,
                          color: Colors.green, size: 16),
                      label: 'Home',
                      backgroundColor: Color.fromARGB(255, 27, 22, 63),
                    ),
                    BottomNavigationBarItem(
                      icon: FaIcon(FontAwesomeIcons.dumbbell,
                          color: Colors.green, size: 16),
                      label: 'Workout',
                      backgroundColor: Color.fromARGB(255, 27, 22, 63),
                    ),
                    BottomNavigationBarItem(
                      icon: FaIcon(FontAwesomeIcons.barsProgress,
                          color: Colors.green, size: 16),
                      label: 'Activity',
                      backgroundColor: Color.fromARGB(255, 27, 22, 63),
                    ),
                    BottomNavigationBarItem(
                      icon: FaIcon(FontAwesomeIcons.user,
                          color: Colors.green, size: 16),
                      label: 'Profile',
                      backgroundColor: Color.fromARGB(255, 27, 22, 63),
                    ),
                  ],
                )
              : null,
          body:  credentialProvider.isloggedin
                ? ( _profileProvider.isProfileCompleted ? _getBody(_currentIndex) : Genderprofilescreen())
                : LoginScreen(),
        ));
  }

  Widget _getBody(int page) {
    switch (page) {
      case 0:
        return const HomeScreen();
      case 1:
        return const WorkoutScreen();
      case 2:
        return const ActivityScreen();
      case 3:
        return const ProfileScreen();
      default:
        return const HomeScreen();
    }
  }

 
}
