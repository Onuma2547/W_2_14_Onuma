import 'package:flutter/material.dart';
import 'package:w2_14_onuma/square_volume.dart';
import 'rectangle.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

      ),
      routes: {
        '/': (context) => MyHomePage(),
        '/rectangle': (context) => Rectangle(),
        '/square_volume' : (context) => Square(),

      },
      initialRoute: '/',
    );
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepOrange[50],
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Center(
              child: TextButton(
                onPressed: () => Navigator.pushNamed(context, '/rectangle'),
                child: Text('คำนวณพื้นที่สี่เหลี่ยม'),
                style: TextButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 255, 196, 58),
                  foregroundColor: Colors.white,
                  minimumSize: Size(300, 50),
                ),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pushNamed(context, '/square_volume'),
                child: Text('คำปริมาตรทรงสี่เหลี่ยม'),
                style: TextButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 246, 100, 144),
                  foregroundColor: Colors.white,
                  minimumSize: Size(300, 50),
                ),
              ),
            ),
          ],
        ),
        ),
    );
  }
}
