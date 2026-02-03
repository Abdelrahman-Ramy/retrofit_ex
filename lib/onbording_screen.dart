import 'package:a/register_screen.dart';
import 'package:flutter/material.dart';

class OnbordingScreen extends StatelessWidget {
  static const String routeName = 'OnbordingScreen';
  const OnbordingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/small_frame.png'),
                SizedBox(width: 5),
                Text(
                  'Docdoc',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 50),
            Stack(
              children: [
                Image.asset(
                  fit: BoxFit.cover,
                  width: double.infinity,
                  'assets/Group.png',
                ),
                Image.asset('assets/Image.png'),
                Positioned(
                  left: 80,
                  top: 380,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.white.withAlpha(10), Colors.grey.shade100],
                      ),
                    ),
                    child: Text(
                      'Best Doctor',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff247CFF),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 25,
                  top: 430,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.grey.shade100, Colors.grey.shade100],
                      ),
                    ),
                    child: Text(
                      'Appointment App',
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff247CFF),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Text('Manage and schedule all of your medical appointments easily\n with Docdoc to get a new experience.',
            style: TextStyle(fontSize: 13, color: Color(0xff757575)),),
            SizedBox(height: 20,),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.all(18),
                backgroundColor: Color(0xff247CFF),
                shape: BeveledRectangleBorder(borderRadius: BorderRadiusGeometry.circular(18))
              ),
              onPressed: (){
                Navigator.pushNamed(context, RegisterScreen.routeName);
              }, 
            child: Text('Get Started',style: TextStyle(
               color: Colors.white,
               fontSize: 20
            ),)),
          ],
        ),
      ),
    );
  }
}