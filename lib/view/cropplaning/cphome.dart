import 'package:flutter/material.dart';

class Cphome extends StatefulWidget {
  const Cphome({super.key});

  @override
  State<Cphome> createState() => _CphomeState();
}

class _CphomeState extends State<Cphome> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text("Crop planing",style: TextStyle(
            fontSize: 40,
            color: Colors.blue
          ),)
        ],
      ),
    );
  }
}
