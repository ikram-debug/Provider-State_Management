import 'package:flutter/material.dart';
import 'package:state_management/Utills/Routes/Routes_Names.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(Duration(seconds: 3), () {
        if (!mounted) return;
        Navigator.pushReplacementNamed(context, RoutesNames.homescreen);
      });
    });
  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:CircleAvatar(
          radius: 100,
          backgroundImage: AssetImage('assets/Logo.png'),
        ),
      ),
    );
  }
}

