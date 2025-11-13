import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  return runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.red,
        appBar: AppBar(title: Text('Dicee'), backgroundColor: Colors.red),
        body: Dicepage(),
      ),
    ),
  );
}
class Dicepage extends StatefulWidget {
  @override
  _dicepageState createState() => _dicepageState();
}

class _dicepageState extends State<Dicepage> {
  int leftdicenum = 1;
  int rightdicenum=1;

  @override 
  void setnum(){
    setState(() {
                  rightdicenum=Random().nextInt(6)+1;
                  leftdicenum=Random().nextInt(6)+1;
                });
}

  Widget build(BuildContext context) {
    return Center(
      child: Row(
        children: [
          Expanded(
            child: TextButton(
              onPressed: () {
                setnum();
              },
              child: Image.asset('images/dice$leftdicenum.png'),
            ),
          ),
          Expanded(
            child: TextButton(
              onPressed: () {
              setnum();
              },
              child: Image.asset('images/dice$rightdicenum.png'),
            ),
          ),
        ],
      ),
    );
  }
}

