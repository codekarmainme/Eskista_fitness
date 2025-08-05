import 'package:fitness/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fitness/localstorage/loginstorage.dart';

class CredentialProvider extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  User? _user;
  bool _isloggeing = false;
  bool _issigningup = false;
  String _signupresponse = "";
  String _signinresponse = "";
  final login = Loginstorage();
  User? get user => _user;

  bool get isloggeing => _isloggeing;
  String get signupresponse => _signupresponse;
  String get signinresponse => _signinresponse;
  bool get issigningup => _issigningup;
  bool _isLoggedIn = false;
  bool get isloggedin => _isLoggedIn;

  Future<void> checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool('isLoggedin') ?? false;
    print(_isLoggedIn);
    notifyListeners();
  }

  Future<void> setLoginStatus(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedin', value);
    _isLoggedIn = value;
    
    notifyListeners();
  }


  Future<void> signUp(String username, String email, String password) async {
    _issigningup = true;
    _signupresponse = '';
    _signinresponse = '';

    try {
      // Create a new user with email and password
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      _user = userCredential.user;

      if (_user != null) {
        // Send email verification
        await _user!.sendEmailVerification();

        // Store the user's data in Firestore
        await _firestore.collection('users').doc(_user!.uid).set({
          'username': username,
          'email': email,
          'uid': _user!.uid,
          'createdAt': FieldValue.serverTimestamp(),
          'isprofilecompleted': false,
          'gender': '',
          'weight':'',
          "height":'',
          "birthyear":'',
       
        });
        _issigningup = false;
        _signupresponse =
            'Successfully registered. Please check your email to verify your account.';
        _signinresponse = '';
        notifyListeners();
      }
    } on FirebaseAuthException catch (e) {
      _issigningup = false;
      _signupresponse = "Something went wrong!";
      notifyListeners();
    }
  }

  Future<void> signIn(
      String email, String password, BuildContext context) async {
    _signinresponse = '';
    _signupresponse = '';
    _isloggeing = true;
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      _user = userCredential.user;
      if (_user != null) {
        if (_user!.emailVerified) {
          
          
          setLoginStatus(true);

          _signinresponse = '';
        } else {
          _isloggeing = false;
          _signinresponse = 'Please verify your email before logging in.';
          await _auth.signOut(); // Log the user out if not verified
        }
      }
      // if (isloggedin) {
      //   Navigator.pushReplacement(
      //     context,
      //     MaterialPageRoute(builder: (context) => HomeScreen()),
      //   );
      // }
      _signupresponse = '';
      notifyListeners();
    } on FirebaseAuthException catch (e) {
      _isloggeing = false;
      _signinresponse = "Something went wrong, check your connection!";
      _signupresponse = '';
      notifyListeners();
    }
  }

  Future<void> signInWithGoogle() async {
    notifyListeners();
    try {
      // Start Google Sign-In process
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser != null) {
        final GoogleSignInAuthentication googleAuth =
            await googleUser.authentication;

        // Get Google authentication credentials
        final AuthCredential credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );

        // Sign in to Firebase with the credentials
        UserCredential userCredential =
            await _auth.signInWithCredential(credential);
        _user = userCredential.user;

        if (_user != null) {
          // Retrieve the user details
          String? email = _user!.email;
          String? username = _user!.displayName;
          String uid = _user!.uid;

          // Store user information in Firestore
          await _firestore.collection('users').doc(uid).set({
            'username': username,
            'email': email,
            'uid': uid,
            'createdAt': FieldValue.serverTimestamp(),
            'likedHouses': [],
            'bookmarkedHouses': [],
          });

          // Update login state
        }
      }
    } catch (e) {
      print("Google sign-in error: $e");
      _signinresponse = 'Something went wrong';
    } finally {
      notifyListeners();
    }
  }

  Future<void> signOut(BuildContext context) async {
    await _auth.signOut();
    _user = null;
    setLoginStatus(false);
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
    notifyListeners();
  }

  Future<DocumentSnapshot> fetchCurrentUser() async {
    try {
      User? currentUser = _auth.currentUser;

      if (currentUser != null) {
        DocumentSnapshot userDoc =
            await _firestore.collection('users').doc(currentUser.uid).get();

        if (userDoc.exists) {
          return userDoc;
        } else {
          throw 'User document does not exist';
        }
      } else {
        throw 'No user is currently signed in';
      }
    } catch (e) {
      throw 'Error fetching user data: $e';
    }
  }

  Future<String> resetPassword(String email) async {
    _signinresponse = '';
    _signupresponse = '';
    try {
      await _auth.sendPasswordResetEmail(email: email);
      return 'Password reset link has been sent to your email.';
    } catch (e) {
      return 'Failed to send reset link. Please check the email address.';
    }
  }
}
