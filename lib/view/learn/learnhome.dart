import 'package:flutter/material.dart';

class Learnhome extends StatefulWidget {
  const Learnhome({super.key});

  @override
  State<Learnhome> createState() => _LearnhomeState();
}

class _LearnhomeState extends State<Learnhome> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text("learning platform কৃষিবিদ",style: TextStyle(
              fontSize: 40,
              color: Colors.blue
          ),)
        ],
      ),
    );
  }
}
