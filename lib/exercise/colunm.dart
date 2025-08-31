import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

void main(List<String> args) {
  runApp(MaterialApp(
    home: Scaffold(
      body: Center(
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(20))),
          width: 40,
          height: 30,
          color: Colors.amber,
          child: Text(
            'Hello',
            // style: GoogleFonts.robotoMono(color: Colors.blue[500], fontSize: 40, fontStyle: FontStyle.italic) ,
          ),
        ),
      ),
    ),
    )
  );
}