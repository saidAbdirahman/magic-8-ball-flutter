import 'package:flutter/material.dart';
import 'dart:math';
void main() => runApp(MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int ballNumber = 1;
  void changeBall(){
    setState(() {
      ballNumber = Random().nextInt(5) + 1;
    });
  }
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blue,
        appBar: AppBar(
          centerTitle: true,
          title: Text('Ask me Anything', ),
          backgroundColor: Colors.blue.shade700,
        ),
        body: Column(
          children: [
            Expanded(
                child: TextButton(
                  onPressed: (){
                    changeBall();
                  },
              child: Image.asset(
                "images/ball$ballNumber.png",
                width: 500,
                height: 500,
              ),
            )),
          ],
        ),
      ),
    );
  }
}
