import 'package:flutter/material.dart';
import 'package:vegitable/consts/app%20color.dart';

class Splashcreen extends StatelessWidget {
  const Splashcreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'), // Make sure this image exists
            fit: BoxFit.cover,colorFilter: ColorFilter.mode(yellow,BlendMode.softLight)
          ),
        ),
        child:Center()
      )
    );
  }
}
