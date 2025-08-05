import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileProvider extends ChangeNotifier {
  bool _isProfileComplete=false;
  bool get isProfileCompleted => _isProfileComplete;


  Future<void> isprofileCompleted() async {
    final prefs = await SharedPreferences.getInstance();
     _isProfileComplete = prefs.getBool('profileCompleted') ?? false;
     print(_isProfileComplete);
    notifyListeners();
  
  }
   
  Future<void> setIsprofileCompleted(bool profileCompleted) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('profileCompleted', profileCompleted);
    
    notifyListeners();
    
  }

  Future<String> checkgenderStatus() async {
    final prefs = await SharedPreferences.getInstance();
    print(prefs.getString('gender'));
    return prefs.getString('gender') ?? "Female";
    
  }

  Future<void> setgenderStatus(String gender) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('gender', gender);
  }

  Future<String> checkGoalStatus() async {
    final prefs = await SharedPreferences.getInstance();
    print(prefs.getString('goal')!);
    return prefs.getString('goal') ?? 'Keep Fit';
  }

  Future<void> setGoalStatus(String goal) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('goal', goal);
  }

  Future<int> checkBirthYearStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('birthyear')!;
  }

  Future<void> setBirthYearStatus(int birthyear) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('birthyear', birthyear);
  }

  Future<String> checkWeightStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('weight') ?? "No information";
  }

  Future<void> setWeightStatus(String weight) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('weight', weight);
  }

  Future<String> checkHeightStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('weight') ?? "No information";
  }

  Future<void> setHeightStatus(String height) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('weight', height);
  }
}
