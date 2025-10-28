import 'package:flutter/material.dart';

class Ecomhome extends StatefulWidget {
  const Ecomhome({super.key});

  @override
  State<Ecomhome> createState() => _EcomhomeState();
}

class _EcomhomeState extends State<Ecomhome> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text("Ecommarce Home",style: TextStyle(
              fontSize: 40,
              color: Colors.blue
          ),)
        ],
      ),
    );
  }
}
