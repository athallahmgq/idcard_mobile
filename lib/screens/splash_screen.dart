import 'package:flutter/material.dart';
import 'package:idcard_mobile/screens/id_card.dart';
import 'package:idcard_mobile/screens/on_boarding.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => Auth()),
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff5B75FE),
      body: Center(
        child: Container(
          child: Image.asset(
            'assets/images/logo_gue.png',
            width: 150,
            height: 150,
          ),

           decoration: BoxDecoration(
            color: Color(0xffFFFFFF),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 3,
                blurRadius: 30,
                offset: Offset(0, 5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
