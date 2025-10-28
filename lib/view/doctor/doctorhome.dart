import 'package:flutter/material.dart';

class Doctorhome extends StatefulWidget {
  const Doctorhome({super.key});

  @override
  State<Doctorhome> createState() => _DoctorhomeState();
}

class _DoctorhomeState extends State<Doctorhome> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text("Doctor Home",style: TextStyle(
              fontSize: 40,
              color: Colors.blue
          ),)
        ],
      ),
    );
  }
}
