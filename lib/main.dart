import 'package:flutter/material.dart';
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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routes: {
        '/': (context) => MyHomePage(),
        '/rectangle': (context) => Rectangle()


      },
      initialRoute: '/',
    );
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: TextButton(
                onPressed: () => Navigator.pushNamed(context, '/rectangle'),
                child: Text('คำนวณพื้นที่สี่เหลี่ยม'),
                style: TextButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 255, 196, 58),
                  foregroundColor: Colors.white,
                  minimumSize: Size(300, 50),
                ),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pushNamed(context, '/'),
                child: Text('คำปริมาตรทรงสี่เหลี่ยม'),
                style: TextButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 246, 100, 144),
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
